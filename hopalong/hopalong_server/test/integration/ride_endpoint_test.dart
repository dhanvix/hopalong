import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Ride Phase 3 endpoints', (sessionBuilder, endpoints) {
    test(
      'Relay Seat matching allows Bowenpally -> MRCET and excludes occupied Secunderabad -> Kompally',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final byName = {for (final u in users) u.name: u};
        final arjun = byName['Arjun']!;
        final riya = byName['Riya']!;

        // Calling seedDemoData a second time must not duplicate routes or holds.
        await endpoints.appUser.seedDemoData(sessionBuilder);

        final riyaRoutes = await endpoints.ride.getDriverRoutes(
          sessionBuilder,
          riya.id!,
        );
        expect(riyaRoutes, hasLength(1));
        expect(riyaRoutes.first.segments, hasLength(4));
        expect(riyaRoutes.first.segments[0].segment.availableSeats, 0);
        expect(
          riyaRoutes.first.segments[0].occupantLabels.first,
          contains('Neha'),
        );
        expect(riyaRoutes.first.segments[1].segment.availableSeats, 1);

        // Partial relay slice AFTER Neha drops off MUST match Riya!
        final relayResult = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Bowenpally',
          'MRCET',
          510,
          15,
          'any',
          false,
        );
        expect(relayResult.tier, 'direct_overlap');
        expect(
          relayResult.directMatches.any((m) => m.driver.name == 'Riya'),
          isTrue,
        );
        final riyaMatch = relayResult.directMatches.firstWhere(
          (m) => m.driver.name == 'Riya',
        );
        expect(riyaMatch.isRelaySeat, isTrue);
        expect(riyaMatch.relayNote, 'Freed at Bowenpally');
        expect(riyaMatch.documents, isNotEmpty);

        // Overlapping Neha's occupied first segment MUST NOT match Riya!
        final blockedResult = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Secunderabad',
          'Kompally',
          510,
          15,
          'any',
          false,
        );
        expect(
          blockedResult.directMatches.any((m) => m.driver.name == 'Riya'),
          isFalse,
        );
      },
    );

    test(
      'Smart Meet-Point suggests Suchitra Junction for Alwal -> MRCET',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');

        final result = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Alwal',
          'MRCET',
          510,
          15,
          'any',
          false,
        );

        expect(result.tier, 'smart_meet_point');
        expect(result.meetPointMatches, isNotEmpty);
        expect(result.meetPointMatches.first.boardingStop, 'Suchitra Junction');
        expect(result.meetPointMatches.first.meetPointWalkKm, isNotNull);
        expect(result.meetPointMatches.first.documents, isNotEmpty);
      },
    );

    test(
      'Rare corridor returns Tier 3 waitlist with seeded demand and joins idempotently',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');

        final result = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          arjun.id!,
          'Sainikpuri',
          'Financial District',
          510,
          15,
          'any',
          false,
        );

        expect(result.tier, 'corridor_waitlist');
        expect(result.hasWaitlistSuggestion, isTrue);
        expect(result.waitlistCount, 2);
        expect(result.alreadyWaitlisted, isFalse);

        final firstJoin = await endpoints.ride.joinWaitlist(
          sessionBuilder,
          arjun.id!,
          'Sainikpuri',
          'Financial District',
          510,
        );
        expect(firstJoin, 3);

        // Joining twice must remain idempotent.
        final secondJoin = await endpoints.ride.joinWaitlist(
          sessionBuilder,
          arjun.id!,
          'Sainikpuri',
          'Financial District',
          510,
        );
        expect(secondJoin, 3);
      },
    );

    test(
      'Morning Autopilot persists I\'m In and Skip Today responses',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final arjun = users.firstWhere((u) => u.name == 'Arjun');

        final initial = await endpoints.ride.getMorningAutopilot(
          sessionBuilder,
          arjun.id!,
        );
        expect(initial, isNotNull);
        expect(initial!.plan.fromStop, 'Kompally');
        expect(initial.plan.toStop, 'MRCET');
        expect(initial.plan.lastActionStatus, 'pending');

        final optedIn = await endpoints.ride.respondMorningAutopilot(
          sessionBuilder,
          initial.plan.id!,
          'in',
        );
        expect(optedIn.lastActionStatus, 'in');

        final skipped = await endpoints.ride.respondMorningAutopilot(
          sessionBuilder,
          initial.plan.id!,
          'skipped',
        );
        expect(skipped.lastActionStatus, 'skipped');

        final reloaded = await endpoints.ride.getMorningAutopilot(
          sessionBuilder,
          arjun.id!,
        );
        expect(reloaded!.plan.lastActionStatus, 'skipped');
      },
    );

    test(
      'Women-Only filter excludes Kabir and keeps Meera and Riya',
      () async {
        final users = await endpoints.appUser.seedDemoData(sessionBuilder);
        final neha = await endpoints.appUser.getUserByEmail(
          sessionBuilder,
          'neha.kulkarni@mrcet.edu.in',
        );
        expect(neha, isNotNull);
        expect(users, hasLength(4));

        // Search Kompally -> MRCET with womenOnly=true and generous flex window
        final result = await endpoints.ride.findSmartMatches(
          sessionBuilder,
          neha!.id!,
          'Kompally',
          'MRCET',
          520,
          25,
          'any',
          true,
        );

        expect(result.tier, 'direct_overlap');
        final driverNames = result.directMatches
            .map((m) => m.driver.name)
            .toSet();
        expect(driverNames, containsAll(['Meera', 'Riya']));
        expect(driverNames, isNot(contains('Kabir')));
      },
    );
  });
}
