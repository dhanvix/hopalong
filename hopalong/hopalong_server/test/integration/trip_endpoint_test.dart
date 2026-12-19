import 'package:hopalong_server/src/generated/protocol.dart';
import 'package:hopalong_server/src/trips/trip_crypto_helper.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Trip Phase 5 endpoints', (sessionBuilder, endpoints) {
    Future<({AppUser arjun, AppUser riya, RideRequest confirmedReq})>
    seedConfirmedTrip() async {
      final users = await endpoints.appUser.seedDemoData(sessionBuilder);
      final arjun = users.firstWhere((u) => u.name == 'Arjun');
      final riya = users.firstWhere((u) => u.name == 'Riya');

      final matches = await endpoints.ride.findSmartMatches(
        sessionBuilder,
        arjun.id!,
        'Bowenpally',
        'MRCET',
        510,
        15,
        'any',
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
      final confirmed = await endpoints.booking.confirmDriverChoice(
        sessionBuilder,
        arjun.id!,
        req.id!,
      );
      return (
        arjun: arjun,
        riya: riya,
        confirmedReq: confirmed.requests.first.request,
      );
    }

    test(
      'rotating QR accepts current/previous window and rejects wrong, expired (w-2), or revoked codes',
      () {
        final secret = TripCryptoHelper.generateQrSecret();
        final now = DateTime.now().toUtc();
        final currentWindow = TripCryptoHelper.currentWindowIndex(now);
        final currentCode = TripCryptoHelper.deriveShortCode(
          secret: secret,
          tripId: 42,
          windowIndex: currentWindow,
        );
        final prevCode = TripCryptoHelper.deriveShortCode(
          secret: secret,
          tripId: 42,
          windowIndex: currentWindow - 1,
        );
        final expiredCode = TripCryptoHelper.deriveShortCode(
          secret: secret,
          tripId: 42,
          windowIndex: currentWindow - 2,
        );

        expect(
          TripCryptoHelper.validateQrInput(
            secret: secret,
            tripId: 42,
            codeOrPayload: currentCode,
            now: now,
          ),
          isTrue,
        );
        expect(
          TripCryptoHelper.validateQrInput(
            secret: secret,
            tripId: 42,
            codeOrPayload: TripCryptoHelper.encodeQrPayload(
              tripId: 42,
              windowIndex: currentWindow - 1,
              shortCode: prevCode,
            ),
            now: now,
          ),
          isTrue,
        );
        expect(
          TripCryptoHelper.validateQrInput(
            secret: secret,
            tripId: 42,
            codeOrPayload: TripCryptoHelper.encodeQrPayload(
              tripId: 42,
              windowIndex: currentWindow - 2,
              shortCode: expiredCode,
            ),
            now: now,
          ),
          isFalse,
        );
        expect(
          TripCryptoHelper.validateQrInput(
            secret: secret,
            tripId: 42,
            codeOrPayload: 'ZZZZZZ',
            now: now,
          ),
          isFalse,
        );
        expect(
          TripCryptoHelper.validateQrInput(
            secret: '',
            tripId: 42,
            codeOrPayload: currentCode,
            now: now,
          ),
          isFalse,
        );
      },
    );

    test(
      'verifyPickupQrAndStartRide enforces pure <=150m GPS proximity and valid rotating QR',
      () async {
        final setup = await seedConfirmedTrip();
        final trip = await endpoints.trip.getOrCreateTripForRequest(
          sessionBuilder,
          setup.confirmedReq.id!,
          setup.arjun.id!,
        );
        expect(trip.tripStatus, 'awaiting_pickup');
        expect(trip.isWithinPickupRange, isFalse);

        final qr = await endpoints.trip.getPickupQrToken(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
        );
        expect(qr.valid, isTrue);
        expect(qr.shortCode.length, 6);

        // Move far (~420m) -> MUST reject GPS proximity!
        final far = await endpoints.trip.updateDemoLocation(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
          'far_pickup',
        );
        expect(far.distanceMeters, greaterThan(150));

        await expectLater(
          () => endpoints.trip.verifyPickupQrAndStartRide(
            sessionBuilder,
            trip.tripId,
            setup.riya.id!,
            qr.qrPayload,
          ),
          throwsA(isA<VerificationException>()),
        );

        // Move near (~40m) + wrong code -> MUST reject invalid code!
        final near = await endpoints.trip.updateDemoLocation(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
          'near_pickup',
        );
        expect(near.isWithinPickupRange, isTrue);

        await expectLater(
          () => endpoints.trip.verifyPickupQrAndStartRide(
            sessionBuilder,
            trip.tripId,
            setup.riya.id!,
            'BADCOD',
          ),
          throwsA(isA<VerificationException>()),
        );

        // Move near + valid code -> MUST start ride!
        final started = await endpoints.trip.verifyPickupQrAndStartRide(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
          qr.shortCode,
        );
        expect(started.tripStatus, 'in_ride');
        expect(started.gpsCheckPassed, isTrue);
      },
    );

    test(
      'chat, masked call, SOS persistence, and atomic completeDropOff enforce privacy auto-close',
      () async {
        final setup = await seedConfirmedTrip();
        final trip = await endpoints.trip.getOrCreateTripForRequest(
          sessionBuilder,
          setup.confirmedReq.id!,
          setup.arjun.id!,
        );

        // Chat & masked call work while awaiting pickup
        final sentMsg = await endpoints.trip.sendTripChatMessage(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
          "I'm at the gate",
        );
        expect(sentMsg.body, "I'm at the gate");

        final messagesBefore = await endpoints.trip.getTripChatMessages(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
        );
        expect(messagesBefore, hasLength(1));

        final callBefore = await endpoints.trip.logMaskedCallAttempt(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
        );
        expect(callBefore.allowed, isTrue);
        expect(callBefore.proxyNumber, contains('XXXX'));

        // Cannot drop off before pickup QR verification
        await expectLater(
          () => endpoints.trip.completeDropOff(
            sessionBuilder,
            trip.tripId,
            setup.riya.id!,
          ),
          throwsA(isA<VerificationException>()),
        );

        // Verify pickup & start ride
        await endpoints.trip.updateDemoLocation(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
          'near_pickup',
        );
        final qr = await endpoints.trip.getPickupQrToken(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
        );
        await endpoints.trip.verifyPickupQrAndStartRide(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
          qr.shortCode,
        );

        // Trigger & resolve SOS alert
        final sos = await endpoints.trip.triggerSosAlert(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
          'Testing SOS flow',
        );
        expect(sos.alert.status, 'active');
        expect(sos.alert.trustedContactName, 'Suresh Reddy');
        expect(sos.helplines, isNotEmpty);

        final resolved = await endpoints.trip.resolveSosAlert(
          sessionBuilder,
          sos.alert.id!,
          setup.arjun.id!,
        );
        expect(resolved.status, 'resolved');

        // Advance stop & complete drop-off
        final advanced = await endpoints.trip.updateDemoLocation(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
          'advance_stop',
        );
        expect(advanced.currentStopIndex, 1);

        final completed = await endpoints.trip.completeDropOff(
          sessionBuilder,
          trip.tripId,
          setup.riya.id!,
        );
        expect(completed.tripStatus, 'completed');
        expect(completed.chatActive, isFalse);
        expect(completed.maskedLineActive, isFalse);
        expect(completed.qrRevoked, isTrue);
        expect(completed.chatMessageCount, 0);

        // After drop-off: QR expired, chat cleared & blocked, masked call expired!
        final qrAfter = await endpoints.trip.getPickupQrToken(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
        );
        expect(qrAfter.valid, isFalse);

        final messagesAfter = await endpoints.trip.getTripChatMessages(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
        );
        expect(messagesAfter, isEmpty);

        await expectLater(
          () => endpoints.trip.sendTripChatMessage(
            sessionBuilder,
            trip.tripId,
            setup.arjun.id!,
            'Hello again?',
          ),
          throwsA(isA<VerificationException>()),
        );

        final callAfter = await endpoints.trip.logMaskedCallAttempt(
          sessionBuilder,
          trip.tripId,
          setup.arjun.id!,
        );
        expect(callAfter.allowed, isFalse);

        // Relay timeline for Riya should no longer list Arjun's completed hold as occupied
        final routesAfter = await endpoints.ride.getDriverRoutes(
          sessionBuilder,
          setup.riya.id!,
        );
        expect(
          routesAfter.first.segments[1].occupantLabels,
          isEmpty,
        );
      },
    );
  });
}
