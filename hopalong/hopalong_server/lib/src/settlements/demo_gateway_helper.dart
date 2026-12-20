import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

/// Server-side HMAC-SHA256 signing & verification helper for HopAlong's
/// built-in Demo Checkout gateway. Never exposes secrets to Flutter clients.
abstract final class DemoGatewayHelper {
  static const String _fallbackSeed = 'hopalong-local-demo-gateway-signing-key';
  static final Random _random = Random.secure();

  /// Resolves the signing secret from `session.passwords['demoGatewaySecret']`
  /// or falls back to a safe non-production server-only derived key.
  static String resolveSecret(Session session) {
    final configured = session.passwords['demoGatewaySecret'];
    if (configured != null && configured.trim().isNotEmpty) {
      return configured.trim();
    }
    return _fallbackSeed;
  }

  /// Generates a unique demo order ID (`order_demo_...`).
  static String generateOrderId(int settlementId) {
    final nonce = List<int>.generate(
      4,
      (_) => _random.nextInt(256),
    ).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return 'order_demo_${settlementId}_$nonce';
  }

  /// Generates a unique demo payment ID (`pay_demo_...`).
  static String generatePaymentId(int settlementId) {
    final nonce = List<int>.generate(
      4,
      (_) => _random.nextInt(256),
    ).map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return 'pay_demo_${settlementId}_$nonce';
  }

  /// Computes the HMAC-SHA256 hex signature over `'$orderId|$paymentId'`.
  static String computeSignature({
    required String orderId,
    required String paymentId,
    required String secret,
  }) {
    final hmac = Hmac(sha256, utf8.encode(secret));
    final digest = hmac.convert(utf8.encode('$orderId|$paymentId'));
    return digest.toString();
  }

  /// Verifies an HMAC-SHA256 signature using constant-time comparison.
  static bool verifySignature({
    required String orderId,
    required String paymentId,
    required String signature,
    required String secret,
  }) {
    if (orderId.trim().isEmpty ||
        paymentId.trim().isEmpty ||
        signature.trim().isEmpty ||
        secret.trim().isEmpty) {
      return false;
    }
    final expected = computeSignature(
      orderId: orderId,
      paymentId: paymentId,
      secret: secret,
    );
    final a = utf8.encode(expected);
    final b = utf8.encode(signature.trim().toLowerCase());
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  /// Returns a non-sensitive short hint for demo receipt/order inspection.
  static String signatureHint(String signature) {
    if (signature.length <= 10) return 'hmac_sha256';
    return 'hmac_sha256:${signature.substring(0, 8)}...';
  }
}
