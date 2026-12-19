/// Reusable pricing and cost-splitting calculation result for HopAlong.
/// All displayed currency fields are rounded to 2 decimal places after keeping
/// full floating-point precision during intermediate calculations.
class RideFareBreakdown {
  const RideFareBreakdown({
    required this.vehicleType,
    required this.bikeCategory,
    required this.distanceKm,
    required this.passengerCount,
    required this.totalPeople,
    required this.vehicleCostPerKm,
    required this.baseCostPerKm,
    required this.platformFeePerKm,
    required this.totalPerPassengerPerKm,
    required this.totalTripFarePerPassenger,
    required this.totalPlatformFee,
    required this.totalDriverPayout,
  });

  final String vehicleType;
  final String? bikeCategory;
  final double distanceKm;
  final int passengerCount;
  final int totalPeople;
  final double vehicleCostPerKm;
  final double baseCostPerKm;
  final double platformFeePerKm;
  final double totalPerPassengerPerKm;
  final double totalTripFarePerPassenger;
  final double totalPlatformFee;
  final double totalDriverPayout;
}

/// Single source of truth for HopAlong's updated pricing & cost-splitting rules.
/// Driver/owner NEVER pays on the platform, but IS included in
/// `totalPeople = 1 + passengerCount` when dividing total vehicle cost.
abstract final class CostSplitHelper {
  /// Configurable platform fee rate (10% added on top of each passenger's base share).
  static const double platformFeeRate = 0.10;

  /// Fixed car baseline total cost per km (fuel + maintenance).
  static const double carTotalCostPerKm = 14.0;

  /// Configurable bike total cost per km by category.
  static const Map<String, double> bikeCategoryCostPerKm = {
    'commuter': 3.52,
    'scooter': 4.39,
    'cruiser': 6.24,
  };

  /// Default average bike cost per km used when `bikeCategory` is `'average'` or omitted.
  static const double defaultBikeCostPerKm = 4.71;

  /// Demo P2P UPI handle.
  static const String demoUpiId = 'hopalong.pay@upi';

  /// Rounds a currency amount to 2 decimal places with IEEE-754 epsilon safety
  /// (so e.g. `2.355 -> 2.36` and `0.2355 -> 0.24` reliably).
  static double round2(double value) {
    final sign = value < 0 ? -1.0 : 1.0;
    return sign * (((value.abs() * 100.0) + 1e-9).round() / 100.0);
  }

  /// Calculates the exact fare breakdown for a car or bike ride share.
  static RideFareBreakdown calculateRideFare({
    required String vehicleType,
    required double distanceKm,
    required int passengerCount,
    String bikeCategory = 'average',
  }) {
    final normalizedVehicle = vehicleType.trim().toLowerCase();
    if (normalizedVehicle != 'car' && normalizedVehicle != 'bike') {
      throw ArgumentError.value(
        vehicleType,
        'vehicleType',
        'Must be "car" or "bike".',
      );
    }
    if (!distanceKm.isFinite || distanceKm <= 0) {
      throw ArgumentError.value(
        distanceKm,
        'distanceKm',
        'Must be a finite number greater than 0.',
      );
    }
    if (passengerCount < 1) {
      throw ArgumentError.value(
        passengerCount,
        'passengerCount',
        'Must be at least 1.',
      );
    }
    if (normalizedVehicle == 'bike' && passengerCount > 1) {
      throw ArgumentError.value(
        passengerCount,
        'passengerCount',
        'Bikes support a maximum of 1 passenger + 1 rider.',
      );
    }

    String? resolvedBikeCategory;
    late final double vehicleCostPerKm;
    if (normalizedVehicle == 'car') {
      resolvedBikeCategory = null;
      vehicleCostPerKm = carTotalCostPerKm;
    } else {
      final normalizedCat = bikeCategory.trim().toLowerCase();
      if (normalizedCat.isEmpty || normalizedCat == 'average') {
        resolvedBikeCategory = 'average';
        vehicleCostPerKm = defaultBikeCostPerKm;
      } else if (bikeCategoryCostPerKm.containsKey(normalizedCat)) {
        resolvedBikeCategory = normalizedCat;
        vehicleCostPerKm = bikeCategoryCostPerKm[normalizedCat]!;
      } else {
        throw ArgumentError.value(
          bikeCategory,
          'bikeCategory',
          'Must be "average", "commuter", "scooter", or "cruiser".',
        );
      }
    }

    final totalPeople = 1 + passengerCount;
    final baseCostPerKmRaw = vehicleCostPerKm / totalPeople;
    final platformFeePerKmRaw = baseCostPerKmRaw * platformFeeRate;
    final totalPerPassengerPerKmRaw = baseCostPerKmRaw + platformFeePerKmRaw;

    return RideFareBreakdown(
      vehicleType: normalizedVehicle,
      bikeCategory: resolvedBikeCategory,
      distanceKm: round2(distanceKm),
      passengerCount: passengerCount,
      totalPeople: totalPeople,
      vehicleCostPerKm: round2(vehicleCostPerKm),
      baseCostPerKm: round2(baseCostPerKmRaw),
      platformFeePerKm: round2(platformFeePerKmRaw),
      totalPerPassengerPerKm: round2(totalPerPassengerPerKmRaw),
      totalTripFarePerPassenger: round2(totalPerPassengerPerKmRaw * distanceKm),
      totalPlatformFee: round2(
        platformFeePerKmRaw * passengerCount * distanceKm,
      ),
      totalDriverPayout: round2(baseCostPerKmRaw * passengerCount * distanceKm),
    );
  }

