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

/// Short-lived OTP session for demo phone/email verification.
abstract class OtpSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OtpSession._({
    this.id,
    required this.identifier,
    required this.otpCode,
    required this.expiresAt,
    bool? isUsed,
  }) : isUsed = isUsed ?? false;

  factory OtpSession({
    int? id,
    required String identifier,
    required String otpCode,
    required DateTime expiresAt,
    bool? isUsed,
  }) = _OtpSessionImpl;

  factory OtpSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return OtpSession(
      id: jsonSerialization['id'] as int?,
      identifier: jsonSerialization['identifier'] as String,
      otpCode: jsonSerialization['otpCode'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isUsed: jsonSerialization['isUsed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isUsed']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Phone number or email address being verified.
  String identifier;

  /// 6-digit OTP code.
  String otpCode;

  /// Expiry time (5 minutes from creation).
  DateTime expiresAt;

  /// Whether this OTP has already been consumed.
  bool isUsed;

  /// Returns a shallow copy of this [OtpSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OtpSession copyWith({
    int? id,
    String? identifier,
    String? otpCode,
    DateTime? expiresAt,
    bool? isUsed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OtpSession',
      if (id != null) 'id': id,
      'identifier': identifier,
      'otpCode': otpCode,
      'expiresAt': expiresAt.toJson(),
      'isUsed': isUsed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OtpSession',
      if (id != null) 'id': id,
      'identifier': identifier,
      'otpCode': otpCode,
      'expiresAt': expiresAt.toJson(),
      'isUsed': isUsed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OtpSessionImpl extends OtpSession {
  _OtpSessionImpl({
    int? id,
    required String identifier,
    required String otpCode,
    required DateTime expiresAt,
    bool? isUsed,
  }) : super._(
         id: id,
         identifier: identifier,
         otpCode: otpCode,
         expiresAt: expiresAt,
         isUsed: isUsed,
       );

  /// Returns a shallow copy of this [OtpSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OtpSession copyWith({
    Object? id = _Undefined,
    String? identifier,
    String? otpCode,
    DateTime? expiresAt,
    bool? isUsed,
  }) {
    return OtpSession(
      id: id is int? ? id : this.id,
      identifier: identifier ?? this.identifier,
      otpCode: otpCode ?? this.otpCode,
      expiresAt: expiresAt ?? this.expiresAt,
      isUsed: isUsed ?? this.isUsed,
    );
  }
}
