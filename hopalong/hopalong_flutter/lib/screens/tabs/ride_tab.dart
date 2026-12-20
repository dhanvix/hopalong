import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../../client.dart';
import '../../models/demo_role.dart';
import '../../theme/milkar_theme.dart';
import '../../widgets/autopilot_plan_sheet.dart';
import '../../widgets/compare_drivers_sheet.dart';
import '../../widgets/document_badge_chip.dart';
import '../../widgets/match_detail_sheet.dart';
import '../../widgets/milkar_card.dart';
import '../active_trip_screen.dart';

/// Ride tab featuring Live Request Funnel / Confirmed Ride card,
/// Morning Autopilot, Quick Find Ride with Acceptance Probability pills,
/// 3-Tier Rare-Route Rescue, and Compare & Confirm sheet.
class RideTab extends StatefulWidget {
  const RideTab({
    super.key,
    required this.selectedRole,
    required this.activeUser,
    this.serverError,
    this.onRetryLoadUser,
  });

  final DemoRole selectedRole;
  final AppUser? activeUser;
  final String? serverError;
  final Future<void> Function()? onRetryLoadUser;

  @override
  State<RideTab> createState() => _RideTabState();
}

class _RideTabState extends State<RideTab> {
  List<RouteStop> _stops = const [];
  MorningAutopilotView? _autopilot;
  bool _isRespondingAutopilot = false;

  FunnelUpdateView? _activeFunnel;
  StreamSubscription<FunnelUpdateView>? _funnelSubscription;
  int? _subscribedBatchId;
  bool _isRequesting = false;
  bool _isSimulating = false;
  bool _isCancelling = false;

  String _fromStop = 'Bowenpally';
  String _toStop = 'MRCET';
  int _preferredMinutes = 510; // 08:30
  int _flexMinutes = 15;
  String _vehiclePref = 'any';
  bool _womenOnly = false;

  bool _isSearching = false;
  bool _isJoiningWaitlist = false;
  MatchSearchResult? _searchResult;
  String? _errorText;
  final Set<int> _expandedDocRouteIds = {};

  static const _timePresets = <int, String>{
    480: '08:00',
    505: '08:25',
    510: '08:30',
    525: '08:45',
    540: '09:00',
  };
  static const _flexPresets = [10, 15, 25];

  @override
  void initState() {
    super.initState();
    _womenOnly =
        widget.activeUser?.womenOnlyPreference ?? widget.selectedRole.womenOnly;
    _loadStops();
    _loadAutopilot();
    _loadActiveFunnel();
  }

