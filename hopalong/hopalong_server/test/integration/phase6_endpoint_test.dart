import 'package:hopalong_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Phase 6 Settlement & Community endpoints', (
    sessionBuilder,
    endpoints,
  ) {
    Future<({AppUser arjun, AppUser riya, TripSessionView trip})>
    seedConfirmedTrip({required String fromStop}) async {
      final users = await endpoints.appUser.seedDemoData(sessionBuilder);
      final arjun = users.firstWhere((u) => u.name == 'Arjun');
      final riya = users.firstWhere((u) => u.name == 'Riya');

      final matches = await endpoints.ride.findSmartMatches(
        sessionBuilder,
        arjun.id!,
        fromStop,
        'MRCET',
        510,
        20,
        'any',
        false,
      );
      final riyaMatch = matches.directMatches.firstWhere(
        (m) => m.driver.id == riya.id,
      );

      final funnel = await endpoints.booking.createRideRequests(
        sessionBuilder,
        arjun.id!,
        fromStop,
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

    Future<void> completeTrip(
      AppUser arjun,
      AppUser riya,
      int tripId,
    ) async {
      await endpoints.trip.updateDemoLocation(
        sessionBuilder,
        tripId,
        riya.id!,
        'near_pickup',
      );
      final qr = await endpoints.trip.getPickupQrToken(
        sessionBuilder,
        tripId,
        arjun.id!,
      );
      await endpoints.trip.verifyPickupQrAndStartRide(
        sessionBuilder,
        tripId,
        riya.id!,
        qr.shortCode,
      );
      await endpoints.trip.completeDropOff(
        sessionBuilder,
        tripId,
        riya.id!,
      );
    }

    test(
      'settlement creation, dynamic car passenger add, payment lifecycle, dispute, and idempotent habits',
      () async {
        final setup = await seedConfirmedTrip(fromStop: 'Bowenpally');
        final habitsBefore = await endpoints.community.getCirclesOverview(
          sessionBuilder,
          setup.arjun.id!,
        );
        final ridesBefore = habitsBefore.habitProfile.totalCompletedRides;

        await completeTrip(setup.arjun, setup.riya, setup.trip.tripId);

        // Calling completeDropOff again or getOrCreateSettlement twice must NOT double-count habits!
        await endpoints.trip.completeDropOff(
          sessionBuilder,
          setup.trip.tripId,
          setup.riya.id!,
        );
        final view1 = await endpoints.settlement.getOrCreateSettlement(
          sessionBuilder,
          setup.trip.tripId,
          setup.arjun.id!,
        );
        final view2 = await endpoints.settlement.getOrCreateSettlement(
          sessionBuilder,
          setup.trip.tripId,
          setup.riya.id!,
        );
        expect(view1.settlement.id, view2.settlement.id);

        final habitsAfter = await endpoints.community.getCirclesOverview(
          sessionBuilder,
          setup.arjun.id!,
        );
        expect(habitsAfter.habitProfile.totalCompletedRides, ridesBefore + 1);
        expect(
          habitsAfter.habitProfile.totalPoints,
          greaterThan(habitsBefore.habitProfile.totalPoints),
        );

        // Simulate +1 passenger lowers per-passenger fare on car!
        final initialFare = view1.settlement.totalTripFarePerPassenger;
        final initialPassengers = view1.settlement.passengerCount;
        final bumped = await endpoints.settlement.simulateAddPassenger(
          sessionBuilder,
          view1.settlement.id!,
          setup.arjun.id!,
        );
        expect(bumped.settlement.passengerCount, initialPassengers + 1);
        expect(
          bumped.settlement.totalTripFarePerPassenger,
          lessThan(initialFare),
        );
        expect(bumped.settlement.upiPayUri, startsWith('upi://pay?'));

        // Raise & resolve GPS dispute with adjustment
        final disputed = await endpoints.settlement.raiseFareDispute(
          sessionBuilder,
          bumped.settlement.id!,
          setup.arjun.id!,
          'Actual route was shorter',
          6.0,
        );
        expect(disputed.settlement.paymentStatus, 'disputed');
        expect(disputed.latestDispute, isNotNull);

        final resolved = await endpoints.settlement.resolveFareDispute(
          sessionBuilder,
          disputed.latestDispute!.id!,
          setup.riya.id!,
          'adjust',
          'Shortened distance confirmed.',
        );
        expect(resolved.settlement.distanceKm, 6.0);
        expect(resolved.latestDispute!.status, 'resolved_adjusted');

        // Mark paid -> confirm received
        final paid = await endpoints.settlement.markSettlementPaid(
          sessionBuilder,
          resolved.settlement.id!,
          setup.arjun.id!,
          '9876543210',
        );
        expect(paid.settlement.paymentStatus, 'marked_paid');
        expect(paid.settlement.upiRefLast4, '3210');

        final confirmed = await endpoints.settlement.confirmSettlementReceived(
          sessionBuilder,
          paid.settlement.id!,
          setup.riya.id!,
        );
        expect(confirmed.settlement.paymentStatus, 'confirmed');
      },
    );

    test(
      'simulateAddPassenger rejects bike trips over 1 passenger',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');
        final kabir = users.firstWhere((u) => u.name == 'Kabir');

        final matches = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          15,
          'bike',
          false,
        );
        final kabirMatch = matches.directMatches.first;
        final funnel = await endpoints.booking.createRideRequests(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          [
            RideRequestTargetInput(
              routeId: kabirMatch.route.id!,
              matchTier: kabirMatch.matchTier,
              pickupStop: kabirMatch.boardingStop,
              dropStop: kabirMatch.dropStop,
              startSegmentIndex: kabirMatch.startSegmentIndex,
              endSegmentIndex: kabirMatch.endSegmentIndex,
              pickupTimeLabel: kabirMatch.pickupTimeLabel,
              estimatedFare: kabirMatch.estimatedFareInr,
              acceptanceProbability: kabirMatch.acceptanceProbability,
              acceptanceLabel: kabirMatch.acceptanceLabel,
              acceptanceReason: kabirMatch.acceptanceReason,
            ),
          ],
        );
        final req = funnel.requests.first.request;
        await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          req.id!,
          kabir.id!,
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
        await completeTrip(arjun, kabir, trip.tripId);

        final settlement = await endpoints.settlement.getOrCreateSettlement(
          sessionBuilder,
          trip.tripId,
          arjun.id!,
        );
        expect(settlement.settlement.vehicleType, 'bike');
        await expectLater(
          () => endpoints.settlement.simulateAddPassenger(
            sessionBuilder,
            settlement.settlement.id!,
            arjun.id!,
          ),
          throwsA(isA<VerificationException>()),
        );
      },
    );

    test(
      'triggerLateDriverCancelAndBackup deducts reliability -5, restores seats, and excludes cancelled driver',
      () async {
        final setup = await seedConfirmedTrip(fromStop: 'Suchitra Junction');
        final riyaBefore = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          setup.riya.id!,
        );

        final backup = await endpoints.settlement
            .triggerLateDriverCancelAndBackup(
              sessionBuilder,
              setup.trip.tripId,
              setup.riya.id!,
              'Traffic stuck near Bowenpally',
            );
        expect(backup.event.reliabilityDelta, -5);
        expect(
          backup.backupOptions.any((m) => m.driver.id == setup.riya.id),
          isFalse,
        );

        final riyaAfter = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          setup.riya.id!,
        );
        expect(
          riyaAfter.user.reliabilityScore,
          riyaBefore.user.reliabilityScore - 5,
        );

        final riyaRoutes = await endpoints.ride.getDriverRoutes(
          sessionBuilder,
          setup.riya.id!,
        );
        expect(riyaRoutes.first.segments[2].segment.availableSeats, 1);
      },
    );

    test(
      'redeemReferralCode awards +50 to both users and blocks self-referral and duplicate redemption',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');
        final riya = users.firstWhere((u) => u.name == 'Riya');

        final arjunBefore = await endpoints.community.getCirclesOverview(
          sessionBuilder,
          arjun.id!,
        );
        final riyaBefore = await endpoints.community.getCirclesOverview(
          sessionBuilder,
          riya.id!,
        );

        // Self-referral blocked
        await expectLater(
          () => endpoints.community.redeemReferralCode(
            sessionBuilder,
            riya.id!,
            'MRCET-RIDE',
          ),
          throwsA(isA<VerificationException>()),
        );

        // Valid redemption awards +50 to both
        final arjunAfter = await endpoints.community.redeemReferralCode(
          sessionBuilder,
          arjun.id!,
          'MRCET-RIDE',
        );
        final riyaAfter = await endpoints.community.getCirclesOverview(
          sessionBuilder,
          riya.id!,
        );
        expect(
          arjunAfter.habitProfile.totalPoints,
          arjunBefore.habitProfile.totalPoints + 50,
        );
        expect(
          riyaAfter.habitProfile.totalPoints,
          riyaBefore.habitProfile.totalPoints + 50,
        );

        // Duplicate blocked
        await expectLater(
          () => endpoints.community.redeemReferralCode(
            sessionBuilder,
            arjun.id!,
            'HOP-MEERA',
          ),
          throwsA(isA<VerificationException>()),
        );
      },
    );
  });
}
