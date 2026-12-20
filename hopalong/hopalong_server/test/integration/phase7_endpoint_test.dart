import 'package:hopalong_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Phase 7 GPS & Demo Checkout endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    Future<({AppUser arjun, AppUser riya, TripSessionView trip})>
    seedConfirmedCarTrip() async {
      final users = await endpoints.appUser.seedDemoData(sessionBuilder);
      final arjun = users.firstWhere((u) => u.name == 'Arjun');
      final riya = users.firstWhere((u) => u.name == 'Riya');

      final matches = await endpoints.ride.findSmartMatches(
        sessionBuilder,
        arjun.id!,
        'Bowenpally',
        'MRCET',
        510,
        20,
        'car',
        false,
      );
      final riyaMatch = matches.directMatches.firstWhere(
        (m) => m.driver.id == riya.id,
      );

      final funnel = await endpoints.booking.createRideRequests(
        sessionBuilder,
        arjun.id!,
        'Bowenpally',
        'MRCET',
        510,
        [
          RideRequestTargetInput(
            routeId: riyaMatch.route.id!,
            matchTier: riyaMatch.matchTier,
            pickupStop: riyaMatch.boardingStop,
            dropStop: riyaMatch.dropStop,
            startSegmentIndex: riyaMatch.startSegmentIndex,
            endSegmentIndex: riyaMatch.endSegmentIndex,
            pickupTimeLabel: riyaMatch.pickupTimeLabel,
            estimatedFare: riyaMatch.estimatedFareInr,
            acceptanceProbability: riyaMatch.acceptanceProbability,
            acceptanceLabel: riyaMatch.acceptanceLabel,
            acceptanceReason: riyaMatch.acceptanceReason,
          ),
        ],
      );
      final req = funnel.requests.first.request;
      await endpoints.booking.respondToRideRequest(
        sessionBuilder,
        req.id!,
        riya.id!,
        'accept',
        null,
      );
      await endpoints.booking.confirmDriverChoice(
        sessionBuilder,
        arjun.id!,
        req.id!,
      );
      final trip = await endpoints.trip.getOrCreateTripForRequest(
        sessionBuilder,
        req.id!,
        arjun.id!,
      );
      return (arjun: arjun, riya: riya, trip: trip);
    }

    test(
      'updateRealGpsLocation validates bounds, updates coordinates/ETA, and enables pickup range check',
      () async {
        final setup = await seedConfirmedCarTrip();

        // Invalid latitude / longitude rejected
        await expectLater(
          () => endpoints.trip.updateRealGpsLocation(
            sessionBuilder,
            setup.trip.tripId,
            setup.riya.id!,
            99.0,
            78.48,
            'driver',
          ),
          throwsA(isA<VerificationException>()),
        );
        await expectLater(
          () => endpoints.trip.updateRealGpsLocation(
            sessionBuilder,
            setup.trip.tripId,
            setup.riya.id!,
            17.4682,
            200.0,
            'driver',
          ),
          throwsA(isA<VerificationException>()),
        );

        // Move driver to rider pickup coordinates -> within 150 m!
        final moved = await endpoints.trip.updateRealGpsLocation(
          sessionBuilder,
          setup.trip.tripId,
          setup.riya.id!,
          setup.trip.riderLat + 0.0002,
          setup.trip.riderLng,
          'driver',
        );
        expect(moved.isWithinPickupRange, isTrue);
        expect(moved.distanceMeters, lessThanOrEqualTo(150));
        expect(moved.estimatedEtaMinutes, greaterThanOrEqualTo(1));

        // Update rider coordinates slightly north -> driver still updates live distance
        final riderMoved = await endpoints.trip.updateRealGpsLocation(
          sessionBuilder,
          setup.trip.tripId,
          setup.arjun.id!,
          setup.trip.riderLat + 0.0003,
          setup.trip.riderLng,
          'rider',
        );
        expect(
          riderMoved.riderLat,
          closeTo(setup.trip.riderLat + 0.0003, 1e-6),
        );
      },
    );

    test(
      'Demo Checkout creates order from DB fare, clears stale order on passenger add, rejects tampered orderId, and verifies payment',
      () async {
        final setup = await seedConfirmedCarTrip();

        // Complete trip so settlement exists
        await endpoints.trip.updateDemoLocation(
          sessionBuilder,
          setup.trip.tripId,
          setup.riya.id!,
          'near_pickup',
        );
        final qr = await endpoints.trip.getPickupQrToken(
          sessionBuilder,
          setup.trip.tripId,
          setup.arjun.id!,
        );
        await endpoints.trip.verifyPickupQrAndStartRide(
          sessionBuilder,
          setup.trip.tripId,
          setup.riya.id!,
          qr.shortCode,
        );
        await endpoints.trip.completeDropOff(
          sessionBuilder,
          setup.trip.tripId,
          setup.riya.id!,
        );

        final initial = await endpoints.settlement.getOrCreateSettlement(
          sessionBuilder,
          setup.trip.tripId,
          setup.arjun.id!,
        );

        // Create initial order
        final staleOrder = await endpoints.settlement.createDemoCheckoutOrder(
          sessionBuilder,
          initial.settlement.id!,
          setup.arjun.id!,
        );
        expect(staleOrder.orderId, startsWith('order_demo_'));
        expect(
          staleOrder.amountPaise,
          (initial.settlement.totalTripFarePerPassenger * 100).round(),
        );
        expect(staleOrder.currency, 'INR');

        // Adding a passenger changes fare and MUST clear stale orderId/gatewayStatus!
        final bumped = await endpoints.settlement.simulateAddPassenger(
          sessionBuilder,
          initial.settlement.id!,
          setup.arjun.id!,
        );
        expect(bumped.settlement.gatewayOrderId, isNull);
        expect(bumped.settlement.gatewayStatus, isNull);

        // Trying to complete with the stale orderId MUST fail!
        await expectLater(
          () => endpoints.settlement.completeAndVerifyDemoPayment(
            sessionBuilder,
            initial.settlement.id!,
            setup.arjun.id!,
            staleOrder.orderId,
            'UPI',
          ),
          throwsA(isA<VerificationException>()),
        );

        // Fresh order -> verify payment flips straight to confirmed / paid_verified!
        final freshOrder = await endpoints.settlement.createDemoCheckoutOrder(
          sessionBuilder,
          initial.settlement.id!,
          setup.arjun.id!,
        );
        expect(
          freshOrder.amountPaise,
          (bumped.settlement.totalTripFarePerPassenger * 100).round(),
        );

        // Tampered orderId rejected
        await expectLater(
          () => endpoints.settlement.completeAndVerifyDemoPayment(
            sessionBuilder,
            initial.settlement.id!,
            setup.arjun.id!,
            'order_demo_tampered',
            'Card',
          ),
          throwsA(isA<VerificationException>()),
        );

        final verified = await endpoints.settlement
            .completeAndVerifyDemoPayment(
              sessionBuilder,
              initial.settlement.id!,
              setup.arjun.id!,
              freshOrder.orderId,
              'UPI',
            );
        expect(verified.settlement.paymentStatus, 'confirmed');
        expect(verified.settlement.gatewayStatus, 'paid_verified');
        expect(verified.settlement.paymentMethod, 'in_app_demo');
        expect(verified.settlement.gatewayPaymentId, startsWith('pay_demo_'));
        expect(verified.settlement.markedPaidAt, isNotNull);
        expect(verified.settlement.confirmedAt, isNotNull);
      },
    );
  });
}
