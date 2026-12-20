/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Order view returned by createDemoCheckoutOrder (never exposes signing secret).
abstract class DemoCheckoutOrderView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoCheckoutOrderView._({
    required this.orderId,
    required this.amountPaise,
    required this.currency,
    required this.tripId,
    required this.settlementId,
    required this.demoSignatureHint,
  });

  factory DemoCheckoutOrderView({
    required String orderId,
    required int amountPaise,
    required String currency,
    required int tripId,
    required int settlementId,
    required String demoSignatureHint,
  }) = _DemoCheckoutOrderViewImpl;

  factory DemoCheckoutOrderView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DemoCheckoutOrderView(
      orderId: jsonSerialization['orderId'] as String,
      amountPaise: jsonSerialization['amountPaise'] as int,
      currency: jsonSerialization['currency'] as String,
      tripId: jsonSerialization['tripId'] as int,
      settlementId: jsonSerialization['settlementId'] as int,
      demoSignatureHint: jsonSerialization['demoSignatureHint'] as String,
    );
  }

  /// Server-generated order id (e.g. 'order_demo_...').
  String orderId;

  /// Exact fare amount in paise computed strictly from DB totalTripFarePerPassenger.
  int amountPaise;

  /// Currency code ('INR').
  String currency;

  /// Linked TripSession id.
  int tripId;

  /// Linked CostSplitSettlement id.
  int settlementId;

  /// Non-sensitive short hint indicating HMAC-SHA256 verification is enabled.
  String demoSignatureHint;

  /// Returns a shallow copy of this [DemoCheckoutOrderView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoCheckoutOrderView copyWith({
    String? orderId,
    int? amountPaise,
    String? currency,
    int? tripId,
    int? settlementId,
    String? demoSignatureHint,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoCheckoutOrderView',
      'orderId': orderId,
      'amountPaise': amountPaise,
      'currency': currency,
      'tripId': tripId,
      'settlementId': settlementId,
      'demoSignatureHint': demoSignatureHint,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoCheckoutOrderView',
      'orderId': orderId,
      'amountPaise': amountPaise,
      'currency': currency,
      'tripId': tripId,
      'settlementId': settlementId,
      'demoSignatureHint': demoSignatureHint,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoCheckoutOrderViewImpl extends DemoCheckoutOrderView {
  _DemoCheckoutOrderViewImpl({
    required String orderId,
    required int amountPaise,
    required String currency,
    required int tripId,
    required int settlementId,
    required String demoSignatureHint,
  }) : super._(
         orderId: orderId,
         amountPaise: amountPaise,
         currency: currency,
         tripId: tripId,
         settlementId: settlementId,
         demoSignatureHint: demoSignatureHint,
       );

  /// Returns a shallow copy of this [DemoCheckoutOrderView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoCheckoutOrderView copyWith({
    String? orderId,
    int? amountPaise,
    String? currency,
    int? tripId,
    int? settlementId,
    String? demoSignatureHint,
  }) {
    return DemoCheckoutOrderView(
      orderId: orderId ?? this.orderId,
      amountPaise: amountPaise ?? this.amountPaise,
      currency: currency ?? this.currency,
      tripId: tripId ?? this.tripId,
      settlementId: settlementId ?? this.settlementId,
      demoSignatureHint: demoSignatureHint ?? this.demoSignatureHint,
    );
  }
}
