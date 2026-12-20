import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import '../widgets/backup_swap_sheet.dart';
import '../widgets/cost_split_sheet.dart';
import '../widgets/digital_id_sheet.dart';
import '../widgets/live_corridor_map.dart';
import '../widgets/milkar_card.dart';
import '../widgets/qr_code_view.dart';
import '../widgets/sos_sheet.dart';
import '../widgets/trip_chat_sheet.dart';

/// Phase 5 Active Trip screen:
/// - Rotating 30s Pickup QR + pure <=150m GPS check
/// - Mutual Digital ID Card
/// - Live Corridor Tracker & ETA (custom-painted, zero paid map SDKs)
/// - Temporary Chat & Masked Calling (auto-closed on drop-off)
/// - SOS Alert sheet + Completed "Strangers Again" privacy summary
class ActiveTripScreen extends StatefulWidget {
  const ActiveTripScreen({
    super.key,
    required this.requestId,
    required this.currentUser,
  });

  final int requestId;
  final AppUser currentUser;

  @override
  State<ActiveTripScreen> createState() => _ActiveTripScreenState();
}

class _ActiveTripScreenState extends State<ActiveTripScreen> {
  TripSessionView? _trip;
  PickupQrView? _qrView;
  StreamSubscription<TripSessionView>? _tripSub;
  StreamSubscription<Position>? _gpsSub;
  Timer? _qrTimer;
  int _secondsLeft = 30;

  final _codeController = TextEditingController();
  bool _isLoading = true;
  bool _isVerifying = false;
  bool _isDemoBusy = false;
  bool _isRealGpsActive = false;
  bool _isFetchingGps = false;
  String? _gpsNote;
  bool _showDemoControls = false;
  String? _errorText;

  bool get _isDriver => _trip?.driverUserId == widget.currentUser.id;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  @override
  void dispose() {
    _tripSub?.cancel();
    _gpsSub?.cancel();
    _qrTimer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _toggleRealGps() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null || _isFetchingGps) return;

    if (_isRealGpsActive) {
      await _gpsSub?.cancel();
      _gpsSub = null;
      if (!mounted) return;
      setState(() {
        _isRealGpsActive = false;
        _gpsNote = 'Live GPS paused.';
      });
      return;
    }

    setState(() {
      _isFetchingGps = true;
      _gpsNote = null;
      _errorText = null;
    });

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (!mounted) return;
        setState(() {
          _isFetchingGps = false;
          _gpsNote = 'Location services disabled. Use Demo Controls below.';
        });
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        setState(() {
          _isFetchingGps = false;
          _gpsNote = 'Location permission denied. Use Demo Controls below.';
        });
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
      final role = _isDriver ? 'driver' : 'rider';
      final updated = await client.trip.updateRealGpsLocation(
        trip.tripId,
        userId,
        pos.latitude,
        pos.longitude,
        role,
      );
      if (!mounted) return;
      setState(() {
        _trip = updated;
        _isFetchingGps = false;
        _isRealGpsActive = true;
        _gpsNote =
            'Live GPS active (${pos.latitude.toStringAsFixed(4)}, ${pos.longitude.toStringAsFixed(4)})';
      });