  @override
  void didUpdateWidget(covariant RideTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeUser?.id != widget.activeUser?.id ||
        oldWidget.selectedRole != widget.selectedRole) {
      _cancelFunnelStream();
      setState(() {
        _womenOnly =
            widget.activeUser?.womenOnlyPreference ??
            widget.selectedRole.womenOnly;
        _searchResult = null;
        _activeFunnel = null;
        _errorText = null;
        _expandedDocRouteIds.clear();
      });
      _loadAutopilot();
      _loadActiveFunnel();
    }
  }

  @override
  void dispose() {
    _cancelFunnelStream();
    super.dispose();
  }

  void _cancelFunnelStream() {
    _funnelSubscription?.cancel();
    _funnelSubscription = null;
    _subscribedBatchId = null;
  }

  void _subscribeFunnel(int batchId) {
    if (_subscribedBatchId == batchId && _funnelSubscription != null) return;
    _cancelFunnelStream();
    _subscribedBatchId = batchId;

    _funnelSubscription = client.booking
        .watchFunnelUpdates(batchId)
        .listen(
          (update) {
            if (!mounted) return;
            setState(() {
              if (update.batch.status == 'cancelled') {
                _activeFunnel = null;
                _cancelFunnelStream();
              } else {
                _activeFunnel = update;
              }
            });
          },
          onError: (_) {
            // Keep last DB snapshot visible if stream drops temporarily.
          },
        );
  }

  Future<void> _loadStops() async {
    try {
      final stops = await client.ride.getAvailableStops();
      if (!mounted) return;
      setState(() => _stops = stops);
    } catch (_) {
      // Keep calm fallback list.
    }
  }

  Future<void> _loadAutopilot() async {
    final userId = widget.activeUser?.id;
    if (userId == null) {
      setState(() => _autopilot = null);
      return;
    }

    try {
      final view = await client.ride.getMorningAutopilot(userId);
      if (!mounted) return;
      setState(() => _autopilot = view);
    } catch (_) {
      if (!mounted) return;
      setState(() => _autopilot = null);
    }
  }

  Future<void> _loadActiveFunnel() async {
    final userId = widget.activeUser?.id;
    if (userId == null) return;

    try {
      final funnel = await client.booking.getActiveRiderFunnel(userId);
      if (!mounted) return;
      setState(() => _activeFunnel = funnel);
      if (funnel?.batch.id != null) {
        _subscribeFunnel(funnel!.batch.id!);
      }
    } catch (_) {
      // Keep calm UI without intrusive error on cold load.
    }
  }

  Future<void> _respondAutopilot(String action) async {
    final planId = _autopilot?.plan.id;
    if (planId == null || _isRespondingAutopilot) return;

    setState(() => _isRespondingAutopilot = true);
    try {
      final updatedPlan = await client.ride.respondMorningAutopilot(
        planId,
        action,
      );
      if (!mounted) return;
      setState(() {
        _autopilot = MorningAutopilotView(
          plan: updatedPlan,
          topMatch: _autopilot?.topMatch,
        );
        _isRespondingAutopilot = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isRespondingAutopilot = false;
        _errorText = 'Could not update autopilot response.';
      });
    }
  }

  Future<void> _runSearch() async {
    var userId = widget.activeUser?.id;
    if (userId == null && widget.onRetryLoadUser != null) {
      setState(() {
        _isSearching = true;
        _errorText = null;
      });
      await widget.onRetryLoadUser!();
      if (!mounted) return;
      userId = widget.activeUser?.id;
      if (userId == null) {
        setState(() {
          _isSearching = false;
          _errorText =
              widget.serverError ??
              'Could not load demo user from $resolvedServerUrl. Tap Find Rides to retry.';
        });
        return;
      }
    } else if (userId == null) {
      setState(() => _errorText = 'Loading demo user. Try again in a moment.');
      return;
    }
    if (_fromStop == _toStop) {
      setState(() => _errorText = 'Choose different pickup and drop stops.');
      return;
    }

    setState(() {
      _isSearching = true;
      _errorText = null;
      _expandedDocRouteIds.clear();
    });
    try {
      final result = await client.ride.findSmartMatches(
        userId,
        _fromStop,
        _toStop,
        _preferredMinutes,
        _flexMinutes,
        _vehiclePref,
        _womenOnly,
      );
      if (!mounted) return;
      setState(() {
        _searchResult = result;
        _isSearching = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSearching = false;
        _errorText = 'Could not search rides right now.';
      });
    }
  }

  RideRequestTargetInput _toTargetInput(RideMatchItem match) {
    final meetNote =
        match.matchTier == 'smart_meet_point' && match.meetPointWalkKm != null
        ? 'Meet at ${match.boardingStop} (~${match.meetPointWalkKm} km)'
        : null;
    return RideRequestTargetInput(
      routeId: match.route.id!,
      matchTier: match.matchTier,
      pickupStop: match.boardingStop,
      dropStop: match.dropStop,
      startSegmentIndex: match.startSegmentIndex,
      endSegmentIndex: match.endSegmentIndex,
      pickupTimeLabel: match.pickupTimeLabel,
      estimatedFare: match.estimatedFareInr,
      meetPointNote: meetNote,
      acceptanceProbability: match.acceptanceProbability,
      acceptanceLabel: match.acceptanceLabel,
      acceptanceReason: match.acceptanceReason,
    );
  }

  Future<void> _requestMatches(List<RideMatchItem> matches) async {
    final userId = widget.activeUser?.id;
    if (userId == null || matches.isEmpty || _isRequesting) return;

    setState(() {
      _isRequesting = true;
      _errorText = null;
    });
    try {
      final funnel = await client.booking.createRideRequests(
        userId,
        _fromStop,
        _toStop,
        _preferredMinutes,
        matches.map(_toTargetInput).toList(),
      );
      if (!mounted) return;
      setState(() {
        _activeFunnel = funnel;
        _isRequesting = false;
      });
      if (funnel.batch.id != null) {
        _subscribeFunnel(funnel.batch.id!);
      }
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isRequesting = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isRequesting = false;
        _errorText = 'Could not send ride request right now.';
      });
    }
  }

  Future<void> _simulateDemoResponses() async {
    final batchId = _activeFunnel?.batch.id;
    if (batchId == null || _isSimulating) return;

    setState(() {
      _isSimulating = true;
      _errorText = null;
    });
    try {
      final updated = await client.booking.simulateDemoResponses(batchId);
      if (!mounted) return;
      setState(() {
        _activeFunnel = updated;
        _isSimulating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSimulating = false;
        _errorText = 'Could not simulate responses.';
      });
    }
  }

  Future<void> _confirmDriver(int requestId) async {
    final userId = widget.activeUser?.id;
    if (userId == null) return;

    final updated = await client.booking.confirmDriverChoice(userId, requestId);
    if (!mounted) return;
    setState(() {
      _activeFunnel = updated;
      _searchResult = null;
    });
  }

  Future<void> _cancelConfirmedBooking(int requestId) async {
    final userId = widget.activeUser?.id;
    if (userId == null || _isCancelling) return;

    setState(() {
      _isCancelling = true;
      _errorText = null;
    });
    try {
      await client.booking.cancelConfirmedBooking(userId, requestId);
      if (!mounted) return;
      _cancelFunnelStream();
      setState(() {
        _activeFunnel = null;
        _isCancelling = false;
      });
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isCancelling = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isCancelling = false;
        _errorText = 'Could not cancel booking.';
      });
    }
  }

  Future<void> _joinWaitlist() async {
    final userId = widget.activeUser?.id;
    final current = _searchResult;
    if (userId == null || current == null || _isJoiningWaitlist) return;

    setState(() => _isJoiningWaitlist = true);
    try {
      final count = await client.ride.joinWaitlist(
        userId,
        current.fromStop,
        current.toStop,
        _preferredMinutes,
      );
      if (!mounted) return;
      setState(() {
        _searchResult = current.copyWith(
          waitlistCount: count,
          alreadyWaitlisted: true,
        );
        _isJoiningWaitlist = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isJoiningWaitlist = false;
        _errorText = 'Could not join corridor waitlist.';
      });
    }
  }

  void _applyDemoPreset({
    required String from,
    required String to,
  }) {
    setState(() {
      _fromStop = from;
      _toStop = to;
      _preferredMinutes = 510;
      _flexMinutes = 15;
      _vehiclePref = 'any';
      _womenOnly = false;
    });
    _runSearch();
  }

  void _openAutopilotSheet() {
    final userId = widget.activeUser?.id;
    if (userId == null) return;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => AutopilotPlanSheet(
        riderUserId: userId,
        initialFrom: _fromStop,
        initialTo: _toStop,
        initialMinutes: _preferredMinutes,
        initialFlex: _flexMinutes,
        initialVehiclePref: _vehiclePref,
        initialWomenOnly: _womenOnly,
        onSaved: (_) => _loadAutopilot(),
      ),
    );
  }

  void _openMatchDetail(RideMatchItem match) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => MatchDetailSheet(
        match: match,
        isRequesting: _isRequesting,
        onRequestSeat: widget.activeUser?.id != null
            ? () => _requestMatches([match])
            : null,
      ),
    );
  }

  void _openCompareSheet(FunnelUpdateView funnel) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => CompareDriversSheet(
        funnel: funnel,
        onConfirm: _confirmDriver,
      ),
    );
  }

  String _formatMinutes(int mins) {
    final h = (mins ~/ 60).toString().padLeft(2, '0');
    final m = (mins % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final stopNames = _stops.isNotEmpty
        ? _stops.map((s) => s.name).toList()
        : const [
            'Secunderabad',
            'Bowenpally',
            'Suchitra Junction',
            'Kompally',
            'Gundlapochampally',
            'MRCET',
            'Alwal',
            'Sainikpuri',
            'Financial District',
            'Hitech City',
            'Kondapur',
            'Madhapur',
          ];

    final funnel = _activeFunnel;
    final activeOrCompletedItem = funnel?.batch.status == 'confirmed'
        ? funnel!.requests
              .where(
                (r) =>
                    r.request.status == 'confirmed' ||
                    r.request.status == 'completed',
              )
              .firstOrNull
        : null;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        // 0. Confirmed / Completed Ride card OR Live Request Funnel card
        if (activeOrCompletedItem != null) ...[
          _ConfirmedRideCard(
            item: activeOrCompletedItem,
            isCancelling: _isCancelling,
            onOpenTrip:
                widget.activeUser == null ||
                    activeOrCompletedItem.request.id == null
                ? () {}
                : () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ActiveTripScreen(
                          requestId: activeOrCompletedItem.request.id!,
                          currentUser: widget.activeUser!,
                        ),
                      ),
                    );
                    if (mounted) _loadActiveFunnel();
                  },
            onCancel: () {
              final id = activeOrCompletedItem.request.id;
              if (id != null) _cancelConfirmedBooking(id);
            },
            onDismissCompleted: () {
              _cancelFunnelStream();
              setState(() => _activeFunnel = null);
            },
          ),
          const SizedBox(height: 16),
        ] else if (funnel != null &&
            funnel.batch.status == 'open' &&
            funnel.requests.isNotEmpty) ...[
          _LiveFunnelCard(
            funnel: funnel,
            isSimulating: _isSimulating,
            onSimulate: _simulateDemoResponses,
            onCompare: () => _openCompareSheet(funnel),
          ),
          const SizedBox(height: 16),
        ],

        // 1. Morning Autopilot card (only when user has an active recurring plan)
        if (_autopilot != null) ...[
          _MorningAutopilotCard(
            view: _autopilot!,
            isBusy: _isRespondingAutopilot,
            onRespond: _respondAutopilot,
            onViewMatch: _autopilot!.topMatch != null
                ? () => _openMatchDetail(_autopilot!.topMatch!)
                : null,
          ),
          const SizedBox(height: 16),
        ],

        // 2. Quick Find Ride card
        MilkarCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const MilkarIconBadge(
                    icon: Icons.directions_car_outlined,
                    size: 40,
                    iconSize: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ready for your commute?',
                          style: textTheme.titleMedium,
                        ),
                        Text(
                          'Smart matches & relay seats.',
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _StopDropdown(
                label: 'From',
                value: stopNames.contains(_fromStop)
                    ? _fromStop
                    : stopNames.first,
                items: stopNames,
                icon: Icons.trip_origin_rounded,
                onChanged: (value) {
                  if (value != null) setState(() => _fromStop = value);
                },
              ),
              const SizedBox(height: 10),
              _StopDropdown(
                label: 'To',
                value: stopNames.contains(_toStop) ? _toStop : stopNames.last,
                items: stopNames,
                icon: Icons.location_on_outlined,
                onChanged: (value) {
                  if (value != null) setState(() => _toStop = value);
                },
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  PopupMenuButton<int>(
                    onSelected: (v) => setState(() => _preferredMinutes = v),
                    itemBuilder: (_) => _timePresets.entries
                        .map(
                          (e) => PopupMenuItem<int>(
                            value: e.key,
                            child: Text(e.value),
                          ),
                        )
                        .toList(),
                    child: _CompactChip(
                      icon: Icons.schedule_rounded,
                      label: _formatMinutes(_preferredMinutes),
                    ),
                  ),
                  PopupMenuButton<int>(
                    onSelected: (v) => setState(() => _flexMinutes = v),
                    itemBuilder: (_) => _flexPresets
                        .map(
                          (e) => PopupMenuItem<int>(
                            value: e,
                            child: Text('±$e min'),
                          ),
                        )
                        .toList(),
                    child: _CompactChip(
                      icon: Icons.tune_rounded,
                      label: '±$_flexMinutes min',
                    ),
                  ),
                  _TogglePillChip(
                    label: 'Women-Only',
                    icon: Icons.shield_outlined,
                    isSelected: _womenOnly,
                    onTap: () => setState(() => _womenOnly = !_womenOnly),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final entry in const {
                    'any': 'Any',
                    'car': 'Car',
                    'bike': 'Bike',
                  }.entries)
                    _TogglePillChip(
                      label: entry.value,
                      isSelected: _vehiclePref == entry.key,
                      onTap: () => setState(() => _vehiclePref = entry.key),
                    ),
                ],
              ),
              if (_errorText != null) ...[
                const SizedBox(height: 12),
                MilkarPill(
                  label: _errorText!,
                  icon: Icons.info_outline_rounded,
                  backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                  foregroundColor: MilkarColors.warning,
                ),
              ],
              const SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: _isSearching ? null : _runSearch,
                icon: _isSearching
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.search_rounded, size: 18),
                label: Text(_isSearching ? 'Finding rides...' : 'Find Rides'),
              ),
              const SizedBox(height: 6),
              Center(
                child: TextButton(
                  onPressed: widget.activeUser?.id == null
                      ? null
                      : _openAutopilotSheet,
                  style: TextButton.styleFrom(
                    foregroundColor: MilkarColors.textSecondary,
                    visualDensity: VisualDensity.compact,
                  ),
                  child: const Text('Save as Daily Autopilot'),
                ),
              ),
            ],
          ),
        ),

        // Subtle demo presets for effortless testing
        const SizedBox(height: 14),
        Text(
          'Try demo routes',
          style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _DemoPresetChip(
              label: 'Relay: Bowenpally → MRCET',
              onTap: () => _applyDemoPreset(from: 'Bowenpally', to: 'MRCET'),
            ),
            _DemoPresetChip(
              label: 'Meet-Point: Alwal → MRCET',
              onTap: () => _applyDemoPreset(from: 'Alwal', to: 'MRCET'),
            ),
            _DemoPresetChip(
              label: 'Rare: Sainikpuri → Financial District',
              onTap: () => _applyDemoPreset(
                from: 'Sainikpuri',
                to: 'Financial District',
              ),
            ),
          ],
        ),

        // 3. Match Results section (progressive disclosure)
        if (_searchResult != null) ...[
          const SizedBox(height: 20),
          _buildMatchResults(context, _searchResult!),
        ],
      ],
    );
  }

  Widget _buildMatchResults(BuildContext context, MatchSearchResult result) {
    final textTheme = Theme.of(context).textTheme;

    if (result.tier == 'direct_overlap') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${result.directMatches.length} verified match${result.directMatches.length == 1 ? '' : 'es'}',
                  style: textTheme.titleSmall,
                ),
              ),
              if (result.directMatches.length >= 2)
                TextButton(
                  onPressed: _isRequesting
                      ? null
                      : () => _requestMatches(result.directMatches),
                  style: TextButton.styleFrom(
                    foregroundColor: MilkarColors.primary,
                  ),
                  child: Text(
                    _isRequesting ? 'Sending...' : 'Request All Matches',
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ...result.directMatches.map(
            (match) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _MatchResultCard(
                match: match,
                isExpanded: _expandedDocRouteIds.contains(match.route.id),
                onToggleDocs: () {
                  final id = match.route.id;
                  if (id == null) return;
                  setState(() {
                    if (_expandedDocRouteIds.contains(id)) {
                      _expandedDocRouteIds.remove(id);
                    } else {
                      _expandedDocRouteIds.add(id);
                    }
                  });
                },
                onViewMatch: () => _openMatchDetail(match),
              ),
            ),
          ),
        ],
      );
    }

    if (result.tier == 'smart_meet_point') {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Smart Meet-Point', style: textTheme.titleSmall),
              ),
              if (result.meetPointMatches.length >= 2)
                TextButton(
                  onPressed: _isRequesting
                      ? null
                      : () => _requestMatches(result.meetPointMatches),
                  style: TextButton.styleFrom(
                    foregroundColor: MilkarColors.primary,
                  ),
                  child: Text(
                    _isRequesting ? 'Sending...' : 'Request All Matches',
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ...result.meetPointMatches.map(
            (match) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _MeetPointCard(
                originStop: result.fromStop,
                match: match,
                onViewMatch: () => _openMatchDetail(match),
              ),
            ),
          ),
        ],
      );
    }

    // Tier 3: Corridor Waitlist
    return _WaitlistRescueCard(
      result: result,
      isJoining: _isJoiningWaitlist,
      onJoin: _joinWaitlist,
    );
  }
}

