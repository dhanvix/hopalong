import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../rides/ride_catalog.dart';
import '../settlements/cost_split_helper.dart';
import 'trust_profile_helper.dart';

/// Endpoint for managing HopAlong user profiles, OTP verification,
/// two-way document verification, safety preferences, and demo seeding.
class AppUserEndpoint extends Endpoint {
  /// Primary 4 Demo Role switcher users for the Hyderabad / MRCET corridor.
  static List<AppUser> _demoUsers() => [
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
    AppUser(
      name: 'Riya',
      phone: '+91 98480 11202',
      email: 'riya.sharma@mrcet.edu.in',
      orgName: 'MRCET',
      rolePreference: 'driver_car',
      avatarInitials: 'RS',
      referralCode: 'HOPALONG-RIY02',
      emergencyContactName: 'Anita Sharma',
      emergencyContactPhone: '+91 98480 11299',
    ),
    AppUser(
      name: 'Kabir',
      phone: '+91 98480 11203',
      email: 'kabir.nair@mrcet.edu.in',
      orgName: 'MRCET',
      rolePreference: 'driver_bike',
      avatarInitials: 'KN',
      referralCode: 'HOPALONG-KAB03',
      emergencyContactName: 'Vikram Nair',
      emergencyContactPhone: '+91 98480 11298',
    ),
    AppUser(
      name: 'Meera',
      phone: '+91 98480 11204',
      email: 'meera.rao@mrcet.edu.in',
      orgName: 'MRCET',
      rolePreference: 'driver_car',
      avatarInitials: 'MR',
      womenOnlyPreference: true,
      referralCode: 'HOPALONG-MEE04',
      emergencyContactName: 'Lakshmi Rao',
      emergencyContactPhone: '+91 98480 11297',
    ),
  ];

  /// 2 quiet background demo rider accounts (NOT shown in top-right switcher).
  static List<AppUser> _backgroundRiders() => [
    AppUser(
      name: 'Neha',
      phone: '+91 98480 11205',
      email: 'neha.kulkarni@mrcet.edu.in',
      orgName: 'MRCET',
      rolePreference: 'rider',
      avatarInitials: 'NK',
      referralCode: 'HOPALONG-NEH05',
      emergencyContactName: 'Ramesh Kulkarni',
      emergencyContactPhone: '+91 98480 11296',
    ),
    AppUser(
      name: 'Rohan',
      phone: '+91 98480 11206',
      email: 'rohan.verma@mrcet.edu.in',
      orgName: 'MRCET',
      rolePreference: 'rider',
      avatarInitials: 'RV',
      referralCode: 'HOPALONG-ROH06',
      emergencyContactName: 'Meena Verma',
      emergencyContactPhone: '+91 98480 11295',
    ),
  ];

  /// Builds the realistic default [VerificationRecord] for a seeded demo user.
  static VerificationRecord _seedVerificationFor(AppUser user) {
    final userId = user.id!;
    final now = DateTime.now().toUtc();
    return switch (user.email) {
      'arjun.reddy@mrcet.edu.in' => VerificationRecord(
        userId: userId,
        verificationMethod: 'manual',
        phoneVerified: true,
        emailVerified: true,
        selfieVerified: true,
        aadhaarStatus: 'verified_offline_ekyc',
        maskedAadhaarLast4: '4821',
        dlStatus: 'none',
        rcStatus: 'none',
        orgDomain: 'mrcet.edu.in',
        updatedAt: now,
      ),
      'riya.sharma@mrcet.edu.in' => VerificationRecord(
        userId: userId,
        verificationMethod: 'digilocker_demo',
        phoneVerified: true,
        emailVerified: true,
        selfieVerified: true,
        aadhaarStatus: 'verified_digilocker',
        maskedAadhaarLast4: '7394',
        dlStatus: 'verified_digilocker',
        dlNumberMasked: 'TS09••••8812',
        rcStatus: 'verified_digilocker',
        rcNumberMasked: 'TS09••••4421',
        orgDomain: 'mrcet.edu.in',
        updatedAt: now,
      ),
      'kabir.nair@mrcet.edu.in' => VerificationRecord(
        userId: userId,
        verificationMethod: 'manual',
        phoneVerified: true,
        emailVerified: true,
        selfieVerified: true,
        aadhaarStatus: 'pending_manual',
        maskedAadhaarLast4: '1507',
        dlStatus: 'pending_review',
        dlNumberMasked: 'TS09••••3109',
        rcStatus: 'pending_review',
        rcNumberMasked: 'TS07••••2094',
        orgDomain: 'mrcet.edu.in',
        updatedAt: now,
      ),
      'meera.rao@mrcet.edu.in' => VerificationRecord(
        userId: userId,
        verificationMethod: 'digilocker_demo',
        phoneVerified: true,
        emailVerified: true,
        selfieVerified: true,
        aadhaarStatus: 'verified_digilocker',
        maskedAadhaarLast4: '6248',
        dlStatus: 'verified_digilocker',
        dlNumberMasked: 'TS09••••5537',
        rcStatus: 'verified_digilocker',
        rcNumberMasked: 'TS09••••9180',
        orgDomain: 'mrcet.edu.in',
        updatedAt: now,
      ),
      'neha.kulkarni@mrcet.edu.in' => VerificationRecord(
        userId: userId,
        verificationMethod: 'none',
        phoneVerified: false,
        emailVerified: true,
        selfieVerified: false,
        aadhaarStatus: 'none',
        dlStatus: 'none',
        rcStatus: 'none',
        orgDomain: 'mrcet.edu.in',
        updatedAt: now,
      ),
      'rohan.verma@mrcet.edu.in' => VerificationRecord(
        userId: userId,
        verificationMethod: 'none',
        phoneVerified: true,
        emailVerified: false,
        selfieVerified: false,
        aadhaarStatus: 'none',
        dlStatus: 'none',
        rcStatus: 'none',
        updatedAt: now,
      ),
      _ => VerificationRecord(
        userId: userId,
        verificationMethod: 'none',
        phoneVerified: false,
        emailVerified: false,
        selfieVerified: false,
        aadhaarStatus: 'none',
        dlStatus: 'none',
        rcStatus: 'none',
        updatedAt: now,
      ),
    };
  }

