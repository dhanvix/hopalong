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

/// Response returned by logMaskedCallAttempt.
abstract class MaskedCallResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaskedCallResult._({
    required this.allowed,
    required this.proxyNumber,
    required this.disclaimer,
    required this.message,
  });

  factory MaskedCallResult({
    required bool allowed,
    required String proxyNumber,
    required String disclaimer,
    required String message,
  }) = _MaskedCallResultImpl;

  factory MaskedCallResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaskedCallResult(
      allowed: _isc.BoolJsonExtension.fromJson(jsonSerialization['allowed']),
      proxyNumber: jsonSerialization['proxyNumber'] as String,
      disclaimer: jsonSerialization['disclaimer'] as String,
      message: jsonSerialization['message'] as String,
    );
  }

  /// True if masked proxy line is active.
  bool allowed;

  /// Virtual proxy number display.
  String proxyNumber;

  /// Clear demo disclaimer.
  String disclaimer;

  /// User-facing status message.
  String message;

  /// Returns a shallow copy of this [MaskedCallResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaskedCallResult copyWith({
    bool? allowed,
    String? proxyNumber,
    String? disclaimer,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaskedCallResult',
      'allowed': allowed,
      'proxyNumber': proxyNumber,
      'disclaimer': disclaimer,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaskedCallResult',
      'allowed': allowed,
      'proxyNumber': proxyNumber,
      'disclaimer': disclaimer,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MaskedCallResultImpl extends MaskedCallResult {
  _MaskedCallResultImpl({
    required bool allowed,
    required String proxyNumber,
    required String disclaimer,
    required String message,
  }) : super._(
         allowed: allowed,
         proxyNumber: proxyNumber,
         disclaimer: disclaimer,
         message: message,
       );

  /// Returns a shallow copy of this [MaskedCallResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaskedCallResult copyWith({
    bool? allowed,
    String? proxyNumber,
    String? disclaimer,
    String? message,
  }) {
    return MaskedCallResult(
      allowed: allowed ?? this.allowed,
      proxyNumber: proxyNumber ?? this.proxyNumber,
      disclaimer: disclaimer ?? this.disclaimer,
      message: message ?? this.message,
    );
  }
}