class _LiveFunnelCard extends StatelessWidget {
  const _LiveFunnelCard({
    required this.funnel,
    required this.isSimulating,
    required this.onSimulate,
    required this.onCompare,
  });

  final FunnelUpdateView funnel;
  final bool isSimulating;
  final VoidCallback onSimulate;
  final VoidCallback onCompare;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final hasAccepted = funnel.acceptedCount >= 1;

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const MilkarPill(
                label: 'Live Request Funnel',
                icon: Icons.bolt_rounded,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${funnel.batch.fromStop} → ${funnel.batch.toStop}',
                  style: textTheme.bodySmall,
                  textAlign: TextAlign.end,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _FunnelCountPill(
                label: 'Sent',
                count: funnel.sentCount,
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 13,
                color: MilkarColors.textSecondary,
              ),
              const SizedBox(width: 4),
              _FunnelCountPill(
                label: 'Seen',
                count: funnel.seenCount,
                isWarning: funnel.seenCount > 0,
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 13,
                color: MilkarColors.textSecondary,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: _FunnelCountPill(
                  label: 'Accepted',
                  count: funnel.acceptedCount,
                  isHighlighted: hasAccepted,
                ),
              ),
            ],
          ),
          if (hasAccepted) ...[
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: onCompare,
              child: Text(
                'Compare & Confirm (${funnel.acceptedCount})',
              ),
            ),
          ],
          const SizedBox(height: 6),
          Center(
            child: TextButton(
              onPressed: isSimulating ? null : onSimulate,
              style: TextButton.styleFrom(
                foregroundColor: MilkarColors.textSecondary,
                visualDensity: VisualDensity.compact,
              ),
              child: Text(
                isSimulating
                    ? 'Simulating responses...'
                    : 'Demo: Advance Responses',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FunnelCountPill extends StatelessWidget {
  const _FunnelCountPill({
    required this.label,
    required this.count,
    this.isHighlighted = false,
    this.isWarning = false,
  });

  final String label;
  final int count;
  final bool isHighlighted;
  final bool isWarning;

  @override
  Widget build(BuildContext context) {
    final bg = isHighlighted
        ? MilkarColors.mint
        : (isWarning
              ? MilkarColors.warning.withValues(alpha: 0.1)
              : MilkarColors.background);
    final fg = isHighlighted
        ? MilkarColors.primary
        : (isWarning ? MilkarColors.warning : MilkarColors.textSecondary);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isHighlighted
              ? MilkarColors.primary.withValues(alpha: 0.2)
              : MilkarColors.border,
        ),
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            '$label · $count',
            maxLines: 1,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w700,
              fontSize: 11.5,
            ),
          ),
        ),
      ),
    );
  }
}