      await _gpsSub?.cancel();
      _gpsSub =
          Geolocator.getPositionStream(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 15,
            ),
          ).listen(
            (position) async {
              if (!mounted || !_isRealGpsActive) return;
              try {
                await client.trip.updateRealGpsLocation(
                  trip.tripId,
                  userId,
                  position.latitude,
                  position.longitude,
                  role,
                );
              } catch (_) {
                // Silently skip transient stream errors.
              }
            },
            onError: (_) {
              if (!mounted) return;
              setState(() => _isRealGpsActive = false);
            },
          );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isFetchingGps = false;
        _isRealGpsActive = false;
        _gpsNote =
            'GPS unavailable (HTTPS/localhost needed). Use Demo Controls.';
      });
    }
  }

  Future<void> _bootstrap() async {
    final userId = widget.currentUser.id;
    if (userId == null) return;

    try {
      final view = await client.trip.getOrCreateTripForRequest(
        widget.requestId,
        userId,
      );
      if (!mounted) return;
      setState(() {
        _trip = view;
        _isLoading = false;
      });
      _subscribeTrip(view.tripId);
      if (view.tripStatus == 'awaiting_pickup' && !_isDriver) {
        await _refreshQrToken();
        _startQrTimer();
      }
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'Could not load active trip.';
      });
    }
  }

  void _subscribeTrip(int tripId) {
    _tripSub?.cancel();
    _tripSub = client.trip
        .watchTripUpdates(tripId)
        .listen(
          (view) {
            if (!mounted) return;
            setState(() => _trip = view);
            if (view.tripStatus != 'awaiting_pickup') {
              _qrTimer?.cancel();
              _qrTimer = null;
            }
          },
          onError: (_) {
            // Keep last loaded view visible.
          },
        );
  }

  void _startQrTimer() {
    _qrTimer?.cancel();
    _qrTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final trip = _trip;
      if (trip == null || trip.tripStatus != 'awaiting_pickup') {
        _qrTimer?.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        _refreshQrToken();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  Future<void> _refreshQrToken() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null) return;
    try {
      final token = await client.trip.getPickupQrToken(trip.tripId, userId);
      if (!mounted) return;
      setState(() {
        _qrView = token;
        _secondsLeft = token.secondsRemaining > 0 ? token.secondsRemaining : 30;
      });
    } catch (_) {
      // Quietly retain current token until next tick.
    }
  }

  Future<void> _runDemoLocation(String mode) async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null || _isDemoBusy) return;

    setState(() {
      _isDemoBusy = true;
      _errorText = null;
    });
    try {
      final updated = await client.trip.updateDemoLocation(
        trip.tripId,
        userId,
        mode,
      );
      if (!mounted) return;
      setState(() {
        _trip = updated;
        _isDemoBusy = false;
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isDemoBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isDemoBusy = false;
        _errorText = 'Could not update demo location.';
      });
    }
  }

  Future<void> _pasteCurrentDemoQr() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null) return;
    try {
      final token = await client.trip.getPickupQrToken(trip.tripId, userId);
      if (!mounted) return;
      if (token.valid) {
        _codeController.text = token.shortCode;
        setState(() => _errorText = null);
      } else {
        setState(() => _errorText = token.note);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorText = 'Could not fetch demo QR token.');
    }
  }

  Future<void> _verifyPickup() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null || _isVerifying) return;
    final input = _codeController.text.trim();
    if (input.isEmpty) {
      setState(() => _errorText = 'Enter the 6-character pickup code.');
      return;
    }

    setState(() {
      _isVerifying = true;
      _errorText = null;
    });
    try {
      final updated = await client.trip.verifyPickupQrAndStartRide(
        trip.tripId,
        userId,
        input,
      );
      if (!mounted) return;
      setState(() {
        _trip = updated;
        _isVerifying = false;
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isVerifying = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isVerifying = false;
        _errorText = 'Could not verify pickup QR.';
      });
    }
  }

  Future<void> _openMaskedCall() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null) return;

    try {
      final result = await client.trip.logMaskedCallAttempt(
        trip.tripId,
        userId,
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: MilkarColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              MilkarIconBadge(
                icon: result.allowed
                    ? Icons.phone_in_talk_rounded
                    : Icons.phone_disabled_rounded,
                size: 36,
                iconSize: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  result.allowed ? 'Masked Proxy Call' : 'Line Expired',
                  style: Theme.of(dialogContext).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (result.allowed) ...[
                MilkarPill(
                  label: 'Demo Proxy · ${result.proxyNumber}',
                  icon: Icons.lock_outline_rounded,
                ),
                const SizedBox(height: 10),
              ],
              Text(
                result.message,
                style: Theme.of(dialogContext).textTheme.bodyMedium?.copyWith(
                  color: MilkarColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                result.disclaimer,
                style: Theme.of(dialogContext).textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorText = 'Could not open masked line.');
    }
  }

  Future<void> _confirmAndCompleteDropOff() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: MilkarColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Complete Drop-Off?'),
        content: const Text(
          'This ends the trip, clears temporary chat, expires the masked line, and revokes the pickup QR.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Not yet'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(minimumSize: const Size(0, 40)),
            child: const Text('Drop Off'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() {
      _isDemoBusy = true;
      _errorText = null;
    });
    try {
      final updated = await client.trip.completeDropOff(trip.tripId, userId);
      if (!mounted) return;
      setState(() {
        _trip = updated;
        _isDemoBusy = false;
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isDemoBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isDemoBusy = false;
        _errorText = 'Could not complete drop-off.';
      });
    }
  }

  void _openCostSplit(TripSessionView trip) {
    final userId = widget.currentUser.id;
    if (userId == null) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => CostSplitSheet(
        tripId: trip.tripId,
        currentUserId: userId,
      ),
    );
  }

  Future<void> _simulateLateCancel() async {
    final trip = _trip;
    final userId = widget.currentUser.id;
    if (trip == null || userId == null || _isDemoBusy) return;

    setState(() {
      _isDemoBusy = true;
      _errorText = null;
    });
    try {
      final backupView = await client.settlement
          .triggerLateDriverCancelAndBackup(
            trip.tripId,
            userId,
            'Demo late driver cancellation.',
          );
      if (!mounted) return;
      setState(() => _isDemoBusy = false);
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (_) => BackupSwapSheet(
          backupView: backupView,
          riderUserId: trip.riderUserId,
          onSwapComplete: () {},
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isDemoBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isDemoBusy = false;
        _errorText = 'Could not simulate late cancellation.';
      });
    }
  }

  void _openDigitalId(TripSessionView trip) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => DigitalIdSheet(
        trip: trip,
        isViewerDriver: _isDriver,
      ),
    );
  }

  void _openChat(TripSessionView trip) {
    final userId = widget.currentUser.id;
    if (userId == null) return;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => TripChatSheet(
        trip: trip,
        currentUserId: userId,
      ),
    );
  }

  void _openSos(TripSessionView trip) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => SosSheet(
        trip: trip,
        currentUser: widget.currentUser,
        onAlertChanged: () async {
          final userId = widget.currentUser.id;
          if (userId == null) return;
          final refreshed = await client.trip.getTripView(trip.tripId, userId);
          if (!mounted) return;
          setState(() => _trip = refreshed);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final trip = _trip;

    final statusLabel = switch (trip?.tripStatus) {
      'awaiting_pickup' => 'Awaiting Pickup',
      'in_ride' => 'In Ride',
      'completed' => 'Completed',
      'cancelled' => 'Cancelled',
      _ => 'Active Trip',
    };
    final isInRide = trip?.tripStatus == 'in_ride';
    final isAwaiting = trip?.tripStatus == 'awaiting_pickup';
    final isCompleted = trip?.tripStatus == 'completed';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 4,
        title: Row(
          children: [
            Flexible(
              child: MilkarPill(
                label: statusLabel,
                backgroundColor: isInRide
                    ? MilkarColors.mint
                    : (isAwaiting
                          ? MilkarColors.warning.withValues(alpha: 0.12)
                          : MilkarColors.disabledSurface),
                foregroundColor: isInRide
                    ? MilkarColors.primary
                    : (isAwaiting
                          ? MilkarColors.warning
                          : MilkarColors.textSecondary),
              ),
            ),
            if (!_isDriver &&
                trip?.vehiclePlateMasked != null &&
                trip!.vehiclePlateMasked!.isNotEmpty) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  trip.vehiclePlateMasked!,
                  style: textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (trip != null && !isCompleted)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: OutlinedButton.icon(
                onPressed: () => _openSos(trip),
                style: OutlinedButton.styleFrom(
                  foregroundColor: MilkarColors.sos,
                  side: const BorderSide(color: MilkarColors.sos),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.sos_rounded, size: 16),
                label: const Text('SOS'),
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: MilkarColors.primary,
                strokeWidth: 2,
              ),
            )
          : trip == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _errorText ?? 'Trip unavailable.',
                  style: textTheme.bodyMedium,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                if (trip.activeAlert != null && !isCompleted) ...[
                  MilkarPill(
                    label:
                        'Active SOS logged near ${trip.activeAlert!.nearestStop}',
                    icon: Icons.warning_amber_rounded,
                    backgroundColor: MilkarColors.sos.withValues(alpha: 0.1),
                    foregroundColor: MilkarColors.sos,
                  ),
                  const SizedBox(height: 12),
                ],

                // 1. Live Corridor Map & ETA card
                _CorridorTrackerCard(
                  trip: trip,
                  showDemoControls: _showDemoControls && !isCompleted,
                  isBusy: _isDemoBusy,
                  isRealGpsActive: _isRealGpsActive,
                  isFetchingGps: _isFetchingGps,
                  gpsNote: _gpsNote,
                  onToggleRealGps: _toggleRealGps,
                  onToggleDemo: () => setState(
                    () => _showDemoControls = !_showDemoControls,
                  ),
                  onNearPickup: () => _runDemoLocation('near_pickup'),
                  onFarPickup: () => _runDemoLocation('far_pickup'),
                  onAdvanceStop: () => _runDemoLocation('advance_stop'),
                  onDropOff: _confirmAndCompleteDropOff,
                  onLateCancel: _simulateLateCancel,
                ),
                const SizedBox(height: 16),

                // 2. Completed Privacy Summary OR Pickup Check-In + 4-Tile Strip
                if (isCompleted) ...[
                  _CompletedPrivacyCard(
                    onOpenCostSplit: () => _openCostSplit(trip),
                    onDone: () => Navigator.of(context).pop(),
                  ),
                ] else ...[
                  if (isAwaiting) ...[
                    if (_isDriver)
                      _DriverCheckInCard(
                        trip: trip,
                        codeController: _codeController,
                        isVerifying: _isVerifying,
                        errorText: _errorText,
                        onPasteDemoQr: _pasteCurrentDemoQr,
                        onVerify: _verifyPickup,
                      )
                    else
                      _RiderQrCard(
                        qrView: _qrView,
                        secondsLeft: _secondsLeft,
                        onRefresh: _refreshQrToken,
                      ),
                    const SizedBox(height: 16),
                  ],
                  if (_errorText != null && !isAwaiting) ...[
                    MilkarPill(
                      label: _errorText!,
                      icon: Icons.info_outline_rounded,
                      backgroundColor: MilkarColors.warning.withValues(
                        alpha: 0.1,
                      ),
                      foregroundColor: MilkarColors.warning,
                    ),
                    const SizedBox(height: 12),
                  ],
                  // Compact 4-Tile Action Strip
                  _ActionStrip(
                    trip: trip,
                    canDropOff: isInRide && !_isDemoBusy,
                    onDigitalId: () => _openDigitalId(trip),
                    onChat: () => _openChat(trip),
                    onCall: _openMaskedCall,
                    onDropOff: _confirmAndCompleteDropOff,
                  ),
                ],
              ],
            ),
    );
  }
}

