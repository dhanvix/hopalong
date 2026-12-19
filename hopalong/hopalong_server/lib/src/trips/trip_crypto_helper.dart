import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Cryptographic rotating QR tokens, pure meters GPS Haversine math, and
/// privacy masking helpers for HopAlong Phase 5.
abstract final class TripCryptoHelper {
  static const int rotationWindowSeconds = 30;
  static const int pickupRangeMeters = 150;
  static const String _codeAlphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static const String demoProxyNumber = '+91 80-4800-XXXX';
  static const String maskedCallDisclaimer =
      'Simulated masked proxy — production connects via Exotel/Knowlarity/Plivo. Real phone numbers are never shared.';

  static final Random _random = Random.secure();

  /// Generates a 32-hex-character cryptographically random secret.
  static String generateQrSecret() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Current 30-second rotation window index.
  static int currentWindowIndex([DateTime? now]) {
    final ms = (now ?? DateTime.now().toUtc()).toUtc().millisecondsSinceEpoch;
    return ms ~/ (rotationWindowSeconds * 1000);
  }

  /// Seconds remaining in the current 30-second window (1..30).
  static int secondsRemainingInWindow([DateTime? now]) {
    final ms = (now ?? DateTime.now().toUtc()).toUtc().millisecondsSinceEpoch;
    final elapsedSec = (ms ~/ 1000) % rotationWindowSeconds;
    return rotationWindowSeconds - elapsedSec;
  }

  /// Derives a deterministic 6-char uppercase alphanumeric code for a window
  /// using SHA-256 over `secret:tripId:windowIndex`.
  static String deriveShortCode({
    required String secret,
    required int tripId,
    required int windowIndex,
  }) {
    final digest = sha256.convert(utf8.encode('$secret:$tripId:$windowIndex'));
    final bytes = digest.bytes;
    final buffer = StringBuffer();
    for (var i = 0; i < 6; i++) {
      buffer.write(_codeAlphabet[bytes[i] % _codeAlphabet.length]);
    }
    return buffer.toString();
  }

  /// Encodes the scannable HopAlong pickup URI.
  static String encodeQrPayload({
    required int tripId,
    required int windowIndex,
    required String shortCode,
  }) {
    return 'hopalong://pickup?t=$tripId&w=$windowIndex&c=$shortCode';
  }

  /// Validates a raw 6-char code or full `hopalong://pickup?...` URI against
  /// the current 30s window and optional 1-window grace (`current - 1`).
  /// Strictly rejects expired windows (`current - 2` or older), revoked secrets,
  /// mismatched trip ids, and wrong codes.
  static bool validateQrInput({
    required String secret,
    required int tripId,
    required String codeOrPayload,
    DateTime? now,
  }) {
    if (secret.isEmpty) return false;
    final trimmed = codeOrPayload.trim();
    if (trimmed.isEmpty) return false;

    String candidateCode;
    int? explicitWindow;

    if (trimmed.toLowerCase().startsWith('hopalong://')) {
      final uri = Uri.tryParse(trimmed);
      if (uri == null) return false;
      final tParam = int.tryParse(uri.queryParameters['t'] ?? '');
      if (tParam != tripId) return false;
      explicitWindow = int.tryParse(uri.queryParameters['w'] ?? '');
      candidateCode = (uri.queryParameters['c'] ?? '').trim().toUpperCase();
    } else {
      candidateCode = trimmed.toUpperCase().replaceAll(RegExp(r'\s+'), '');
    }

    if (candidateCode.length != 6) return false;

    final current = currentWindowIndex(now);
    final allowedWindows = <int>[current, current - 1];

    if (explicitWindow != null) {
      if (!allowedWindows.contains(explicitWindow)) {
        return false;
      }
      final expected = deriveShortCode(
        secret: secret,
        tripId: tripId,
        windowIndex: explicitWindow,
      );
      return expected == candidateCode;
    }

    for (final w in allowedWindows) {
      final expected = deriveShortCode(
        secret: secret,
        tripId: tripId,
        windowIndex: w,
      );
      if (expected == candidateCode) return true;
    }
    return false;
  }

  /// Pure straight-line Haversine distance in meters (NO 1.25x road factor).
  static int pureDistanceMeters({
    required double lat1,
    required double lng1,
    required double lat2,
    required double lng2,
  }) {
    const earthRadiusMeters = 6371000.0;
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lng2 - lng1);
    final rLat1 = _toRadians(lat1);
    final rLat2 = _toRadians(lat2);

    final h =
        sin(dLat / 2) * sin(dLat / 2) +
        cos(rLat1) * cos(rLat2) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(h), sqrt(1 - h));
    return (earthRadiusMeters * c).round();
  }

  /// Computes a latitude offset roughly [metersNorth] away from a base point.
  static double offsetLatitude(double baseLat, double metersNorth) {
    return baseLat + (metersNorth / 111320.0);
  }

  /// Masks a phone number while keeping only the last 4 digits readable.
  static String? maskPhone(String? rawPhone) {
    if (rawPhone == null || rawPhone.trim().isEmpty) return null;
    final digits = rawPhone.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length < 4) return '••••';
    final last4 = digits.substring(digits.length - 4);
    return '•••• ••$last4';
  }

  /// Deterministic synthetic masked plate (e.g. `'TS 09 •• 4821'`).
  static String syntheticMaskedPlate(int routeId, String vehicleType) {
    final suffix = (1000 + ((routeId * 3571 + 4821) % 9000)).toString();
    final rto = vehicleType.toLowerCase() == 'bike' ? '07' : '09';
    return 'TS $rto •• $suffix';
  }

  static double _toRadians(double deg) => deg * pi / 180.0;
}
