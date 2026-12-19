import 'package:hopalong_server/src/bookings/acceptance_probability.dart';
import 'package:hopalong_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Booking Phase 4 endpoints', (sessionBuilder, endpoints) {
    test(
      'acceptance probability scores direct_overlap higher than smart_meet_point and stays within 25-95',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final riya = users.firstWhere((u) => u.name == 'Riya');
        final riyaProfile = await endpoints.appUser.getUserTrustProfile(
          sessionBuilder,
          riya.id!,
        );

        final direct = AcceptanceProbability.compute(
          matchTier: 'direct_overlap',
          timeDiffMinutes: 3,
          driver: riya,
          verification: riyaProfile.verification,
          availableSeats: 2,
        );
        final meetPoint = AcceptanceProbability.compute(
          matchTier: 'smart_meet_point',
          timeDiffMinutes: 12,
          driver: riya,
          verification: riyaProfile.verification,
          availableSeats: 1,
        );

        expect(direct.probability, greaterThan(meetPoint.probability));
        expect(direct.probability, inInclusiveRange(25, 95));
        expect(meetPoint.probability, inInclusiveRange(25, 95));
        expect(direct.label, 'High');
        expect(direct.reason, contains('Direct overlap'));
        expect(meetPoint.reason, contains('Meet-point'));
      },
    );

    test(
      'request funnel transitions sent -> seen -> accepted / declined and skips duplicate active requests',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');
        final riya = users.firstWhere((u) => u.name == 'Riya');
        final kabir = users.firstWhere((u) => u.name == 'Kabir');

        final matches = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          20,
          'any',
          false,
        );
        expect(matches.directMatches.length, greaterThanOrEqualTo(2));

        final targets = matches.directMatches
            .map(
              (m) => RideRequestTargetInput(
                routeId: m.route.id!,
                matchTier: m.matchTier,
                pickupStop: m.boardingStop,
                dropStop: m.dropStop,
                startSegmentIndex: m.startSegmentIndex,
                endSegmentIndex: m.endSegmentIndex,
                pickupTimeLabel: m.pickupTimeLabel,
                estimatedFare: m.estimatedFareInr,
                acceptanceProbability: m.acceptanceProbability,
                acceptanceLabel: m.acceptanceLabel,
                acceptanceReason: m.acceptanceReason,
              ),
            )
            .toList();

        final funnel = await endpoints.booking.createRideRequests(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          targets,
        );
        expect(funnel.sentCount, targets.length);
        expect(funnel.seenCount, 0);
        expect(funnel.acceptedCount, 0);

        // Sending the same targets again skips duplicates cleanly.
        final deduped = await endpoints.booking.createRideRequests(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          targets,
        );
        expect(deduped.requests.length, targets.length);

        final riyaReq = deduped.requests.firstWhere(
          (r) => r.driver.id == riya.id,
        );
        final kabirReq = deduped.requests.firstWhere(
          (r) => r.driver.id == kabir.id,
        );

        final seen = await endpoints.booking.markRequestSeen(
          sessionBuilder,
          riyaReq.request.id!,
          riya.id!,
        );
        expect(seen.status, 'seen');

        final accepted = await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          riyaReq.request.id!,
          riya.id!,
          'accept',
          'Ready at Suchitra!',
        );
        expect(accepted.status, 'accepted');

        final declined = await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          kabirReq.request.id!,
          kabir.id!,
          'decline',
          'Running late today.',
        );
        expect(declined.status, 'declined');

        final active = await endpoints.booking.getActiveRiderFunnel(
          sessionBuilder,
          arjun.id!,
        );
        expect(active, isNotNull);
        expect(active!.acceptedCount, 1);
        expect(active.declinedCount, 1);
        expect(active.sentCount, 0);
        expect(active.seenCount, 0);
      },
    );

    test(
      'confirmDriverChoice atomically claims booked segments, auto-releases siblings, rejects double-booking, and cancel restores seats',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');
        final riya = users.firstWhere((u) => u.name == 'Riya');
        final kabir = users.firstWhere((u) => u.name == 'Kabir');

        final matches = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          20,
          'any',
          false,
        );
        final riyaMatch = matches.directMatches.firstWhere(
          (m) => m.driver.id == riya.id,
        );
        final kabirMatch = matches.directMatches.firstWhere(
          (m) => m.driver.id == kabir.id,
        );

        final funnel = await endpoints.booking.createRideRequests(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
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

        final riyaReq = funnel.requests
            .firstWhere((r) => r.driver.id == riya.id)
            .request;
        final kabirReq = funnel.requests
            .firstWhere((r) => r.driver.id == kabir.id)
            .request;

        await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          riyaReq.id!,
          riya.id!,
          'accept',
          null,
        );
        await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          kabirReq.id!,
          kabir.id!,
          'accept',
          null,
        );

        // Rohan also requests the same seat on Riya's route and gets accepted BEFORE Arjun confirms.
        final rohan = await endpoints.appUser.getUserByEmail(
          sessionBuilder,
          'rohan.verma@mrcet.edu.in',
        );
        final rohanFunnel = await endpoints.booking.createRideRequests(
          sessionBuilder,
          rohan!.id!,
          'Suchitra Junction',
          'MRCET',
          515,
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
        final rohanRiyaReq = rohanFunnel.requests.first.request;
        await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          rohanRiyaReq.id!,
          riya.id!,
          'accept',
          null,
        );

        // Arjun confirms Riya -> segments 2 & 3 become 0, segment 1 stays 1!
        final confirmed = await endpoints.booking.confirmDriverChoice(
          sessionBuilder,
          arjun.id!,
          riyaReq.id!,
        );
        expect(confirmed.batch.status, 'confirmed');
        expect(confirmed.batch.confirmedRequestId, riyaReq.id);

        final confirmedKabir = confirmed.requests
            .firstWhere((r) => r.driver.id == kabir.id)
            .request;
        expect(confirmedKabir.status, 'auto_released');

        final riyaRoutes = await endpoints.ride.getDriverRoutes(
          sessionBuilder,
          riya.id!,
        );
        final segs = riyaRoutes.first.segments;
        expect(segs[0].segment.availableSeats, 0); // Neha
        expect(
          segs[1].segment.availableSeats,
          1,
        ); // Bowenpally -> Suchitra STILL OPEN!
        expect(segs[2].segment.availableSeats, 0); // Arjun
        expect(segs[3].segment.availableSeats, 0); // Arjun
        expect(segs[2].occupantLabels.first, contains('Arjun'));

        // Rohan tries to double-book the now-full seat -> MUST reject cleanly!
        await expectLater(
          () => endpoints.booking.confirmDriverChoice(
            sessionBuilder,
            rohan.id!,
            rohanRiyaReq.id!,
          ),
          throwsA(isA<VerificationException>()),
        );

        // Arjun cancels -> segments 2 & 3 restore to 1, segment 0 stays 0 (Neha)!
        final cancelled = await endpoints.booking.cancelConfirmedBooking(
          sessionBuilder,
          arjun.id!,
          riyaReq.id!,
        );
        expect(cancelled.batch.status, 'cancelled');

        final restoredRoutes = await endpoints.ride.getDriverRoutes(
          sessionBuilder,
          riya.id!,
        );
        final restoredSegs = restoredRoutes.first.segments;
        expect(restoredSegs[0].segment.availableSeats, 0); // Neha untouched
        expect(restoredSegs[1].segment.availableSeats, 1);
        expect(restoredSegs[2].segment.availableSeats, 1);
        expect(restoredSegs[3].segment.availableSeats, 1);
      },
    );

    test(
      'simulateDemoResponses advances sent requests to accepted without altering declined rows',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');
        final riya = users.firstWhere((u) => u.name == 'Riya');
        final kabir = users.firstWhere((u) => u.name == 'Kabir');

        final matches = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          20,
          'any',
          false,
        );
        final targets = matches.directMatches
            .map(
              (m) => RideRequestTargetInput(
                routeId: m.route.id!,
                matchTier: m.matchTier,
                pickupStop: m.boardingStop,
                dropStop: m.dropStop,
                startSegmentIndex: m.startSegmentIndex,
                endSegmentIndex: m.endSegmentIndex,
                pickupTimeLabel: m.pickupTimeLabel,
                estimatedFare: m.estimatedFareInr,
                acceptanceProbability: m.acceptanceProbability,
                acceptanceLabel: m.acceptanceLabel,
                acceptanceReason: m.acceptanceReason,
              ),
            )
            .toList();

        final funnel = await endpoints.booking.createRideRequests(
          sessionBuilder,
          arjun.id!,
          'Suchitra Junction',
          'MRCET',
          515,
          targets,
        );

        final kabirReq = funnel.requests
            .firstWhere((r) => r.driver.id == kabir.id)
            .request;
        await endpoints.booking.respondToRideRequest(
          sessionBuilder,
          kabirReq.id!,
          kabir.id!,
          'decline',
          null,
        );

        final simulated = await endpoints.booking.simulateDemoResponses(
          sessionBuilder,
          funnel.batch.id!,
        );
        final riyaAfter = simulated.requests
            .firstWhere((r) => r.driver.id == riya.id)
            .request;
        final kabirAfter = simulated.requests
            .firstWhere((r) => r.driver.id == kabir.id)
            .request;

        expect(riyaAfter.status, 'accepted');
        expect(kabirAfter.status, 'declined');
      },
    );
  });
}
