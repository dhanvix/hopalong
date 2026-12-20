// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hopalong_client/hopalong_client.dart';
import 'package:latlong2/latlong.dart';

import '../theme/milkar_theme.dart';

/// Interactive OpenStreetMap corridor widget using `flutter_map` + `latlong2`.
/// Includes route polyline, stop pins, live driver/rider markers, OSM
/// attribution, and a calm fallback if tiles cannot load.
class LiveCorridorMap extends StatefulWidget {
  const LiveCorridorMap({
    super.key,
    required this.trip,
    this.height = 220,
  });

  final TripSessionView trip;
  final double height;

  @override
  State<LiveCorridorMap> createState() => _LiveCorridorMapState();
}

class _LiveCorridorMapState extends State<LiveCorridorMap> {
  final MapController _mapController = MapController();
  bool _hasTileError = false;

  @override
  void didUpdateWidget(covariant LiveCorridorMap oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trip.driverLat != widget.trip.driverLat ||
        oldWidget.trip.driverLng != widget.trip.driverLng) {
      // Smoothly center on driver only when coordinates shift materially.
      try {
        _mapController.move(
          LatLng(widget.trip.driverLat, widget.trip.driverLng),
          _mapController.camera.zoom,
        );
      } catch (_) {
        // Ignore if map controller isn't attached yet.
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final routePoints = trip.corridorStops
        .map((s) => LatLng(s.latitude, s.longitude))
        .toList();
    final driverPoint = LatLng(trip.driverLat, trip.driverLng);
    final riderPoint = LatLng(trip.riderLat, trip.riderLng);

    final center = routePoints.isNotEmpty
        ? LatLng(
            (trip.driverLat + trip.riderLat) / 2,
            (trip.driverLng + trip.riderLng) / 2,
          )
        : driverPoint;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: widget.height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: MilkarColors.background,
          border: Border.all(color: MilkarColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: center,
                initialZoom: 12.6,
                minZoom: 10,
                maxZoom: 18,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'app.hopalong.commute',
                  errorTileCallback: (_, _, _) {
                    if (!_hasTileError && mounted) {
                      setState(() => _hasTileError = true);
                    }
                  },
                ),
                if (routePoints.length >= 2)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: routePoints,
                        strokeWidth: 4,
                        color: MilkarColors.primary.withValues(alpha: 0.85),
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    // Corridor stop pins
                    ...trip.corridorStops.asMap().entries.map((entry) {
                      final i = entry.key;
                      final stop = entry.value;
                      final isEnd = i == trip.corridorStops.length - 1;
                      final isStart = i == 0;
                      return Marker(
                        point: LatLng(stop.latitude, stop.longitude),
                        width: 24,
                        height: 24,
                        child: Tooltip(
                          message: stop.name,
                          child: Container(
                            decoration: BoxDecoration(
                              color: isStart || isEnd
                                  ? MilkarColors.textPrimary
                                  : MilkarColors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: MilkarColors.primary,
                                width: 2,
                              ),
                            ),
                            child: isEnd
                                ? const Icon(
                                    Icons.flag_rounded,
                                    size: 12,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ),
                      );
                    }),
                    // Rider pickup marker
                    Marker(
                      point: riderPoint,
                      width: 30,
                      height: 30,
                      child: Tooltip(
                        message: 'Rider (${trip.riderName})',
                        child: Container(
                          decoration: BoxDecoration(
                            color: MilkarColors.mint,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: MilkarColors.primary,
                              width: 2,
                            ),
                          ),
                          child: const Icon(
                            Icons.person_pin_circle_rounded,
                            size: 16,
                            color: MilkarColors.primary,
                          ),
                        ),
                      ),
                    ),
                    // Live Driver marker
                    Marker(
                      point: driverPoint,
                      width: 34,
                      height: 34,
                      child: Tooltip(
                        message: 'Driver (${trip.driverName})',
                        child: Container(
                          decoration: BoxDecoration(
                            color: MilkarColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x33000000),
                                blurRadius: 6,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            trip.vehicleLabel == 'Bike'
                                ? Icons.two_wheeler_rounded
                                : Icons.directions_car_rounded,
                            size: 17,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Calm fallback chip if tiles fail to load offline
            if (_hasTileError)
              Positioned(
                top: 8,
                left: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: MilkarColors.surface.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: MilkarColors.border),
                  ),
                  child: Text(
                    'Map tiles unavailable — live corridor markers remain active.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

            // OSM Attribution pill
            Positioned(
              right: 6,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  '© OpenStreetMap contributors',
                  style: TextStyle(
                    fontSize: 9,
                    color: MilkarColors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
