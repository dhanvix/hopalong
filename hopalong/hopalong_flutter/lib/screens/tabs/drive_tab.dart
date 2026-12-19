// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../../client.dart';
import '../../theme/milkar_theme.dart';
import '../../widgets/milkar_card.dart';
import '../../widgets/offer_route_sheet.dart';

/// Drive tab displaying active driver routes with a vertical Relay Seat Timeline
/// and a clean `+ Offer Route` action sheet.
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
  List<RouteStop> _stops = const [];
  bool _isLoading = false;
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
      _loadData();
    }
  }

  Future<void> _loadData() async {
    final userId = widget.activeUser?.id;
    if (userId == null) {
      setState(() => _routes = const []);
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
      ]);
      if (!mounted) return;
      setState(() {
        _routes = results[0] as List<DriverRouteView>;
        _stops = results[1] as List<RouteStop>;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorText = 'Could not load offered routes.';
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
