import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given AppUser endpoint', (sessionBuilder, endpoints) {
    test(
      'when calling `seedDemoData` twice then it creates exactly 4 unique users with defaults',
      () async {
        final firstRun = await endpoints.appUser.seedDemoData(sessionBuilder);
        expect(firstRun, hasLength(4));

        final secondRun = await endpoints.appUser.seedDemoData(sessionBuilder);
        expect(secondRun, hasLength(4));

        final allUsers = await endpoints.appUser.getDemoUsers(sessionBuilder);
        expect(allUsers, hasLength(4));

        final byName = {for (final user in allUsers) user.name: user};
        expect(byName.keys, containsAll(['Arjun', 'Riya', 'Kabir', 'Meera']));

        for (final user in allUsers) {
          expect(user.orgName, 'MRCET Campus');
          expect(user.genuinityScore, 15);
          expect(user.reliabilityScore, 100);
          expect(user.streakCount, 0);
          expect(user.points, 0);
        }

        expect(byName['Arjun']!.rolePreference, 'rider');
        expect(byName['Arjun']!.womenOnlyPreference, isFalse);
        expect(byName['Riya']!.rolePreference, 'driver_car');
        expect(byName['Riya']!.womenOnlyPreference, isFalse);
        expect(byName['Kabir']!.rolePreference, 'driver_bike');
        expect(byName['Kabir']!.womenOnlyPreference, isFalse);
        expect(byName['Meera']!.rolePreference, 'driver_car');
        expect(byName['Meera']!.womenOnlyPreference, isTrue);

        final arjun = await endpoints.appUser.getUserByEmail(
          sessionBuilder,
          byName['Arjun']!.email,
        );
        expect(arjun, isNotNull);
        expect(arjun!.name, 'Arjun');
      },
    );
  });
}
