import 'dart:math';

import '../generated/protocol.dart';

/// Pure helpers for masking references, formatting org domains, and building
/// consistent document badge lists across Milkar.
abstract final class TrustProfileHelper {
  static final Random _random = Random.secure();

  /// Generates a 6-digit OTP code for demo verification.
  static String generateOtpCode() {
    final value = 100000 + _random.nextInt(900000);
    return value.toString();
  }

  /// Normalizes a phone or email identifier for consistent OTP matching.
  static String normalizeIdentifier(String identifier, String channel) {
    final trimmed = identifier.trim();
    if (channel == 'email') {
      return trimmed.toLowerCase();
    }
    return trimmed.replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Extracts a lowercase email domain or returns null for non-email inputs.
  static String? extractEmailDomain(String email) {
    final trimmed = email.trim().toLowerCase();
    final atIndex = trimmed.indexOf('@');
    if (atIndex <= 0 || atIndex == trimmed.length - 1) {
      return null;
    }
    return trimmed.substring(atIndex + 1);
  }

  /// Maps an email domain to a short display label (e.g. `mrcet.ac.in` -> `MRCET`).
  static String formatOrgNameFromDomain(String? domain) {
    if (domain == null || domain.isEmpty) {
      return 'Community';
    }
    final normalized = domain.toLowerCase();
    if (normalized == 'mrcet.ac.in' || normalized == 'mrcet.edu.in') {
      return 'MRCET';
    }
    if (normalized == 'gmail.com' ||
        normalized == 'googlemail.com' ||
        normalized == 'outlook.com' ||
        normalized == 'yahoo.com' ||
        normalized == 'icloud.com') {
      return 'Personal';
    }
    final firstLabel = normalized.split('.').first;
    if (firstLabel.length <= 5) {
      return firstLabel.toUpperCase();
    }
    return '${firstLabel[0].toUpperCase()}${firstLabel.substring(1)}';
  }

  /// Ensures strictly the last 4 digits are ever persisted for Aadhaar.
  static String? sanitizeAadhaarLast4(String? rawInput) {
    if (rawInput == null) return null;
    final digits = rawInput.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    if (digits.length <= 4) return digits.padLeft(4, '0');
    return digits.substring(digits.length - 4);
  }

  /// Sanitizes and masks a DL or RC string so raw full ID numbers are not stored.
  static String? sanitizeVehicleDocMask(String? rawInput) {
    if (rawInput == null) return null;
    final cleaned = rawInput.trim().toUpperCase();
    if (cleaned.isEmpty) return null;
    if (cleaned.contains('•') || cleaned.contains('*')) {
      return cleaned;
    }
    final compact = cleaned.replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (compact.length <= 4) {
      return '••••$compact';
    }
    final prefixLen = compact.length >= 8 ? 4 : 2;
    final prefix = compact.substring(0, prefixLen);
    final suffix = compact.substring(compact.length - 4);
    return '$prefix••••$suffix';
  }

  /// Computes 1-2 character avatar initials from a user name.
  static String computeInitials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'MK';
    if (parts.length == 1) {
      final single = parts.first;
      return single.length >= 2
          ? single.substring(0, 2).toUpperCase()
          : single.toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  /// Builds a deterministic synthetic last-4 or vehicle mask from a user id.
  static String syntheticLast4(int userId, int offset) {
    final value = (1000 + ((userId * 7919 + offset * 104729) % 9000)).abs();
    return value.toString().padLeft(4, '0');
  }

  /// Builds the ordered list of verified or submitted document badges.
  static List<DocumentBadgeItem> buildDocumentBadges(
    AppUser user,
    VerificationRecord record,
  ) {
    final badges = <DocumentBadgeItem>[];

    // 1. Aadhaar
    final aadhaarRef =
        record.maskedAadhaarLast4 != null &&
            record.maskedAadhaarLast4!.isNotEmpty
        ? '•••• ${record.maskedAadhaarLast4}'
        : null;
    switch (record.aadhaarStatus) {
      case 'verified_digilocker':
        badges.add(
          DocumentBadgeItem(
            documentName: 'Aadhaar',
            sourceLabel: 'DigiLocker',
            status: 'verified',
            maskedRef: aadhaarRef,
          ),
        );
      case 'verified_offline_ekyc':
        badges.add(
          DocumentBadgeItem(
            documentName: 'Aadhaar',
            sourceLabel: 'Offline e-KYC',
            status: 'verified',
            maskedRef: aadhaarRef,
          ),
        );
      case 'pending_manual':
        badges.add(
          DocumentBadgeItem(
            documentName: 'Aadhaar',
            sourceLabel: 'Submitted - Pending',
            status: 'pending',
            maskedRef: aadhaarRef,
          ),
        );
    }

    // 2. Driving License
    switch (record.dlStatus) {
      case 'verified_digilocker':
        badges.add(
          DocumentBadgeItem(
            documentName: 'Driving License',
            sourceLabel: 'DigiLocker',
            status: 'verified',
            maskedRef: record.dlNumberMasked,
          ),
        );
      case 'pending_review':
        badges.add(
          DocumentBadgeItem(
            documentName: 'Driving License',
            sourceLabel: 'Pending Review',
            status: 'pending',
            maskedRef: record.dlNumberMasked,
          ),
        );
    }

    // 3. Vehicle RC
    switch (record.rcStatus) {
      case 'verified_digilocker':
        badges.add(
          DocumentBadgeItem(
            documentName: 'RC',
            sourceLabel: 'DigiLocker',
            status: 'verified',
            maskedRef: record.rcNumberMasked,
          ),
        );
      case 'pending_review':
        badges.add(
          DocumentBadgeItem(
            documentName: 'RC',
            sourceLabel: 'Pending Review',
            status: 'pending',
            maskedRef: record.rcNumberMasked,
          ),
        );
    }

    // 4. Phone OTP
    if (record.phoneVerified) {
      badges.add(
        DocumentBadgeItem(
          documentName: 'Phone OTP',
          sourceLabel: 'Verified',
          status: 'verified',
        ),
      );
    }

    // 5. Email (campus / org formatted when available)
    if (record.emailVerified) {
      final orgLabel = record.orgDomain != null && record.orgDomain!.isNotEmpty
          ? formatOrgNameFromDomain(record.orgDomain)
          : (user.orgName.isNotEmpty ? user.orgName : 'Email');
      final emailDocName = orgLabel == 'Personal'
          ? 'Gmail / Email'
          : '$orgLabel Email';
      badges.add(
        DocumentBadgeItem(
          documentName: emailDocName,
          sourceLabel: 'Verified',
          status: 'verified',
        ),
      );
    }

    // 6. Live Selfie
    if (record.selfieVerified) {
      badges.add(
        DocumentBadgeItem(
          documentName: 'Live Selfie',
          sourceLabel: 'Verified',
          status: 'verified',
        ),
      );
    }

    return badges;
  }

  /// Combines [user] and [record] into a [UserTrustProfile].
  static UserTrustProfile buildTrustProfile(
    AppUser user,
    VerificationRecord record,
  ) {
    return UserTrustProfile(
      user: user,
      verification: record,
      documents: buildDocumentBadges(user, record),
    );
  }
}
