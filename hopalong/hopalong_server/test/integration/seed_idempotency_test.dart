import 'package:hopalong_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given AppUser seedDemoData idempotency', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'calling seedDemoData twice in a row creates zero duplicates',
      () async {
        final first = await endpoints.appUser.seedDemoData(sessionBuilder);
        final second = await endpoints.appUser.seedDemoData(sessionBuilder);

        expect(first, hasLength(4));
        expect(second, hasLength(4));
        expect(
          first.map((u) => u.email).toList(),
          second.map((u) => u.email).toList(),
        );

        final session = sessionBuilder.build();
        final circleCount = await CommunityCircle.db.count(session);
        final membershipCount = await CircleMembership.db.count(session);
        final habitCount = await UserHabitProfile.db.count(session);
        final routeCount = await OfferedRoute.db.count(session);
        expect(circleCount, 2);
        expect(membershipCount, 6);
        expect(habitCount, 6);
        expect(routeCount, 3);
      },
    );

    test(
      'handles partial existing rows and pre-existing MRCET-RIDE referral code without throwing',
      () async {
        final session = sessionBuilder.build();

        // Simulate a DB with existing Phase 1 user (Arjun) + MRCET circle where
        // another user already claimed referralCode 'MRCET-RIDE' (exact line 515 crash!).
        final arjun = await AppUser.db.insertRow(
          session,
          AppUser(
            name: 'Arjun',
            phone: '+91 98480 11201',
            email: 'arjun.reddy@mrcet.edu.in',
            orgName: 'MRCET',
            rolePreference: 'rider',
            avatarInitials: 'AR',
            referralCode: 'HOPALONG-ARJ01',
            emergencyContactName: 'Suresh Reddy',
            emergencyContactPhone: '+91 98480 11200',
          ),
        );
        final mrcet = await CommunityCircle.db.insertRow(
          session,
          CommunityCircle(
            name: 'MRCET Campus',
            domainSuffix: '@mrcet.ac.in',
            circleType: 'campus',
            totalRides: 12,
            estimatedCo2SavedKg: 10.0,
            verifiedMemberCount: 1,
            createdAt: DateTime.now().toUtc(),
          ),
        );
        await CircleMembership.db.insertRow(
          session,
          CircleMembership(
            circleId: mrcet.id!,
            userId: arjun.id!,
            roleLabel: 'member',
            referralCode: 'MRCET-RIDE',
            createdAt: DateTime.now().toUtc(),
          ),
        );

        // Must NOT throw on line 515 and MUST seed all 4 primary demo users + Riya fallback code.
        final seeded = await endpoints.appUser.seedDemoData(sessionBuilder);
        expect(seeded, hasLength(4));

        final riya = seeded.firstWhere((u) => u.name == 'Riya');
        final riyaMembership = await CircleMembership.db.findFirstRow(
          session,
          where: (t) =>
              t.userId.equals(riya.id!) & t.circleId.equals(mrcet.id!),
        );
        expect(riyaMembership, isNotNull);
        expect(riyaMembership!.referralCode, isNot('MRCET-RIDE'));

        final circles = await endpoints.community.getCirclesOverview(
          sessionBuilder,
          arjun.id!,
        );
        expect(circles.activeCircle.name, 'MRCET Campus');
        expect(circles.allCircles, hasLength(2));
      },
    );
  });

  withServerpod(
    'Given concurrent seedDemoData calls on PostgreSQL',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      test(
        'two simultaneous seedDemoData calls succeed with zero errors or duplicates',
        () async {
          final results = await Future.wait([
            endpoints.appUser.seedDemoData(sessionBuilder),
            endpoints.appUser.seedDemoData(sessionBuilder),
          ]);

          expect(results[0], hasLength(4));
          expect(results[1], hasLength(4));

          final session = sessionBuilder.build();
          final circleCount = await CommunityCircle.db.count(session);
          final membershipCount = await CircleMembership.db.count(session);
          final habitCount = await UserHabitProfile.db.count(session);
          final routeCount = await OfferedRoute.db.count(session);
          expect(circleCount, 2);
          expect(membershipCount, 6);
          expect(habitCount, 6);
          expect(routeCount, 3);
        },
      );
    },
  );
}
