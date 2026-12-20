import 'package:hopalong_server/src/settlements/demo_gateway_helper.dart';
import 'package:test/test.dart';

void main() {
  group('DemoGatewayHelper HMAC-SHA256', () {
    const secret = 'test-server-secret-key';
    const orderId = 'order_demo_1_abcd1234';
    const paymentId = 'pay_demo_1_efgh5678';

    test('verifies valid signature over orderId|paymentId', () {
      final sig = DemoGatewayHelper.computeSignature(
        orderId: orderId,
        paymentId: paymentId,
        secret: secret,
      );
      expect(sig, isNotEmpty);
      expect(
        DemoGatewayHelper.verifySignature(
          orderId: orderId,
          paymentId: paymentId,
          signature: sig,
          secret: secret,
        ),
        isTrue,
      );
      expect(
        DemoGatewayHelper.signatureHint(sig),
        startsWith('hmac_sha256:'),
      );
    });

    test('rejects tampered orderId, paymentId, signature, or secret', () {
      final sig = DemoGatewayHelper.computeSignature(
        orderId: orderId,
        paymentId: paymentId,
        secret: secret,
      );
      expect(
        DemoGatewayHelper.verifySignature(
          orderId: 'order_demo_1_tampered',
          paymentId: paymentId,
          signature: sig,
          secret: secret,
        ),
        isFalse,
      );
      expect(
        DemoGatewayHelper.verifySignature(
          orderId: orderId,
          paymentId: 'pay_demo_1_tampered',
          signature: sig,
          secret: secret,
        ),
        isFalse,
      );
      expect(
        DemoGatewayHelper.verifySignature(
          orderId: orderId,
          paymentId: paymentId,
          signature: '${sig.substring(0, sig.length - 1)}0',
          secret: secret,
        ),
        isFalse,
      );
      expect(
        DemoGatewayHelper.verifySignature(
          orderId: orderId,
          paymentId: paymentId,
          signature: sig,
          secret: 'wrong-secret',
        ),
        isFalse,
      );
      expect(
        DemoGatewayHelper.verifySignature(
          orderId: '',
          paymentId: paymentId,
          signature: sig,
          secret: secret,
        ),
        isFalse,
      );
    });
  });
}
