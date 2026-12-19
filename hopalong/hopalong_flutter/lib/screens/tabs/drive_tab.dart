import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../../client.dart';
import '../../theme/milkar_theme.dart';
import '../../widgets/document_badge_chip.dart';
import '../../widgets/milkar_card.dart';
import '../../widgets/offer_route_sheet.dart';
import '../active_trip_screen.dart';

/// Drive tab displaying live Incoming Requests (via stream) ABOVE the
/// vertical Relay Seat Timeline and a clean `+ Offer Route` action sheet.
class DriveTab extends StatefulWidget {
  const DriveTab({
    super.key,
    required this.activeUser,
  });

  final AppUser? activeUser;

  @override
  State<DriveTab> createState() => _DriveTabState();
}

class _DriveTabState extends State<DriveTab> {
  List<DriverRouteView> _routes = const [];
  List<DriverIncomingRequestView> _incomingRequests = const [];
  List<RouteStop> _stops = const [];
  StreamSubscription<DriverRequestsSnapshot>? _requestsSubscription;
  int? _subscribedDriverId;

  bool _isLoading = false;
  int? _actingRequestId;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void didUpdateWidget(covariant DriveTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeUser?.id != widget.activeUser?.id) {
      _cancelRequestsStream();
      setState(() {
        _incomingRequests = const [];
        _routes = const [];
        _errorText = null;
      });
      _loadData();
    }
  }

  @override
  void dispose() {
    _cancelRequestsStream();
    super.dispose();
  }

  void _cancelRequestsStream() {
    _requestsSubscription?.cancel();
    _requestsSubscription = null;
    _subscribedDriverId = null;
  }

  void _subscribeRequests(int driverUserId) {
    if (_subscribedDriverId == driverUserId && _requestsSubscription != null) {
      return;
    }
    _cancelRequestsStream();
    _subscribedDriverId = driverUserId;

    _requestsSubscription = client.booking
        .watchDriverRequests(driverUserId)
        .listen(
          (snapshot) {
            if (!mounted) return;
            setState(() => _incomingRequests = snapshot.requests);
            // Refresh route timeline so newly confirmed holds appear right away.
            _refreshRoutesOnly(driverUserId);
          },
          onError: (_) {
            // Keep last loaded snapshot if stream reconnects.
          },
        );
  }

  Future<void> _refreshRoutesOnly(int driverUserId) async {
    try {
      final routes = await client.ride.getDriverRoutes(driverUserId);
      if (!mounted || widget.activeUser?.id != driverUserId) return;
      setState(() => _routes = routes);
    } catch (_) {
      // Quietly retain current timeline.
    }
  }

  Future<void> _loadData() async {
    final userId = widget.activeUser?.id;
    if (userId == null) {
      setState(() {
        _routes = const [];
        _incomingRequests = const [];
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });
    try {
      final results = await Future.wait([
        client.ride.getDriverRoutes(userId),
        client.ride.getAvailableStops(),
        client.booking.getDriverIncomingRequests(userId),
      ]);
      if (!mounted) return;
      setState(() {
        _routes = results[0] as List<DriverRouteView>;
        _stops = results[1] as List<RouteStop>;
        _incomingRequests = results[2] as List<DriverIncomingRequestView>;
        _isLoading = false;
      });
      _subscribeRequests(userId);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'Could not load offered routes.';
      });
    }
  }

  Future<void> _markSeen(int requestId) async {
    final driverId = widget.activeUser?.id;
    if (driverId == null || _actingRequestId != null) return;

    setState(() {
      _actingRequestId = requestId;
      _errorText = null;
    });
    try {
      await client.booking.markRequestSeen(requestId, driverId);
      if (!mounted) return;
      setState(() => _actingRequestId = null);
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _actingRequestId = null;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _actingRequestId = null;
        _errorText = 'Could not update request status.';
      });
    }
  }

  Future<void> _respond(int requestId, String action) async {
    final driverId = widget.activeUser?.id;
    if (driverId == null || _actingRequestId != null) return;

    setState(() {
      _actingRequestId = requestId;
      _errorText = null;
    });
    try {
      await client.booking.respondToRideRequest(
        requestId,
        driverId,
        action,
        action == 'accept' ? 'See you at pickup.' : null,
      );
      if (!mounted) return;
      setState(() => _actingRequestId = null);
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _actingRequestId = null;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _actingRequestId = null;
        _errorText = 'Could not respond to request.';
      });
    }
  }

  void _openOfferSheet() {
    final driver = widget.activeUser;
    if (driver == null || _stops.isEmpty) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => OfferRouteSheet(
        driver: driver,
        stops: _stops,
        onSaved: (created) {
          setState(() {
            _routes = [
              ..._routes.where((r) => r.route.id != created.route.id),
              created,
            ];
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return RefreshIndicator(
      onRefresh: _loadData,
      color: MilkarColors.primary,
      backgroundColor: MilkarColors.surface,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          if (_errorText != null) ...[
            MilkarPill(
              label: _errorText!,
              icon: Icons.info_outline_rounded,
              backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
              foregroundColor: MilkarColors.warning,
            ),
            const SizedBox(height: 12),
          ],

          // Incoming Requests section ABOVE the Relay Seat Timeline
          if (_incomingRequests.isNotEmpty) ...[
            Text(
              'Incoming Requests (${_incomingRequests.length})',
              style: textTheme.titleSmall,
            ),
            const SizedBox(height: 10),
            ..._incomingRequests.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _IncomingRequestCard(
                  item: item,
                  isBusy: _actingRequestId == item.request.id,
                  onMarkSeen: () {
                    final id = item.request.id;
                    if (id != null) _markSeen(id);
                  },
                  onAccept: () {
                    final id = item.request.id;
                    if (id != null) _respond(id, 'accept');
                  },
                  onDecline: () {
                    final id = item.request.id;
                    if (id != null) _respond(id, 'decline');
                  },
                  onOpenTrip:
                      widget.activeUser == null || item.request.id == null
                      ? null
                      : () async {
                          await Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ActiveTripScreen(
                                requestId: item.request.id!,
                                currentUser: widget.activeUser!,
                              ),
                            ),
                          );
                          if (mounted) _loadData();
                        },
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],

          if (_isLoading && _routes.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: CircularProgressIndicator(
                  color: MilkarColors.primary,
                  strokeWidth: 2,
                ),
              ),
            )
          else if (_routes.isEmpty)
            MilkarCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MilkarIconBadge(icon: Icons.alt_route_rounded),
                  const SizedBox(height: 18),
                  Text(
                    'Offer your daily route',
                    style: textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Share empty car or bike seats along your regular path.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton.icon(
                    onPressed: widget.activeUser == null
                        ? null
                        : _openOfferSheet,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Offer Route'),
                  ),
                ],
              ),
            )
          else ...[
            ..._routes.map(
              (routeView) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _RelayTimelineCard(view: routeView),
              ),
            ),
            ElevatedButton.icon(
              onPressed: widget.activeUser == null ? null : _openOfferSheet,
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Offer Route'),
            ),
          ],
        ],
      ),
    );
  }
}

