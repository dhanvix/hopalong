import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'trust_profile_helper.dart';

/// Endpoint for managing Milkar user profiles, OTP verification,
/// two-way document verification, and safety preferences.
class AppUserEndpoint extends Endpoint {
  /// Default demo users for the Hyderabad / MRCET corridor.
  static List<AppUser> _demoUsers() => [
    AppUser(
      name: 'Arjun',
      phone: '+91 98480 11201',
      email: 'arjun.reddy@mrcet.edu.in',
      orgName: 'MRCET',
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
      orgName: 'MRCET',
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
      orgName: 'MRCET',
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
      orgName: 'MRCET',
      rolePreference: 'driver_car',
      avatarInitials: 'MR',
      womenOnlyPreference: true,
      referralCode: 'MILKAR-MEE04',
      emergencyContactName: 'Lakshmi Rao',
      emergencyContactPhone: '+91 98480 11297',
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

  /// Safely seeds the 4 Hyderabad/MRCET demo users and their VerificationRecord
  /// rows without creating duplicates.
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

      // Re-read all 4 seeded users so ids are populated for verification rows.
      final allSeeded = await AppUser.db.find(
        session,
        where: (t) => t.email.inSet(seedEmails),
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
        : '${trimmed.replaceAll(RegExp(r'[^0-9]'), '')}@phone.milkar.local';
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
            ? (isEmail ? trimmed.split('@').first : 'Milkar Member')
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
            referralCode: 'MILKAR-$refSuffix',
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