class _CorridorTrackerCard extends StatelessWidget {
  const _CorridorTrackerCard({
    required this.trip,
    required this.showDemoControls,
    required this.isBusy,
    required this.isRealGpsActive,
    required this.isFetchingGps,
    required this.gpsNote,
    required this.onToggleRealGps,
    required this.onToggleDemo,
    required this.onNearPickup,
    required this.onFarPickup,
    required this.onAdvanceStop,
    required this.onDropOff,
    required this.onLateCancel,
  });

  final TripSessionView trip;
  final bool showDemoControls;
  final bool isBusy;
  final bool isRealGpsActive;
  final bool isFetchingGps;
  final String? gpsNote;
  final VoidCallback onToggleRealGps;
  final VoidCallback onToggleDemo;
  final VoidCallback onNearPickup;
  final VoidCallback onFarPickup;
  final VoidCallback onAdvanceStop;
  final VoidCallback onDropOff;
  final VoidCallback onLateCancel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isAwaiting = trip.tripStatus == 'awaiting_pickup';
    final isCompleted = trip.tripStatus == 'completed';

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${trip.pickupStop} → ${trip.dropStop}',
                      style: textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isCompleted
                          ? 'Arrived at ${trip.dropStop}'
                          : 'ETA ${trip.estimatedEtaMinutes} min · ${trip.vehicleLabel}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (isAwaiting)
                MilkarPill(
                  label: '${trip.distanceMeters} m',
                  icon: trip.isWithinPickupRange
                      ? Icons.gps_fixed_rounded
                      : Icons.gps_not_fixed_rounded,
                  backgroundColor: trip.isWithinPickupRange
                      ? MilkarColors.mint
                      : MilkarColors.warning.withValues(alpha: 0.1),
                  foregroundColor: trip.isWithinPickupRange
                      ? MilkarColors.primary
                      : MilkarColors.warning,
                ),
            ],
          ),
          const SizedBox(height: 14),

          // Interactive OpenStreetMap corridor widget (zero paid map SDKs)
          LiveCorridorMap(trip: trip, height: 224),

          if (!isCompleted) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: isFetchingGps ? null : onToggleRealGps,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: isRealGpsActive
                        ? Colors.white
                        : MilkarColors.primary,
                    backgroundColor: isRealGpsActive
                        ? MilkarColors.primary
                        : MilkarColors.mint,
                    side: const BorderSide(color: MilkarColors.primary),
                    minimumSize: Size.zero,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: isFetchingGps
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: MilkarColors.primary,
                          ),
                        )
                      : Icon(
                          isRealGpsActive
                              ? Icons.gps_fixed_rounded
                              : Icons.my_location_rounded,
                          size: 16,
                        ),
                  label: Text(
                    isRealGpsActive ? 'Live GPS On' : 'Use My Real GPS',
                  ),
                ),
                if (gpsNote != null)
                  Text(
                    gpsNote!,
                    style: textTheme.bodySmall,
                  ),
              ],
            ),
          ],

          if (!isCompleted) ...[
            const SizedBox(height: 12),
            InkWell(
              onTap: onToggleDemo,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      showDemoControls
                          ? Icons.expand_less_rounded
                          : Icons.expand_more_rounded,
                      size: 18,
                      color: MilkarColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Demo Controls (Simulated)',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            if (showDemoControls) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ActionChip(
                    label: const Text('Near Pickup (40m)'),
                    onPressed: isBusy ? null : onNearPickup,
                    backgroundColor: MilkarColors.mint,
                    side: BorderSide(
                      color: MilkarColors.primary.withValues(alpha: 0.2),
                    ),
                    labelStyle: textTheme.bodySmall?.copyWith(
                      color: MilkarColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ActionChip(
                    label: const Text('Far (420m)'),
                    onPressed: isBusy ? null : onFarPickup,
                    backgroundColor: MilkarColors.warning.withValues(
                      alpha: 0.1,
                    ),
                    side: BorderSide(
                      color: MilkarColors.warning.withValues(alpha: 0.25),
                    ),
                    labelStyle: textTheme.bodySmall?.copyWith(
                      color: MilkarColors.warning,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ActionChip(
                    label: const Text('Advance Stop'),
                    onPressed: isBusy ? null : onAdvanceStop,
                    backgroundColor: MilkarColors.background,
                    side: const BorderSide(color: MilkarColors.border),
                  ),
                  if (trip.tripStatus == 'in_ride')
                    ActionChip(
                      label: const Text('Drop Off'),
                      onPressed: isBusy ? null : onDropOff,
                      backgroundColor: MilkarColors.background,
                      side: const BorderSide(color: MilkarColors.border),
                    ),
                  if (trip.tripStatus == 'awaiting_pickup')
                    ActionChip(
                      label: const Text('Simulate Late Cancel'),
                      onPressed: isBusy ? null : onLateCancel,
                      backgroundColor: MilkarColors.warning.withValues(
                        alpha: 0.1,
                      ),
                      side: BorderSide(
                        color: MilkarColors.warning.withValues(alpha: 0.25),
                      ),
                      labelStyle: textTheme.bodySmall?.copyWith(
                        color: MilkarColors.warning,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _RiderQrCard extends StatelessWidget {
  const _RiderQrCard({
    required this.qrView,
    required this.secondsLeft,
    required this.onRefresh,
  });

  final PickupQrView? qrView;
  final int secondsLeft;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = (secondsLeft / 30.0).clamp(0.0, 1.0);

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Pickup QR Check-In', style: textTheme.titleMedium),
              ),
              IconButton(
                onPressed: onRefresh,
                tooltip: 'Refresh QR',
                visualDensity: VisualDensity.compact,
                icon: const Icon(
                  Icons.refresh_rounded,
                  size: 18,
                  color: MilkarColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (qrView != null && qrView!.valid) ...[
            QrCodeView(data: qrView!.qrPayload, size: 176),
            const SizedBox(height: 14),
            Text(
              qrView!.shortCode,
              style: textTheme.headlineSmall?.copyWith(
                letterSpacing: 4,
                color: MilkarColors.primary,
              ),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 5,
                backgroundColor: MilkarColors.disabledSurface,
                color: MilkarColors.primary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Refreshes in ${secondsLeft}s',
              style: textTheme.bodySmall,
            ),
          ] else
            Text(
              qrView?.note ?? 'Generating rotating QR...',
              style: textTheme.bodyMedium,
            ),
          const SizedBox(height: 8),
          Text(
            'Show this at pickup — driver must be within 150 m.',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w400),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DriverCheckInCard extends StatelessWidget {
  const _DriverCheckInCard({
    required this.trip,
    required this.codeController,
    required this.isVerifying,
    required this.errorText,
    required this.onPasteDemoQr,
    required this.onVerify,
  });

  final TripSessionView trip;
  final TextEditingController codeController;
  final bool isVerifying;
  final String? errorText;
  final VoidCallback onPasteDemoQr;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final inRange = trip.isWithinPickupRange;

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Verify Rider Pickup', style: textTheme.titleMedium),
          const SizedBox(height: 8),
          MilkarPill(
            label: inRange
                ? '~${trip.distanceMeters} m · In Range'
                : '~${trip.distanceMeters} m · Too Far (>150 m)',
            icon: inRange
                ? Icons.check_circle_rounded
                : Icons.location_off_outlined,
            backgroundColor: inRange
                ? MilkarColors.mint
                : MilkarColors.warning.withValues(alpha: 0.1),
            foregroundColor: inRange
                ? MilkarColors.primary
                : MilkarColors.warning,
          ),
          const SizedBox(height: 14),
          TextField(
            controller: codeController,
            textCapitalization: TextCapitalization.characters,
            maxLength: 6,
            decoration: InputDecoration(
              counterText: '',
              labelText: '6-char pickup code',
              hintText: 'e.g. A7K9P2',
              filled: true,
              fillColor: MilkarColors.background,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: MilkarColors.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: MilkarColors.border),
              ),
            ),
          ),
          if (errorText != null) ...[
            const SizedBox(height: 10),
            MilkarPill(
              label: errorText!,
              icon: Icons.info_outline_rounded,
              backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
              foregroundColor: MilkarColors.warning,
            ),
          ],
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: isVerifying ? null : onVerify,
            child: Text(isVerifying ? 'Verifying...' : 'Verify Pickup'),
          ),
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: onPasteDemoQr,
              style: TextButton.styleFrom(
                foregroundColor: MilkarColors.textSecondary,
                visualDensity: VisualDensity.compact,
              ),
              child: const Text('Demo: Paste Current QR'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionStrip extends StatelessWidget {
  const _ActionStrip({
    required this.trip,
    required this.canDropOff,
    required this.onDigitalId,
    required this.onChat,
    required this.onCall,
    required this.onDropOff,
  });

  final TripSessionView trip;
  final bool canDropOff;
  final VoidCallback onDigitalId;
  final VoidCallback onChat;
  final VoidCallback onCall;
  final VoidCallback onDropOff;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StripTile(
            icon: Icons.badge_outlined,
            label: 'Digital ID',
            onTap: onDigitalId,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StripTile(
            icon: trip.chatActive
                ? Icons.chat_bubble_outline_rounded
                : Icons.lock_outline_rounded,
            label: 'Chat',
            badge: trip.chatMessageCount > 0
                ? '${trip.chatMessageCount}'
                : null,
            onTap: onChat,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StripTile(
            icon: trip.maskedLineActive
                ? Icons.phone_outlined
                : Icons.phone_disabled_outlined,
            label: trip.maskedLineActive ? 'Call' : 'Expired',
            onTap: onCall,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _StripTile(
            icon: Icons.flag_outlined,
            label: 'Drop Off',
            isEnabled: canDropOff,
            onTap: canDropOff ? onDropOff : null,
          ),
        ),
      ],
    );
  }
}

class _StripTile extends StatelessWidget {
  const _StripTile({
    required this.icon,
    required this.label,
    this.badge,
    this.isEnabled = true,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? badge;
  final bool isEnabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final fg = isEnabled ? MilkarColors.primary : MilkarColors.disabledText;

    return Material(
      color: MilkarColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: MilkarColors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(icon, size: 20, color: fg),
                  if (badge != null)
                    Positioned(
                      right: -8,
                      top: -6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        decoration: const BoxDecoration(
                          color: MilkarColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          badge!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isEnabled
                      ? MilkarColors.textPrimary
                      : MilkarColors.disabledText,
                  fontWeight: FontWeight.w600,
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompletedPrivacyCard extends StatelessWidget {
  const _CompletedPrivacyCard({
    required this.onOpenCostSplit,
    required this.onDone,
  });

  final VoidCallback onOpenCostSplit;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MilkarPill(
            label: 'Strangers Again · Privacy Closed',
            icon: Icons.verified_user_outlined,
          ),
          const SizedBox(height: 14),
          Text('Trip completed safely', style: textTheme.titleLarge),
          const SizedBox(height: 12),
          const _PrivacyCheckRow(text: 'Temp chat cleared & locked'),
          const SizedBox(height: 8),
          const _PrivacyCheckRow(text: 'Masked proxy line expired'),
          const SizedBox(height: 8),
          const _PrivacyCheckRow(text: 'Pickup QR permanently revoked'),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: onOpenCostSplit,
            child: const Text('Cost Split & UPI'),
          ),
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: onDone,
              style: TextButton.styleFrom(
                foregroundColor: MilkarColors.textSecondary,
                visualDensity: VisualDensity.compact,
              ),
              child: const Text('Done'),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrivacyCheckRow extends StatelessWidget {
  const _PrivacyCheckRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.check_circle_rounded,
          size: 18,
          color: MilkarColors.primary,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: MilkarColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
