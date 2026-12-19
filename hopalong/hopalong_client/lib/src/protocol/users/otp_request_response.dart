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

/// Response returned by requestOtp (includes demoOtpCode in demo mode).
abstract class OtpRequestResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OtpRequestResponse._({
    required this.identifier,
    required this.channel,
    required this.demoOtpCode,
    required this.expiresAt,
    bool? isDemoMode,
  }) : isDemoMode = isDemoMode ?? true;

  factory OtpRequestResponse({
    required String identifier,
    required String channel,
    required String demoOtpCode,
    required DateTime expiresAt,
    bool? isDemoMode,
  }) = _OtpRequestResponseImpl;

  factory OtpRequestResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return OtpRequestResponse(
      identifier: jsonSerialization['identifier'] as String,
      channel: jsonSerialization['channel'] as String,
      demoOtpCode: jsonSerialization['demoOtpCode'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isDemoMode: jsonSerialization['isDemoMode'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemoMode']),
    );
  }

  /// Phone number or email address.
  String identifier;

  /// Channel: 'phone' or 'email'.
  String channel;

  /// Simulated 6-digit demo OTP code.
  String demoOtpCode;

  /// Expiry timestamp.
  DateTime expiresAt;

  /// Indicates this OTP is simulated for demo mode.
  bool isDemoMode;

  /// Returns a shallow copy of this [OtpRequestResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OtpRequestResponse copyWith({
    String? identifier,
    String? channel,
    String? demoOtpCode,
    DateTime? expiresAt,
    bool? isDemoMode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OtpRequestResponse',
      'identifier': identifier,
      'channel': channel,
      'demoOtpCode': demoOtpCode,
      'expiresAt': expiresAt.toJson(),
      'isDemoMode': isDemoMode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OtpRequestResponse',
      'identifier': identifier,
      'channel': channel,
      'demoOtpCode': demoOtpCode,
      'expiresAt': expiresAt.toJson(),
      'isDemoMode': isDemoMode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OtpRequestResponseImpl extends OtpRequestResponse {
  _OtpRequestResponseImpl({
    required String identifier,
    required String channel,
    required String demoOtpCode,
    required DateTime expiresAt,
    bool? isDemoMode,
  }) : super._(
         identifier: identifier,
         channel: channel,
         demoOtpCode: demoOtpCode,
         expiresAt: expiresAt,
         isDemoMode: isDemoMode,
       );

  /// Returns a shallow copy of this [OtpRequestResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OtpRequestResponse copyWith({
    String? identifier,
    String? channel,
    String? demoOtpCode,
    DateTime? expiresAt,
    bool? isDemoMode,
  }) {
    return OtpRequestResponse(
      identifier: identifier ?? this.identifier,
      channel: channel ?? this.channel,
      demoOtpCode: demoOtpCode ?? this.demoOtpCode,
      expiresAt: expiresAt ?? this.expiresAt,
      isDemoMode: isDemoMode ?? this.isDemoMode,
    );
  }
}