class _IncomingRequestCard extends StatelessWidget {
  const _IncomingRequestCard({
    required this.item,
    required this.isBusy,
    required this.onMarkSeen,
    required this.onAccept,
    required this.onDecline,
    this.onOpenTrip,
  });

  final DriverIncomingRequestView item;
  final bool isBusy;
  final VoidCallback onMarkSeen;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback? onOpenTrip;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final req = item.request;
    final status = req.status;

    final statusLabel = switch (status) {
      'sent' => 'New',
      'seen' => 'Seen',
      'accepted' => 'Accepted',
      'confirmed' => 'Confirmed',
      _ => status,
    };
    final isPositive = status == 'accepted' || status == 'confirmed';

    return MilkarCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: (status == 'sent' && !isBusy) ? onMarkSeen : null,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: MilkarColors.mint,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      item.rider.avatarInitials,
                      style: textTheme.titleSmall?.copyWith(
                        color: MilkarColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.rider.name, style: textTheme.titleMedium),
                        Text(
                          '${item.rider.orgName} · ${req.pickupStop} → ${req.dropStop}',
                          style: textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '₹${req.estimatedFare.round()}',
                        style: textTheme.titleSmall?.copyWith(
                          color: MilkarColors.primary,
                        ),
                      ),
                      MilkarPill(
                        label: statusLabel,
                        backgroundColor: isPositive
                            ? MilkarColors.mint
                            : MilkarColors.warning.withValues(alpha: 0.1),
                        foregroundColor: isPositive
                            ? MilkarColors.primary
                            : MilkarColors.warning,
                      ),
                    ],
                  ),
                ],
              ),
              if (item.relayNote != null) ...[
                const SizedBox(height: 8),
                MilkarPill(
                  label: item.relayNote!,
                  icon: Icons.swap_horiz_rounded,
                ),
              ],
              if (item.riderDocuments.isNotEmpty) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: item.riderDocuments
                      .take(3)
                      .map((doc) => DocumentBadgeChip(item: doc))
                      .toList(),
                ),
              ],
              if (status == 'sent' || status == 'seen') ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (status == 'sent') ...[
                      TextButton(
                        onPressed: isBusy ? null : onMarkSeen,
                        style: TextButton.styleFrom(
                          foregroundColor: MilkarColors.textSecondary,
                          visualDensity: VisualDensity.compact,
                        ),
                        child: const Text('Mark Seen'),
                      ),
                      const Spacer(),
                    ] else
                      const Spacer(),
                    OutlinedButton(
                      onPressed: isBusy ? null : onDecline,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: MilkarColors.textSecondary,
                        side: const BorderSide(color: MilkarColors.border),
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Decline'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: isBusy ? null : onAccept,
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size.zero,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text('Accept'),
                    ),
                  ],
                ),
              ] else if (status == 'confirmed' && onOpenTrip != null) ...[
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: onOpenTrip,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 42),
                  ),
                  child: const Text('Open Active Trip'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RelayTimelineCard extends StatelessWidget {
  const _RelayTimelineCard({required this.view});

  final DriverRouteView view;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final route = view.route;
    final isBike = route.vehicleType == 'bike';

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MilkarIconBadge(
                icon: isBike
                    ? Icons.two_wheeler_rounded
                    : Icons.directions_car_rounded,
                size: 40,
                iconSize: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(route.title, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      '${isBike ? 'Bike' : 'Car'} · ${route.departureTimeLabel} · Mon–Fri',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (route.womenOnlyOnly)
                const MilkarPill(
                  label: 'Women-Only',
                  icon: Icons.shield_outlined,
                ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'Relay Seat Timeline',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...List.generate(view.segments.length, (index) {
            final info = view.segments[index];
            final seg = info.segment;
            final isLast = index == view.segments.length - 1;
            final hasOccupant = info.occupantLabels.isNotEmpty;
            final isFull = seg.availableSeats == 0;

            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 22,
                    child: Column(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          margin: const EdgeInsets.only(top: 6),
                          decoration: BoxDecoration(
                            color: isFull
                                ? MilkarColors.warning
                                : MilkarColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        if (!isLast)
                          Expanded(
                            child: Container(
                              width: 2,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              color: MilkarColors.border,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isFull
                              ? MilkarColors.warning.withValues(alpha: 0.08)
                              : MilkarColors.mint.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isFull
                                ? MilkarColors.warning.withValues(alpha: 0.22)
                                : MilkarColors.primary.withValues(alpha: 0.14),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${seg.fromStop} → ${seg.toStop}',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: MilkarColors.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Text(
                                  '₹${seg.segmentFareEstimate.round()}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: isFull
                                        ? MilkarColors.warning
                                        : MilkarColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              hasOccupant
                                  ? 'Occupied · ${info.occupantLabels.join(', ')}'
                                  : '${seg.availableSeats} seat${seg.availableSeats == 1 ? '' : 's'} open',
                              style: textTheme.bodySmall?.copyWith(
                                color: isFull
                                    ? MilkarColors.warning
                                    : MilkarColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