class _ConfirmedRideCard extends StatelessWidget {
  const _ConfirmedRideCard({
    required this.item,
    required this.isCancelling,
    required this.onOpenTrip,
    required this.onCancel,
    required this.onDismissCompleted,
  });

  final FunnelRequestItemView item;
  final bool isCancelling;
  final VoidCallback onOpenTrip;
  final VoidCallback onCancel;
  final VoidCallback onDismissCompleted;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final req = item.request;
    final vehicleLabel = item.vehicleType == 'bike' ? 'Bike' : 'Car';
    final isCompleted = req.status == 'completed';

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MilkarPill(
                label: isCompleted ? 'Completed' : 'Confirmed',
                icon: isCompleted
                    ? Icons.verified_user_outlined
                    : Icons.check_circle_rounded,
              ),
              const Spacer(),
              Text(
                '₹${req.estimatedFare.round()}',
                style: textTheme.titleMedium?.copyWith(
                  color: MilkarColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${item.driver.name} · $vehicleLabel',
            style: textTheme.titleLarge,
          ),
          const SizedBox(height: 4),
          Text(
            '${req.pickupStop} → ${req.dropStop} · Pickup ${req.pickupTimeLabel}',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          Text(
            isCompleted
                ? 'Privacy closed: chat cleared, masked line expired & QR revoked.'
                : 'Rotating Pickup QR, Digital ID, live chat & SOS ready.',
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 14),
          ElevatedButton(
            onPressed: onOpenTrip,
            child: Text(isCompleted ? 'Open Summary' : 'Open Active Trip'),
          ),
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: isCompleted
                  ? onDismissCompleted
                  : (isCancelling ? null : onCancel),
              style: TextButton.styleFrom(
                foregroundColor: MilkarColors.textSecondary,
                visualDensity: VisualDensity.compact,
              ),
              child: Text(
                isCompleted
                    ? 'Start New Search'
                    : (isCancelling ? 'Cancelling...' : 'Cancel Booking'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MorningAutopilotCard extends StatelessWidget {
  const _MorningAutopilotCard({
    required this.view,
    required this.isBusy,
    required this.onRespond,
    this.onViewMatch,
  });

  final MorningAutopilotView view;
  final bool isBusy;
  final ValueChanged<String> onRespond;
  final VoidCallback? onViewMatch;

  String _formatTime(int mins) {
    final h = (mins ~/ 60).toString().padLeft(2, '0');
    final m = (mins % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final plan = view.plan;
    final status = plan.lastActionStatus;
    final match = view.topMatch;

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const MilkarPill(
                label: 'Mon–Fri Autopilot',
                icon: Icons.autorenew_rounded,
              ),
              const Spacer(),
              if (status == 'in')
                const MilkarPill(
                  label: "You're In",
                  icon: Icons.check_circle_rounded,
                )
              else if (status == 'skipped')
                MilkarPill(
                  label: 'Skipped Today',
                  backgroundColor: MilkarColors.background,
                  foregroundColor: MilkarColors.textSecondary,
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${plan.fromStop} → ${plan.toStop}',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 2),
          Text(
            '${_formatTime(plan.preferredMinutes)} (±${plan.flexMinutes} min)',
            style: textTheme.bodySmall,
          ),
          if (match != null) ...[
            const SizedBox(height: 10),
            InkWell(
              onTap: onViewMatch,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: MilkarColors.background,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: MilkarColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.verified_rounded,
                      size: 16,
                      color: MilkarColors.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${match.driver.name} (${match.route.vehicleType}) · ${match.pickupTimeLabel} · ₹${match.estimatedFareInr.round()}',
                        style: textTheme.bodySmall?.copyWith(
                          color: MilkarColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: MilkarColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: isBusy ? null : () => onRespond('in'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(0, 42),
                  ),
                  child: const Text("I'm In"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: isBusy ? null : () => onRespond('skipped'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 42),
                    foregroundColor: MilkarColors.textPrimary,
                    side: const BorderSide(color: MilkarColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Skip Today'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MatchResultCard extends StatelessWidget {
  const _MatchResultCard({
    required this.match,
    required this.isExpanded,
    required this.onToggleDocs,
    required this.onViewMatch,
  });

  final RideMatchItem match;
  final bool isExpanded;
  final VoidCallback onToggleDocs;
  final VoidCallback onViewMatch;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final vehicleLabel = match.route.vehicleType == 'bike' ? 'Bike' : 'Car';
    final visibleDocs = isExpanded
        ? match.documents
        : match.documents.take(2).toList();
    final hiddenCount = match.documents.length - visibleDocs.length;
    final isHighProb = match.acceptanceLabel == 'High';

    return MilkarCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: MilkarColors.mint,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  match.driver.avatarInitials,
                  style: textTheme.titleSmall?.copyWith(
                    color: MilkarColors.primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(match.driver.name, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      '${match.driver.orgName} · $vehicleLabel · ${match.driver.reliabilityScore}% Reliable',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '₹${match.estimatedFareInr.round()}',
                    style: textTheme.titleMedium?.copyWith(
                      color: MilkarColors.primary,
                    ),
                  ),
                  Text(
                    match.pickupTimeLabel,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              MilkarPill(
                label:
                    '${match.acceptanceProbability}% · ${match.acceptanceLabel}',
                backgroundColor: isHighProb
                    ? MilkarColors.mint
                    : MilkarColors.warning.withValues(alpha: 0.1),
                foregroundColor: isHighProb
                    ? MilkarColors.primary
                    : MilkarColors.warning,
              ),
              if (match.isRelaySeat)
                MilkarPill(
                  label: match.relayNote != null
                      ? 'Relay Seat · ${match.relayNote}'
                      : 'Relay Seat',
                  icon: Icons.swap_horiz_rounded,
                ),
              ...visibleDocs.map((doc) => DocumentBadgeChip(item: doc)),
              if (hiddenCount > 0)
                InkWell(
                  onTap: onToggleDocs,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: MilkarColors.background,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: MilkarColors.border),
                    ),
                    child: Text(
                      '+$hiddenCount',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${match.boardingStop} → ${match.dropStop} · ${match.distanceKm} km',
                  style: textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: onViewMatch,
                style: OutlinedButton.styleFrom(
                  foregroundColor: MilkarColors.primary,
                  side: const BorderSide(color: MilkarColors.primary),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('View Match'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MeetPointCard extends StatelessWidget {
  const _MeetPointCard({
    required this.originStop,
    required this.match,
    required this.onViewMatch,
  });

  final String originStop;
  final RideMatchItem match;
  final VoidCallback onViewMatch;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isHighProb = match.acceptanceLabel == 'High';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: MilkarColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: MilkarColors.warning.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              MilkarPill(
                label:
                    'Smart Meet-Point · ~${match.meetPointWalkKm ?? 3.0} km away',
                icon: Icons.place_outlined,
                backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                foregroundColor: MilkarColors.warning,
              ),
              MilkarPill(
                label:
                    '${match.acceptanceProbability}% · ${match.acceptanceLabel}',
                backgroundColor: isHighProb
                    ? MilkarColors.mint
                    : MilkarColors.warning.withValues(alpha: 0.1),
                foregroundColor: isHighProb
                    ? MilkarColors.primary
                    : MilkarColors.warning,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'No doorstep ride from $originStop yet — meet at ${match.boardingStop} to ride with ${match.driver.name} at ${match.pickupTimeLabel}.',
            style: textTheme.bodyMedium?.copyWith(
              color: MilkarColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: match.documents
                .take(2)
                .map((doc) => DocumentBadgeChip(item: doc))
                .toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${match.boardingStop} → ${match.dropStop} · ₹${match.estimatedFareInr.round()} share',
                  style: textTheme.bodySmall,
                ),
              ),
              OutlinedButton(
                onPressed: onViewMatch,
                style: OutlinedButton.styleFrom(
                  foregroundColor: MilkarColors.primary,
                  side: const BorderSide(color: MilkarColors.primary),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('View Match'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WaitlistRescueCard extends StatelessWidget {
  const _WaitlistRescueCard({
    required this.result,
    required this.isJoining,
    required this.onJoin,
  });

  final MatchSearchResult result;
  final bool isJoining;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return MilkarCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MilkarIconBadge(
            icon: Icons.groups_outlined,
            size: 42,
            iconSize: 20,
          ),
          const SizedBox(height: 14),
          Text(
            '${result.waitlistCount} commuter${result.waitlistCount == 1 ? '' : 's'} already waiting',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            '${result.fromStop} → ${result.toStop} has no live route yet.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: (result.alreadyWaitlisted || isJoining) ? null : onJoin,
            child: Text(
              result.alreadyWaitlisted
                  ? 'Joined Corridor Waitlist'
                  : (isJoining ? 'Joining...' : 'Join Corridor Waitlist'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StopDropdown extends StatelessWidget {
  const _StopDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.icon,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final IconData icon;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, size: 18, color: MilkarColors.primary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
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
      items: items
          .map(
            (stop) => DropdownMenuItem<String>(
              value: stop,
              child: Text(stop, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
    );
  }
}

class _CompactChip extends StatelessWidget {
  const _CompactChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: MilkarColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: MilkarColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: MilkarColors.textSecondary),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MilkarColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TogglePillChip extends StatelessWidget {
  const _TogglePillChip({
    required this.label,
    this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData? icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? MilkarColors.mint : MilkarColors.background,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected ? MilkarColors.primary : MilkarColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 14,
                  color: isSelected
                      ? MilkarColors.primary
                      : MilkarColors.textSecondary,
                ),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? MilkarColors.primary
                      : MilkarColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DemoPresetChip extends StatelessWidget {
  const _DemoPresetChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onTap,
      backgroundColor: MilkarColors.surface,
      side: const BorderSide(color: MilkarColors.border),
      labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: MilkarColors.textPrimary,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
