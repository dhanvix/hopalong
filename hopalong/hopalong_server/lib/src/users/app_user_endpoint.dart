import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Endpoint for managing Milkar user profiles and Phase 1 demo data.
class AppUserEndpoint extends Endpoint {
  /// Default demo users for the Hyderabad / MRCET corridor.
  static List<AppUser> _demoUsers() => [
    AppUser(
      name: 'Arjun',
      phone: '+91 98480 11201',
      email: 'arjun.reddy@mrcet.edu.in',
      orgName: 'MRCET Campus',
      rolePreference: 'rider',
      avatarInitials: 'AR',
      referralCode: 'MILKAR-ARJ01',
      emergencyContactName: 'Suresh Reddy',
      emergencyContactPhone: '+91 98480 11200',
    ),
    AppUser(
      name: 'Riya',
      phone: '+91 98480 11202',
      email: 'riya.sharma@mrcet.edu.in',
      orgName: 'MRCET Campus',
      rolePreference: 'driver_car',
      avatarInitials: 'RS',
      referralCode: 'MILKAR-RIY02',
      emergencyContactName: 'Anita Sharma',
      emergencyContactPhone: '+91 98480 11299',
    ),
    AppUser(
      name: 'Kabir',
      phone: '+91 98480 11203',
      email: 'kabir.nair@mrcet.edu.in',
      orgName: 'MRCET Campus',
      rolePreference: 'driver_bike',
      avatarInitials: 'KN',
      referralCode: 'MILKAR-KAB03',
      emergencyContactName: 'Vikram Nair',
      emergencyContactPhone: '+91 98480 11298',
    ),
    AppUser(
      name: 'Meera',
      phone: '+91 98480 11204',
      email: 'meera.rao@mrcet.edu.in',
      orgName: 'MRCET Campus',
      rolePreference: 'driver_car',
      avatarInitials: 'MR',
      womenOnlyPreference: true,
      referralCode: 'MILKAR-MEE04',
      emergencyContactName: 'Lakshmi Rao',
      emergencyContactPhone: '+91 98480 11297',
    ),
  ];

  /// Safely seeds the 4 Hyderabad/MRCET demo users without creating duplicates.
  ///
  /// Returns the complete list of demo users in deterministic order.
  Future<List<AppUser>> seedDemoData(Session session) async {
    final seeds = _demoUsers();
    final seedEmails = seeds.map((u) => u.email).toSet();

    await session.db.transaction((tx) async {
      final existing = await AppUser.db.find(
        session,
        where: (t) => t.email.inSet(seedEmails),
        transaction: tx,
      );
      final existingEmails = existing.map((u) => u.email).toSet();

      final missing = seeds
          .where((u) => !existingEmails.contains(u.email))
          .toList();

      if (missing.isNotEmpty) {
        await AppUser.db.insert(session, missing, transaction: tx);
      }
    });

    return AppUser.db.find(
      session,
      where: (t) => t.email.inSet(seedEmails),
      orderBy: (t) => t.id,
    );
  }

  /// Returns all users stored in the database, ordered by id.
  Future<List<AppUser>> getDemoUsers(Session session) async {
    return AppUser.db.find(
      session,
      orderBy: (t) => t.id,
    );
  }

  /// Fetches a single user by email address, or null if not found.
  Future<AppUser?> getUserByEmail(Session session, String email) async {
    return AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
  }
}
