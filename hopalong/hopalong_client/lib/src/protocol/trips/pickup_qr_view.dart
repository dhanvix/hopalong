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

/// Rotating 30-second pickup QR payload returned to the rider (or demo helper).
abstract class PickupQrView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PickupQrView._({
    required this.tripId,
    required this.qrPayload,
    required this.shortCode,
    required this.windowIndex,
    required this.secondsRemaining,
    required this.valid,
    required this.note,
  });

  factory PickupQrView({
    required int tripId,
    required String qrPayload,
    required String shortCode,
    required int windowIndex,
    required int secondsRemaining,
    required bool valid,
    required String note,
  }) = _PickupQrViewImpl;

  factory PickupQrView.fromJson(Map<String, dynamic> jsonSerialization) {
    return PickupQrView(
      tripId: jsonSerialization['tripId'] as int,
      qrPayload: jsonSerialization['qrPayload'] as String,
      shortCode: jsonSerialization['shortCode'] as String,
      windowIndex: jsonSerialization['windowIndex'] as int,
      secondsRemaining: jsonSerialization['secondsRemaining'] as int,
      valid: _isc.BoolJsonExtension.fromJson(jsonSerialization['valid']),
      note: jsonSerialization['note'] as String,
    );
  }

  /// Linked TripSession id.
  int tripId;

  /// Encoded URI payload for QR rendering.
  String qrPayload;

  /// 6-character uppercase alphanumeric backup code.
  String shortCode;

  /// Current 30-second window index.
  int windowIndex;

  /// Seconds remaining until rotation.
  int secondsRemaining;

  /// True when trip is awaiting pickup and secret is active.
  bool valid;

  /// Helpful status or expiry note.
  String note;

  /// Returns a shallow copy of this [PickupQrView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PickupQrView copyWith({
    int? tripId,
    String? qrPayload,
    String? shortCode,
    int? windowIndex,
    int? secondsRemaining,
    bool? valid,
    String? note,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PickupQrView',
      'tripId': tripId,
      'qrPayload': qrPayload,
      'shortCode': shortCode,
      'windowIndex': windowIndex,
      'secondsRemaining': secondsRemaining,
      'valid': valid,
      'note': note,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PickupQrView',
      'tripId': tripId,
      'qrPayload': qrPayload,
      'shortCode': shortCode,
      'windowIndex': windowIndex,
      'secondsRemaining': secondsRemaining,
      'valid': valid,
      'note': note,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PickupQrViewImpl extends PickupQrView {
  _PickupQrViewImpl({
    required int tripId,
    required String qrPayload,
    required String shortCode,
    required int windowIndex,
    required int secondsRemaining,
    required bool valid,
    required String note,
  }) : super._(
         tripId: tripId,
         qrPayload: qrPayload,
         shortCode: shortCode,
         windowIndex: windowIndex,
         secondsRemaining: secondsRemaining,
         valid: valid,
         note: note,
       );

  /// Returns a shallow copy of this [PickupQrView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PickupQrView copyWith({
    int? tripId,
    String? qrPayload,
    String? shortCode,
    int? windowIndex,
    int? secondsRemaining,
    bool? valid,
    String? note,
  }) {
    return PickupQrView(
      tripId: tripId ?? this.tripId,
      qrPayload: qrPayload ?? this.qrPayload,
      shortCode: shortCode ?? this.shortCode,
      windowIndex: windowIndex ?? this.windowIndex,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      valid: valid ?? this.valid,
      note: note ?? this.note,
    );
  }
}
