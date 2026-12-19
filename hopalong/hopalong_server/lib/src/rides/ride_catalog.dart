import 'dart:math';

import '../generated/protocol.dart';
import '../settlements/cost_split_helper.dart';

/// Curated Hyderabad stop catalog and local haversine/time math helpers.
/// Runs 100% locally with zero paid map APIs.
abstract final class RideCatalog {
  static const double roadFactor = 1.25;
  static const double meetPointMaxStraightLineKm = 4.5;
  static const double carFarePerKm = 4.0;
  static const double bikeFarePerKm = 2.0;

  /// Realistic Hyderabad corridor stops.
  static List<RouteStop> availableStops() => [
    RouteStop(
      name: 'Secunderabad',
      latitude: 17.4399,
      longitude: 78.4983,
      sequenceIndex: 0,
    ),
    RouteStop(
      name: 'Bowenpally',
      latitude: 17.4682,
      longitude: 78.4811,
      sequenceIndex: 1,
    ),
    RouteStop(
      name: 'Suchitra Junction',
      latitude: 17.5008,
      longitude: 78.4783,
      sequenceIndex: 2,
    ),
    RouteStop(
      name: 'Kompally',
      latitude: 17.5366,
      longitude: 78.4845,
      sequenceIndex: 3,
    ),
    RouteStop(
      name: 'Gundlapochampally',
      latitude: 17.5562,
      longitude: 78.4728,
      sequenceIndex: 4,
    ),
    RouteStop(
      name: 'MRCET',
      latitude: 17.5612,
      longitude: 78.4586,
      sequenceIndex: 5,
    ),
    RouteStop(
      name: 'Alwal',
      latitude: 17.5015,
      longitude: 78.5082,
      sequenceIndex: 6,
    ),
    RouteStop(
      name: 'Sainikpuri',
      latitude: 17.4882,
      longitude: 78.5389,
      sequenceIndex: 7,
    ),
    RouteStop(
      name: 'Financial District',
      latitude: 17.4193,
      longitude: 78.3422,
      sequenceIndex: 8,
    ),
    RouteStop(
      name: 'Hitech City',
      latitude: 17.4435,
      longitude: 78.3772,
      sequenceIndex: 9,
    ),
    RouteStop(
      name: 'Kondapur',
      latitude: 17.4622,
      longitude: 78.3568,
      sequenceIndex: 10,
    ),
    RouteStop(
      name: 'Madhapur',
      latitude: 17.4486,
      longitude: 78.3908,
      sequenceIndex: 11,
    ),
  ];

  static final Map<String, RouteStop> _stopMap = {
    for (final stop in availableStops()) stop.name: stop,
  };

  /// Looks up a stop by exact display name.
  static RouteStop? findStop(String name) => _stopMap[name.trim()];

  /// Straight-line haversine distance in kilometers.
  static double straightLineKm(RouteStop a, RouteStop b) {
    const earthRadiusKm = 6371.0;
    final dLat = _toRadians(b.latitude - a.latitude);
    final dLon = _toRadians(b.longitude - a.longitude);
    final lat1 = _toRadians(a.latitude);
    final lat2 = _toRadians(b.latitude);

    final h =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(h), sqrt(1 - h));
    return earthRadiusKm * c;
  }

  /// Estimated road distance in km (haversine * 1.25 road factor).
  static double roadDistanceKm(String fromStop, String toStop) {
    final a = findStop(fromStop);
    final b = findStop(toStop);
    if (a == null || b == null) return 3.0;
    final km = straightLineKm(a, b) * roadFactor;
    return _round1(max(km, 1.0));
  }

  /// Estimated travel minutes between consecutive stops.
  /// Calibrated for Hyderabad morning corridor (~32 km/h effective average).
  static int estimatedMinutes(double distanceKm) {
    return max(4, (distanceKm * 1.75).round());
  }

  /// Total vehicle baseline cost per km (delegated to [CostSplitHelper]).
  static double baseFarePerKm(String vehicleType) {
    return vehicleType == 'bike'
        ? CostSplitHelper.defaultBikeCostPerKm
        : CostSplitHelper.carTotalCostPerKm;
  }

  /// Single-source-of-truth fare estimate per passenger (1 driver + 1 passenger
  /// baseline) using [CostSplitHelper.calculateRideFare].
  static double fareEstimate(double distanceKm, String vehicleType) {
    return CostSplitHelper.calculateRideFare(
      vehicleType: vehicleType,
      distanceKm: max(distanceKm, 0.5),
      passengerCount: 1,
    ).totalTripFarePerPassenger;
  }

  /// Builds a normalized corridor key (e.g. `Sainikpuri -> Financial District`).
  static String corridorTag(String fromStop, String toStop) {
    return '${fromStop.trim()} -> ${toStop.trim()}';
  }

  /// Formats minutes from midnight as 24-hour `HH:mm`.
  static String formatMinutes(int totalMinutes) {
    final wrapped = ((totalMinutes % 1440) + 1440) % 1440;
    final hours = (wrapped ~/ 60).toString().padLeft(2, '0');
    final mins = (wrapped % 60).toString().padLeft(2, '0');
    return '$hours:$mins';
  }

  /// Returns ISO date string `YYYY-MM-DD` (UTC).
  static String todayIsoDate() {
    final now = DateTime.now().toUtc();
    final y = now.year.toString().padLeft(4, '0');
    final m = now.month.toString().padLeft(2, '0');
    final d = now.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Builds normalized `RouteSegment` rows for an ordered stop list.
  static List<RouteSegment> buildSegments({
    required int routeId,
    required List<String> stopNames,
    required int totalSeats,
    required String vehicleType,
  }) {
    final segments = <RouteSegment>[];
    for (var i = 0; i < stopNames.length - 1; i++) {
      final from = stopNames[i];
      final to = stopNames[i + 1];
      final distance = roadDistanceKm(from, to);
      segments.add(
        RouteSegment(
          routeId: routeId,
          sequenceIndex: i,
          fromStop: from,
          toStop: to,
          distanceKm: distance,
          estimatedMinutes: estimatedMinutes(distance),
          availableSeats: totalSeats,
          totalSeats: totalSeats,
          segmentFareEstimate: fareEstimate(distance, vehicleType),
        ),
      );
    }
    return segments;
  }

  /// Known female demo driver emails for Women-Only matching filters.
  static const Set<String> _knownWomenEmails = {
    'riya.sharma@mrcet.edu.in',
    'meera.rao@mrcet.edu.in',
    'neha.kulkarni@mrcet.edu.in',
  };

  /// Known male demo emails so `womenOnlyOnly` routes remain women-only.
  static const Set<String> _knownMenEmails = {
    'arjun.reddy@mrcet.edu.in',
    'kabir.nair@mrcet.edu.in',
    'rohan.verma@mrcet.edu.in',
  };

  /// Returns true when the user is eligible as a woman driver for Women-Only searches.
  static bool isWomanDriver(AppUser driver) {
    return driver.womenOnlyPreference ||
        _knownWomenEmails.contains(driver.email.toLowerCase());
  }

  /// Returns true when the rider is allowed to see a `womenOnlyOnly` route.
  static bool canAccessWomenOnlyRoute(AppUser rider) {
    if (rider.womenOnlyPreference) return true;
    if (_knownWomenEmails.contains(rider.email.toLowerCase())) return true;
    if (_knownMenEmails.contains(rider.email.toLowerCase())) return false;
    return false;
  }

  static double _toRadians(double deg) => deg * pi / 180.0;
  static double _round1(double value) => (value * 10).round() / 10.0;
}