  /// Builds a standard P2P `upi://pay` URI for the passenger's share.
  static String buildUpiPayUri({
    String upiId = demoUpiId,
    required double amountInr,
    required String note,
  }) {
    final encodedNote = Uri.encodeComponent(note.trim());
    final amountStr = round2(amountInr).toStringAsFixed(2);
    return 'upi://pay?pa=$upiId&pn=HopAlong%20Ride%20Share&am=$amountStr&cu=INR&tn=$encodedNote';
  }

  /// Returns an approximate solo-seat CO2 saved estimate in kg (`~0.12 kg/km`).
  static double estimateCo2SavedKg(double distanceKm) {
    return round2(distanceKm * 0.12);
  }

  /// Returns the current IST (`UTC+05:30`) date key formatted as `YYYY-MM-DD`.
  static String istDateKey([DateTime? utcNow]) {
    final ist = (utcNow ?? DateTime.now().toUtc()).toUtc().add(
      const Duration(hours: 5, minutes: 30),
    );
    final y = ist.year.toString().padLeft(4, '0');
    final m = ist.month.toString().padLeft(2, '0');
    final d = ist.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Checks whether [newDateKey] is the next weekday after [prevDateKey]
  /// (Mon after Fri/Sat/Sun counts as continuing a weekday streak!).
  static bool isNextWeekday(String prevDateKey, String newDateKey) {
    final prev = DateTime.tryParse(prevDateKey);
    final curr = DateTime.tryParse(newDateKey);
    if (prev == null || curr == null) return false;
    final diffDays = curr.difference(prev).inDays;
    if (diffDays <= 0) return false;
    if (diffDays == 1) return true;
    // Friday -> Monday (3 days), Saturday -> Monday (2 days), Sunday -> Monday (1 day)
    if (curr.weekday == DateTime.monday &&
        (prev.weekday == DateTime.friday ||
            prev.weekday == DateTime.saturday) &&
        diffDays <= 3) {
      return true;
    }
    return false;
  }

  /// Computes updated unlocked badge CSV from total completed rides & streak.
  static String computeBadgesCsv({
    required String existingCsv,
    required int totalRides,
    required int currentStreak,
  }) {
    final badges = existingCsv
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet();
    if (totalRides >= 1) badges.add('First Shared Ride');
    if (totalRides >= 5) badges.add('Corridor Regular');
    if (totalRides >= 10) badges.add('Eco Commuter');
    if (currentStreak >= 3) badges.add('3-Day Streak');
    if (currentStreak >= 5) badges.add('Weekday Warrior');
    return badges.join(',');
  }
}