  Future<AppUser> _requireUser(
    Session session,
    int userId, {
    Transaction? transaction,
  }) async {
    final user = await AppUser.db.findById(
      session,
      userId,
      transaction: transaction,
    );
    if (user == null) {
      throw VerificationException(
        message: 'User not found.',
        code: 'user_not_found',
      );
    }
    return user;
  }

  Future<VerificationRecord> _ensureVerificationRecord(
    Session session,
    int userId, {
    Transaction? transaction,
  }) async {
    final existing = await VerificationRecord.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
      transaction: transaction,
    );
    if (existing != null) {
      return existing;
    }

    return VerificationRecord.db.insertRow(
      session,
      VerificationRecord(
        userId: userId,
        verificationMethod: 'none',
        phoneVerified: false,
        emailVerified: false,
        selfieVerified: false,
        aadhaarStatus: 'none',
        dlStatus: 'none',
        rcStatus: 'none',
        updatedAt: DateTime.now().toUtc(),
      ),
      transaction: transaction,
    );
  }

  Future<void> _seedPhase3RoutesAndPlans(
    Session session,
    Map<String, AppUser> byEmail,
    Transaction tx,
  ) async {
    final arjun = byEmail['arjun.reddy@mrcet.edu.in'];
    final riya = byEmail['riya.sharma@mrcet.edu.in'];
    final kabir = byEmail['kabir.nair@mrcet.edu.in'];
    final meera = byEmail['meera.rao@mrcet.edu.in'];
    final neha = byEmail['neha.kulkarni@mrcet.edu.in'];
    final rohan = byEmail['rohan.verma@mrcet.edu.in'];

    if (riya?.id != null) {
      final riyaTitle = 'Secunderabad → MRCET';
      var riyaRoute = await OfferedRoute.db.findFirstRow(
        session,
        where: (t) =>
            t.driverUserId.equals(riya!.id!) & t.title.equals(riyaTitle),
        transaction: tx,
      );
      if (riyaRoute == null) {
        riyaRoute = await OfferedRoute.db.insertRow(
          session,
          OfferedRoute(
            driverUserId: riya!.id!,
            title: riyaTitle,
            vehicleType: 'car',
            departureTimeLabel: '08:30',
            departureMinutes: 510,
            repeatDays: 'Mon,Tue,Wed,Thu,Fri',
            totalSeats: 1,
            estimatedBaseFarePerKm: RideCatalog.carFarePerKm,
            womenOnlyOnly: false,
            isActive: true,
          ),
          transaction: tx,
        );
        final segments = RideCatalog.buildSegments(
          routeId: riyaRoute.id!,
          stopNames: const [
            'Secunderabad',
            'Bowenpally',
            'Suchitra Junction',
            'Kompally',
            'MRCET',
          ],
          totalSeats: 1,
          vehicleType: 'car',
        );
        // Mark segment 0 (Secunderabad -> Bowenpally) occupied by Neha so
        // Bowenpally -> MRCET stays OPEN as a Relay Seat handoff!
        if (neha?.id != null && segments.isNotEmpty) {
          segments[0] = segments[0].copyWith(availableSeats: 0);
        }
        await RouteSegment.db.insert(session, segments, transaction: tx);

        if (neha?.id != null) {
          await RelaySeatHold.db.insertRow(
            session,
            RelaySeatHold(
              routeId: riyaRoute.id!,
              riderUserId: neha!.id!,
              fromStop: 'Secunderabad',
              toStop: 'Bowenpally',
              startSegmentIndex: 0,
              endSegmentIndex: 0,
              status: 'confirmed_seed',
              labelNote: 'Neha: Secunderabad → Bowenpally',
            ),
            transaction: tx,
          );
        }
      }
    }

    if (kabir?.id != null) {
      final kabirTitle = 'Suchitra → MRCET';
      final existing = await OfferedRoute.db.findFirstRow(
        session,
        where: (t) =>
            t.driverUserId.equals(kabir!.id!) & t.title.equals(kabirTitle),
        transaction: tx,
      );
      if (existing == null) {
        final route = await OfferedRoute.db.insertRow(
          session,
          OfferedRoute(
            driverUserId: kabir!.id!,
            title: kabirTitle,
            vehicleType: 'bike',
            departureTimeLabel: '08:35',
            departureMinutes: 515,
            repeatDays: 'Mon,Tue,Wed,Thu,Fri',
            totalSeats: 1,
            estimatedBaseFarePerKm: RideCatalog.bikeFarePerKm,
            womenOnlyOnly: false,
            isActive: true,
          ),
          transaction: tx,
        );
        final segments = RideCatalog.buildSegments(
          routeId: route.id!,
          stopNames: const [
            'Suchitra Junction',
            'Kompally',
            'MRCET',
          ],
          totalSeats: 1,
          vehicleType: 'bike',
        );
        await RouteSegment.db.insert(session, segments, transaction: tx);
      }
    }

    if (meera?.id != null) {
      final meeraTitle = 'Kompally → MRCET (Women-Only)';
      final existing = await OfferedRoute.db.findFirstRow(
        session,
        where: (t) =>
            t.driverUserId.equals(meera!.id!) & t.title.equals(meeraTitle),
        transaction: tx,
      );
      if (existing == null) {
        final route = await OfferedRoute.db.insertRow(
          session,
          OfferedRoute(
            driverUserId: meera!.id!,
            title: meeraTitle,
            vehicleType: 'car',
            departureTimeLabel: '08:25',
            departureMinutes: 505,
            repeatDays: 'Mon,Tue,Wed,Thu,Fri',
            totalSeats: 2,
            estimatedBaseFarePerKm: RideCatalog.carFarePerKm,
            womenOnlyOnly: true,
            isActive: true,
          ),
          transaction: tx,
        );
        final segments = RideCatalog.buildSegments(
          routeId: route.id!,
          stopNames: const [
            'Kompally',
            'Gundlapochampally',
            'MRCET',
          ],
          totalSeats: 2,
          vehicleType: 'car',
        );
        await RouteSegment.db.insert(session, segments, transaction: tx);
      }
    }

    // Seed Arjun's Morning Autopilot plan (Kompally -> MRCET, 08:30 ±15 min)
    if (arjun?.id != null) {
      final existingPlan = await RecurringRidePlan.db.findFirstRow(
        session,
        where: (t) =>
            t.riderUserId.equals(arjun!.id!) &
            t.fromStop.equals('Kompally') &
            t.toStop.equals('MRCET'),
        transaction: tx,
      );
      if (existingPlan == null) {
        await RecurringRidePlan.db.insertRow(
          session,
          RecurringRidePlan(
            riderUserId: arjun!.id!,
            fromStop: 'Kompally',
            toStop: 'MRCET',
            preferredMinutes: 510,
            flexMinutes: 15,
            repeatDays: 'Mon,Tue,Wed,Thu,Fri',
            vehiclePref: 'any',
            womenOnlyOnly: false,
            lastActionStatus: 'pending',
            isActive: true,
          ),
          transaction: tx,
        );
      }
    }

    // Seed 2 waitlist entries on the rare corridor Sainikpuri -> Financial District
    final rareCorridor = RideCatalog.corridorTag(
      'Sainikpuri',
      'Financial District',
    );
    for (final waiter in [neha, rohan]) {
      if (waiter?.id == null) continue;
      final existing = await WaitlistEntry.db.findFirstRow(
        session,
        where: (t) =>
            t.userId.equals(waiter!.id!) & t.corridorTag.equals(rareCorridor),
        transaction: tx,
      );
      if (existing == null) {
        await WaitlistEntry.db.insertRow(
          session,
          WaitlistEntry(
            userId: waiter!.id!,
            fromStop: 'Sainikpuri',
            toStop: 'Financial District',
            corridorTag: rareCorridor,
            preferredMinutes: 510,
            createdAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }
    }
  }

  static Future<void>? _activeSeedFlight;

  Future<void> _acquireAdvisoryLock(
    Session session,
    int lockKey,
    Transaction tx,
  ) async {
    await session.db.unsafeSimpleQuery(
      'SELECT pg_advisory_xact_lock($lockKey)',
      transaction: tx,
    );
  }

  Future<bool> _isSeedComplete(
    Session session,
    Set<String> allEmails,
  ) async {
    final users = await AppUser.db.find(
      session,
      where: (t) => t.email.inSet(allEmails),
    );
    if (users.length < allEmails.length) return false;

    final userIds = users.map((u) => u.id!).toSet();
    final verifications = await VerificationRecord.db.count(
      session,
      where: (t) => t.userId.inSet(userIds),
    );
    if (verifications < allEmails.length) return false;

    final circles = await CommunityCircle.db.count(
      session,
      where: (t) =>
          t.domainSuffix.inSet(const {'@mrcet.ac.in', '@techpark.in'}),
    );
    if (circles < 2) return false;

    final memberships = await CircleMembership.db.count(
      session,
      where: (t) => t.userId.inSet(userIds),
    );
    if (memberships < allEmails.length) return false;

    final habits = await UserHabitProfile.db.count(
      session,
      where: (t) => t.userId.inSet(userIds),
    );
    if (habits < allEmails.length) return false;

    final routeCount = await OfferedRoute.db.count(
      session,
      where: (t) => t.driverUserId.inSet(userIds),
    );
    return routeCount >= 3;
  }

  Future<void> _seedPhase6CirclesAndHabits(
    Session session,
    Map<String, AppUser> byEmail,
    Transaction tx,
  ) async {
    final now = DateTime.now().toUtc();

    var mrcet = await CommunityCircle.db.findFirstRow(
      session,
      where: (t) => t.domainSuffix.equals('@mrcet.ac.in'),
      transaction: tx,
    );
    mrcet ??= await CommunityCircle.db.insertRow(
      session,
      CommunityCircle(
        name: 'MRCET Campus',
        domainSuffix: '@mrcet.ac.in',
        circleType: 'campus',
        totalRides: 56,
        estimatedCo2SavedKg: 48.6,
        verifiedMemberCount: 6,
        createdAt: now,
      ),
      transaction: tx,
    );

    final hitec = await CommunityCircle.db.findFirstRow(
      session,
      where: (t) => t.domainSuffix.equals('@techpark.in'),
      transaction: tx,
    );
    if (hitec == null) {
      await CommunityCircle.db.insertRow(
        session,
        CommunityCircle(
          name: 'HITEC Tech Park',
          domainSuffix: '@techpark.in',
          circleType: 'office',
          totalRides: 24,
          estimatedCo2SavedKg: 28.8,
          verifiedMemberCount: 14,
          createdAt: now,
        ),
        transaction: tx,
      );
    }

    final membershipSpecs = <String, ({String role, String code})>{
      'riya.sharma@mrcet.edu.in': (role: 'ambassador', code: 'MRCET-RIDE'),
      'arjun.reddy@mrcet.edu.in': (role: 'member', code: 'HOP-ARJUN'),
      'meera.rao@mrcet.edu.in': (role: 'member', code: 'HOP-MEERA'),
      'kabir.nair@mrcet.edu.in': (role: 'member', code: 'HOP-KABIR'),
      'neha.kulkarni@mrcet.edu.in': (role: 'member', code: 'HOP-NEHA'),
      'rohan.verma@mrcet.edu.in': (role: 'member', code: 'HOP-ROHAN'),
    };

    for (final entry in membershipSpecs.entries) {
      final user = byEmail[entry.key];
      final userId = user?.id;
      final circleId = mrcet.id;
      if (userId == null || circleId == null) continue;

      final existingByUserCircle = await CircleMembership.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId) & t.circleId.equals(circleId),
        transaction: tx,
      );
      if (existingByUserCircle != null) continue;

      // Also check the unique referralCode index before inserting so drifted
      // or pre-existing codes can never abort the transaction on PostgreSQL.
      var codeToUse = entry.value.code;
      final existingByCode = await CircleMembership.db.findFirstRow(
        session,
        where: (t) => t.referralCode.equals(codeToUse),
        transaction: tx,
      );
      if (existingByCode != null) {
        final fallbackCode = '${entry.value.code}-$userId';
        final fallbackTaken = await CircleMembership.db.findFirstRow(
          session,
          where: (t) => t.referralCode.equals(fallbackCode),
          transaction: tx,
        );
        if (fallbackTaken != null) {
          session.log(
            'Skipping CircleMembership seed for userId=$userId: referral codes '
            '$codeToUse and $fallbackCode already exist.',
            level: LogLevel.warning,
          );
          continue;
        }
        session.log(
          'Referral code $codeToUse already exists (membership id=${existingByCode.id}); '
          'using fallback $fallbackCode for userId=$userId.',
          level: LogLevel.warning,
        );
        codeToUse = fallbackCode;
      }

      await CircleMembership.db.insertRow(
        session,
        CircleMembership(
          circleId: circleId,
          userId: userId,
          roleLabel: entry.value.role,
          referralCode: codeToUse,
          createdAt: now,
        ),
        transaction: tx,
      );
    }

    // Starter habit profiles (yesterday IST dateKey so next completed ride increments streak!).
    final yesterdayKey = CostSplitHelper.istDateKey(
      now.subtract(const Duration(days: 1)),
    );
    final habitSpecs = <String, ({int streak, int rides, int points})>{
      'riya.sharma@mrcet.edu.in': (streak: 5, rides: 18, points: 520),
      'arjun.reddy@mrcet.edu.in': (streak: 4, rides: 11, points: 315),
      'meera.rao@mrcet.edu.in': (streak: 3, rides: 9, points: 260),
      'kabir.nair@mrcet.edu.in': (streak: 2, rides: 6, points: 170),
      'neha.kulkarni@mrcet.edu.in': (streak: 2, rides: 5, points: 145),
      'rohan.verma@mrcet.edu.in': (streak: 1, rides: 3, points: 85),
    };

    for (final entry in habitSpecs.entries) {
      final user = byEmail[entry.key];
      final userId = user?.id;
      if (userId == null) continue;
      final existing = await UserHabitProfile.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: tx,
      );
      if (existing == null) {
        final badges = CostSplitHelper.computeBadgesCsv(
          existingCsv: '',
          totalRides: entry.value.rides,
          currentStreak: entry.value.streak,
        );
        await UserHabitProfile.db.insertRow(
          session,
          UserHabitProfile(
            userId: userId,
            currentWeekdayStreak: entry.value.streak,
            longestWeekdayStreak: entry.value.streak,
            totalCompletedRides: entry.value.rides,
            totalPoints: entry.value.points,
            estimatedCo2SavedKg: CostSplitHelper.round2(
              entry.value.rides * 0.85,
            ),
            badgesCsv: badges,
            lastRideDateKey: yesterdayKey,
            repeatReminderEnabled: true,
            repeatRouteLabel: 'Kompally → MRCET',
            repeatTimeLabel: '08:30',
            updatedAt: now,
          ),
          transaction: tx,
        );
      }
    }
  }

  /// Safely seeds the 4 Hyderabad/MRCET demo users, 2 quiet background riders
  /// (Neha & Rohan), VerificationRecords, 3 daily routes with Neha's relay hold,
  /// Arjun's Morning Autopilot plan, 2 rare-corridor waitlist entries, and
  /// Phase 6 circles/memberships/habits.
  ///
  /// Idempotent and concurrency-safe:
  /// - Fast-path read check avoids unnecessary writes on repeat loads.
  /// - Uses an isolate-level flight guard + PostgreSQL `pg_advisory_xact_lock`.
  /// - Checks every unique index (including `referralCode`) before inserting.
  /// - Isolates secondary Phase 3 & Phase 6 seed transactions so an isolated
  ///   conflict never rolls back or fails loading the 4 demo users.
  Future<List<AppUser>> seedDemoData(Session session) async {
    final primarySeeds = _demoUsers();
    final backgroundSeeds = _backgroundRiders();
    final allSeeds = [...primarySeeds, ...backgroundSeeds];
    final allEmails = allSeeds.map((u) => u.email).toSet();
    final primaryEmails = primarySeeds.map((u) => u.email).toSet();

    // Fast path: if all demo data already exists, avoid write transactions.
    if (await _isSeedComplete(session, allEmails)) {
      return AppUser.db.find(
        session,
        where: (t) => t.email.inSet(primaryEmails),
        orderBy: (t) => t.id,
      );
    }

    // Serialize concurrent cold-start calls inside this isolate.
    while (_activeSeedFlight != null) {
      await _activeSeedFlight;
      if (await _isSeedComplete(session, allEmails)) {
        return AppUser.db.find(
          session,
          where: (t) => t.email.inSet(primaryEmails),
          orderBy: (t) => t.id,
        );
      }
    }

    final previousDone = _runSerializedSeed(
      session,
      allSeeds,
      allEmails,
    );
    _activeSeedFlight = previousDone;
    try {
      await previousDone;
    } finally {
      if (identical(_activeSeedFlight, previousDone)) {
        _activeSeedFlight = null;
      }
    }

    return AppUser.db.find(
      session,
      where: (t) => t.email.inSet(primaryEmails),
      orderBy: (t) => t.id,
    );
  }

  Future<void> _runSerializedSeed(
    Session session,
    List<AppUser> allSeeds,
    Set<String> allEmails,
  ) async {
    late Map<String, AppUser> byEmail;

    // 1. Core transaction: demo users + verification records.
    await session.db.transaction((tx) async {
      await _acquireAdvisoryLock(session, 704202606, tx);

      final existing = await AppUser.db.find(
        session,
        where: (t) => t.email.inSet(allEmails),
        transaction: tx,
      );
      final existingEmails = existing.map((u) => u.email).toSet();

      final missing = allSeeds
          .where((u) => !existingEmails.contains(u.email))
          .toList();

      if (missing.isNotEmpty) {
        await AppUser.db.insert(session, missing, transaction: tx);
      }

      // Re-read all seeded users so ids are populated for dependent rows.
      final allSeeded = await AppUser.db.find(
        session,
        where: (t) => t.email.inSet(allEmails),
        transaction: tx,
      );
      final seededIds = allSeeded.map((u) => u.id!).toSet();
      final existingRecords = await VerificationRecord.db.find(
        session,
        where: (t) => t.userId.inSet(seededIds),
        transaction: tx,
      );
      final userIdsWithRecords = existingRecords.map((r) => r.userId).toSet();

      final missingRecords = allSeeded
          .where((u) => !userIdsWithRecords.contains(u.id))
          .map(_seedVerificationFor)
          .toList();

      if (missingRecords.isNotEmpty) {
        await VerificationRecord.db.insert(
          session,
          missingRecords,
          transaction: tx,
        );
      }

      byEmail = {for (final user in allSeeded) user.email: user};
    });

    // 2. Isolated Phase 3 seed transaction (never rolls back core demo users).
    try {
      await session.db.transaction((tx) async {
        await _acquireAdvisoryLock(session, 704202607, tx);
        await _seedPhase3RoutesAndPlans(session, byEmail, tx);
      });
    } catch (e, st) {
      session.log(
        'Non-fatal warning during Phase 3 demo seed: $e',
        level: LogLevel.warning,
        exception: e,
        stackTrace: st,
      );
    }

    // 3. Isolated Phase 6 seed transaction (never rolls back core demo users).
    try {
      await session.db.transaction((tx) async {
        await _acquireAdvisoryLock(session, 704202608, tx);
        await _seedPhase6CirclesAndHabits(session, byEmail, tx);
      });
    } catch (e, st) {
      session.log(
        'Non-fatal warning during Phase 6 demo seed: $e',
        level: LogLevel.warning,
        exception: e,
        stackTrace: st,
      );
    }
  }

  /// Returns the 4 primary Demo Role switcher users ordered by id.
  Future<List<AppUser>> getDemoUsers(Session session) async {
    final primaryEmails = _demoUsers().map((u) => u.email).toSet();
    return AppUser.db.find(
      session,
      where: (t) => t.email.inSet(primaryEmails),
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

  /// Returns the user, their verification record, and the ordered list of
  /// verified or submitted document badges.
  Future<UserTrustProfile> getUserTrustProfile(
    Session session,
    int userId,
  ) async {
    final user = await _requireUser(session, userId);
    final record = await _ensureVerificationRecord(session, userId);
    return TrustProfileHelper.buildTrustProfile(user, record);
  }

  /// Creates a 6-digit demo OTP expiring in 5 minutes and returns it in
  /// `demoOtpCode` for demo-mode simulation.
  Future<OtpRequestResponse> requestOtp(
    Session session,
    String identifier,
    String channel,
  ) async {
    final normalizedChannel = channel.trim().toLowerCase();
    if (normalizedChannel != 'phone' && normalizedChannel != 'email') {
      throw VerificationException(
        message: 'Channel must be phone or email.',
        code: 'invalid_channel',
      );
    }

    final normalizedIdentifier = TrustProfileHelper.normalizeIdentifier(
      identifier,
      normalizedChannel,
    );
    if (normalizedIdentifier.isEmpty) {
      throw VerificationException(
        message: normalizedChannel == 'phone'
            ? 'Enter a valid phone number.'
            : 'Enter a valid email address.',
        code: 'invalid_identifier',
      );
    }
    if (normalizedChannel == 'email' &&
        TrustProfileHelper.extractEmailDomain(normalizedIdentifier) == null) {
      throw VerificationException(
        message: 'Enter a valid email address.',
        code: 'invalid_email',
      );
    }

    final code = TrustProfileHelper.generateOtpCode();
    final expiresAt = DateTime.now().toUtc().add(const Duration(minutes: 5));

    await OtpSession.db.insertRow(
      session,
      OtpSession(
        identifier: normalizedIdentifier,
        otpCode: code,
        expiresAt: expiresAt,
        isUsed: false,
      ),
    );

    return OtpRequestResponse(
      identifier: normalizedIdentifier,
      channel: normalizedChannel,
      demoOtpCode: code,
      expiresAt: expiresAt,
      isDemoMode: true,
    );
  }

  /// Verifies a 6-digit OTP code, marks phone or email verified, updates
  /// `orgDomain` / `orgName` for email verification, and returns the updated
  /// trust profile.
  Future<UserTrustProfile> verifyOtp(
    Session session,
    int userId,
    String identifier,
    String channel,
    String otpCode,
  ) async {
    final normalizedChannel = channel.trim().toLowerCase();
    if (normalizedChannel != 'phone' && normalizedChannel != 'email') {
      throw VerificationException(
        message: 'Channel must be phone or email.',
        code: 'invalid_channel',
      );
    }

    final normalizedIdentifier = TrustProfileHelper.normalizeIdentifier(
      identifier,
      normalizedChannel,
    );
    final trimmedCode = otpCode.trim();

    return session.db.transaction((tx) async {
      final otpSession = await OtpSession.db.findFirstRow(
        session,
        where: (t) =>
            t.identifier.equals(normalizedIdentifier) &
            t.otpCode.equals(trimmedCode) &
            t.isUsed.equals(false),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );

      if (otpSession == null) {
        throw VerificationException(
          message: 'Invalid OTP code. Request a new code and try again.',
          code: 'invalid_otp',
        );
      }

      final now = DateTime.now().toUtc();
      if (otpSession.expiresAt.isBefore(now)) {
        throw VerificationException(
          message: 'OTP expired. Please request a new code.',
          code: 'otp_expired',
        );
      }

      await OtpSession.db.updateRow(
        session,
        otpSession.copyWith(isUsed: true),
        transaction: tx,
      );

      var user = await _requireUser(session, userId, transaction: tx);
      var record = await _ensureVerificationRecord(
        session,
        userId,
        transaction: tx,
      );

      if (normalizedChannel == 'phone') {
        user = await AppUser.db.updateRow(
          session,
          user.copyWith(phone: normalizedIdentifier),
          transaction: tx,
        );
        record = await VerificationRecord.db.updateRow(
          session,
          record.copyWith(
            phoneVerified: true,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } else {
        final domain = TrustProfileHelper.extractEmailDomain(
          normalizedIdentifier,
        );
        final formattedOrg = TrustProfileHelper.formatOrgNameFromDomain(domain);
        final emailOwner = await AppUser.db.findFirstRow(
          session,
          where: (t) =>
              t.email.equals(normalizedIdentifier) & t.id.notEquals(userId),
          transaction: tx,
        );
        final nextEmail = emailOwner == null
            ? normalizedIdentifier
            : user.email;
        final nextOrg = formattedOrg == 'Personal'
            ? user.orgName
            : formattedOrg;

        user = await AppUser.db.updateRow(
          session,
          user.copyWith(
            email: nextEmail,
            orgName: nextOrg,
          ),
          transaction: tx,
        );
        record = await VerificationRecord.db.updateRow(
          session,
          record.copyWith(
            emailVerified: true,
            orgDomain: domain ?? record.orgDomain,
            updatedAt: now,
          ),
          transaction: tx,
        );
      }

      return TrustProfileHelper.buildTrustProfile(user, record);
    });
  }

  /// Simulated DigiLocker consent setting `verified_digilocker` statuses with
  /// synthetic masked last4 and vehicle plate references.
  Future<UserTrustProfile> submitDigiLockerDemo(
    Session session,
    int userId,
    bool includeVehicleDocs,
  ) async {
    return session.db.transaction((tx) async {
      final user = await _requireUser(session, userId, transaction: tx);
      final current = await _ensureVerificationRecord(
        session,
        userId,
        transaction: tx,
      );

      final now = DateTime.now().toUtc();
      final last4 = TrustProfileHelper.syntheticLast4(userId, 1);
      final dlSuffix = TrustProfileHelper.syntheticLast4(userId, 2);
      final rcSuffix = TrustProfileHelper.syntheticLast4(userId, 3);

      final updated = await VerificationRecord.db.updateRow(
        session,
        current.copyWith(
          verificationMethod: 'digilocker_demo',
          aadhaarStatus: 'verified_digilocker',
          maskedAadhaarLast4: last4,
          selfieVerified: true,
          dlStatus: includeVehicleDocs
              ? 'verified_digilocker'
              : current.dlStatus,
          dlNumberMasked: includeVehicleDocs
              ? 'TS09••••$dlSuffix'
              : current.dlNumberMasked,
          rcStatus: includeVehicleDocs
              ? 'verified_digilocker'
              : current.rcStatus,
          rcNumberMasked: includeVehicleDocs
              ? 'TS09••••$rcSuffix'
              : current.rcNumberMasked,
          updatedAt: now,
        ),
        transaction: tx,
      );

      return TrustProfileHelper.buildTrustProfile(user, updated);
    });
  }

  /// Submits manual verification (no DigiLocker). Stores strictly masked last4
  /// references and review status flags; never stores raw ID numbers or images.
  Future<UserTrustProfile> submitManualVerification(
    Session session,
    int userId,
    String aadhaarMode,
    String? aadhaarLast4,
    String? dlMasked,
    String? rcMasked,
    bool selfieConfirmed,
  ) async {
    final normalizedMode = aadhaarMode.trim().toLowerCase();
    if (normalizedMode != 'offline_ekyc' && normalizedMode != 'masked_photo') {
      throw VerificationException(
        message: 'Choose Offline e-KYC or Masked Photo.',
        code: 'invalid_aadhaar_mode',
      );
    }

    final safeLast4 = TrustProfileHelper.sanitizeAadhaarLast4(aadhaarLast4);
    final safeDl = TrustProfileHelper.sanitizeVehicleDocMask(dlMasked);
    final safeRc = TrustProfileHelper.sanitizeVehicleDocMask(rcMasked);

    return session.db.transaction((tx) async {
      final user = await _requireUser(session, userId, transaction: tx);
      final current = await _ensureVerificationRecord(
        session,
        userId,
        transaction: tx,
      );

      final nextAadhaarStatus = normalizedMode == 'offline_ekyc'
          ? 'verified_offline_ekyc'
          : 'pending_manual';

      final updated = await VerificationRecord.db.updateRow(
        session,
        current.copyWith(
          verificationMethod: 'manual',
          aadhaarStatus: nextAadhaarStatus,
          maskedAadhaarLast4: safeLast4 ?? current.maskedAadhaarLast4,
          dlStatus: safeDl != null ? 'pending_review' : current.dlStatus,
          dlNumberMasked: safeDl ?? current.dlNumberMasked,
          rcStatus: safeRc != null ? 'pending_review' : current.rcStatus,
          rcNumberMasked: safeRc ?? current.rcNumberMasked,
          selfieVerified: selfieConfirmed ? true : current.selfieVerified,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );

      return TrustProfileHelper.buildTrustProfile(user, updated);
    });
  }

  /// Updates Women-Only preference and SOS emergency contact details.
  Future<UserTrustProfile> updateSafetySettings(
    Session session,
    int userId,
    bool womenOnlyPreference,
    String emergencyContactName,
    String emergencyContactPhone,
  ) async {
    return session.db.transaction((tx) async {
      final user = await _requireUser(session, userId, transaction: tx);
      final updatedUser = await AppUser.db.updateRow(
        session,
        user.copyWith(
          womenOnlyPreference: womenOnlyPreference,
          emergencyContactName: emergencyContactName.trim(),
          emergencyContactPhone: emergencyContactPhone.trim(),
        ),
        transaction: tx,
      );
      final record = await _ensureVerificationRecord(
        session,
        userId,
        transaction: tx,
      );
      return TrustProfileHelper.buildTrustProfile(updatedUser, record);
    });
  }

  /// Finds or creates a user by phone or email for the Sign-In Screen preview.
  Future<UserTrustProfile> signInOrCreateByIdentifier(
    Session session,
    String identifier,
    String name,
    String rolePreference,
  ) async {
    final trimmed = identifier.trim();
    if (trimmed.isEmpty) {
      throw VerificationException(
        message: 'Enter a phone number or email address.',
        code: 'invalid_identifier',
      );
    }

    final isEmail = trimmed.contains('@');
    final normalizedEmail = isEmail
        ? trimmed.toLowerCase()
        : '${trimmed.replaceAll(RegExp(r'[^0-9]'), '')}@phone.hopalong.local';
    final normalizedPhone = isEmail ? '' : trimmed;

    return session.db.transaction((tx) async {
      var user = await AppUser.db.findFirstRow(
        session,
        where: (t) => isEmail
            ? t.email.equals(normalizedEmail)
            : (t.phone.equals(normalizedPhone) |
                  t.email.equals(normalizedEmail)),
        transaction: tx,
      );

      if (user == null) {
        final displayName = name.trim().isEmpty
            ? (isEmail ? trimmed.split('@').first : 'HopAlong Member')
            : name.trim();
        final domain = isEmail
            ? TrustProfileHelper.extractEmailDomain(normalizedEmail)
            : null;
        final orgName = domain != null
            ? TrustProfileHelper.formatOrgNameFromDomain(domain)
            : 'Community';
        final safeRole =
            const {
              'rider',
              'driver_car',
              'driver_bike',
            }.contains(rolePreference)
            ? rolePreference
            : 'rider';
        final refSuffix = TrustProfileHelper.syntheticLast4(
          DateTime.now().millisecondsSinceEpoch % 10000,
          7,
        );

        user = await AppUser.db.insertRow(
          session,
          AppUser(
            name: displayName,
            phone: normalizedPhone,
            email: normalizedEmail,
            orgName: orgName == 'Personal' ? 'Community' : orgName,
            rolePreference: safeRole,
            avatarInitials: TrustProfileHelper.computeInitials(displayName),
            referralCode: 'HOPALONG-$refSuffix',
            emergencyContactName: '',
            emergencyContactPhone: '',
          ),
          transaction: tx,
        );
      }

      final record = await _ensureVerificationRecord(
        session,
        user.id!,
        transaction: tx,
      );

      return TrustProfileHelper.buildTrustProfile(user, record);
    });
  }
}
