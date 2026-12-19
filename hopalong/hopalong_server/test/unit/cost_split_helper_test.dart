import 'package:hopalong_server/src/settlements/cost_split_helper.dart';
import 'package:test/test.dart';

void main() {
  group('CostSplitHelper.calculateRideFare', () {
    test('Car with 1 passenger (2 people) on 10 km', () {
      final res = CostSplitHelper.calculateRideFare(
        vehicleType: 'car',
        distanceKm: 10,
        passengerCount: 1,
      );
      expect(res.totalPeople, 2);
      expect(res.vehicleCostPerKm, 14.00);
      expect(res.baseCostPerKm, 7.00);
      expect(res.platformFeePerKm, 0.70);
      expect(res.totalPerPassengerPerKm, 7.70);
      expect(res.totalTripFarePerPassenger, 77.00);
      expect(res.totalPlatformFee, 7.00);
      expect(res.totalDriverPayout, 70.00);
    });

    test('Car with 2 passengers (3 people) on 10 km', () {
      final res = CostSplitHelper.calculateRideFare(
        vehicleType: 'car',
        distanceKm: 10,
        passengerCount: 2,
      );
      expect(res.totalPeople, 3);
      expect(res.baseCostPerKm, 4.67);
      expect(res.platformFeePerKm, 0.47);
      expect(res.totalPerPassengerPerKm, 5.13);
      expect(res.totalTripFarePerPassenger, 51.33);
      expect(res.totalPlatformFee, 9.33);
      expect(res.totalDriverPayout, 93.33);
    });

    test('Car with 3 passengers (4 people) on 10 km', () {
      final res = CostSplitHelper.calculateRideFare(
        vehicleType: 'car',
        distanceKm: 10,
        passengerCount: 3,
      );
      expect(res.totalPeople, 4);
      expect(res.baseCostPerKm, 3.50);
      expect(res.platformFeePerKm, 0.35);
      expect(res.totalPerPassengerPerKm, 3.85);
      expect(res.totalTripFarePerPassenger, 38.50);
      expect(res.totalPlatformFee, 10.50);
      expect(res.totalDriverPayout, 105.00);
    });

    test('Car with 4 passengers (5 people) on 10 km', () {
      final res = CostSplitHelper.calculateRideFare(
        vehicleType: 'car',
        distanceKm: 10,
        passengerCount: 4,
      );
      expect(res.totalPeople, 5);
      expect(res.baseCostPerKm, 2.80);
      expect(res.platformFeePerKm, 0.28);
      expect(res.totalPerPassengerPerKm, 3.08);
      expect(res.totalTripFarePerPassenger, 30.80);
      expect(res.totalPlatformFee, 11.20);
      expect(res.totalDriverPayout, 112.00);
    });

    test('Bike default average (4.71/km) with 1 passenger on 10 km', () {
      final res = CostSplitHelper.calculateRideFare(
        vehicleType: 'bike',
        distanceKm: 10,
        passengerCount: 1,
      );
      expect(res.bikeCategory, 'average');
      expect(res.totalPeople, 2);
      expect(res.vehicleCostPerKm, 4.71);
      expect(res.baseCostPerKm, 2.36);
      expect(res.platformFeePerKm, 0.24);
      expect(res.totalPerPassengerPerKm, 2.59);
      expect(res.totalTripFarePerPassenger, 25.91);
      expect(res.totalPlatformFee, 2.36);
      expect(res.totalDriverPayout, 23.55);
    });

    test('Configurable bike categories (commuter, scooter, cruiser)', () {
      expect(
        CostSplitHelper.calculateRideFare(
          vehicleType: 'bike',
          bikeCategory: 'commuter',
          distanceKm: 10,
          passengerCount: 1,
        ).vehicleCostPerKm,
        3.52,
      );
      expect(
        CostSplitHelper.calculateRideFare(
          vehicleType: 'bike',
          bikeCategory: 'scooter',
          distanceKm: 10,
          passengerCount: 1,
        ).vehicleCostPerKm,
        4.39,
      );
      expect(
        CostSplitHelper.calculateRideFare(
          vehicleType: 'bike',
          bikeCategory: 'cruiser',
          distanceKm: 10,
          passengerCount: 1,
        ).vehicleCostPerKm,
        6.24,
      );
    });

    test('Validation rejects invalid inputs', () {
      expect(
        () => CostSplitHelper.calculateRideFare(
          vehicleType: 'car',
          distanceKm: 10,
          passengerCount: 0,
        ),
        throwsArgumentError,
      );
      expect(
        () => CostSplitHelper.calculateRideFare(
          vehicleType: 'car',
          distanceKm: -5,
          passengerCount: 1,
        ),
        throwsArgumentError,
      );
      expect(
        () => CostSplitHelper.calculateRideFare(
          vehicleType: 'auto',
          distanceKm: 10,
          passengerCount: 1,
        ),
        throwsArgumentError,
      );
      expect(
        () => CostSplitHelper.calculateRideFare(
          vehicleType: 'bike',
          distanceKm: 10,
          passengerCount: 2,
        ),
        throwsArgumentError,
      );
    });

    test('buildUpiPayUri formats standard P2P URI', () {
      final uri = CostSplitHelper.buildUpiPayUri(
        amountInr: 51.33,
        note: 'Bowenpally to MRCET',
      );
      expect(uri, startsWith('upi://pay?pa=hopalong.pay@upi&'));
      expect(uri, contains('am=51.33'));
      expect(uri, contains('cu=INR'));
    });
  });
}
