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
import 'package:hopalong_client/src/protocol/protocol.dart' as _i2mgi976;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../trips/safety_alert.dart' as _ig53f8ga;

/// Response returned when triggering an SOS alert.
abstract class SosAlertResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SosAlertResponse._({
    required this.alert,
    required this.helplines,
    required this.message,
  });

  factory SosAlertResponse({
    required _ig53f8ga.SafetyAlert alert,
    required List<String> helplines,
    required String message,
  }) = _SosAlertResponseImpl;

  factory SosAlertResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return SosAlertResponse(
      alert: _i2mgi976.Protocol().deserialize<_ig53f8ga.SafetyAlert>(
        jsonSerialization['alert'],
      ),
      helplines: _i2mgi976.Protocol().deserialize<List<String>>(
        jsonSerialization['helplines'],
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  /// Saved SafetyAlert row.
  _ig53f8ga.SafetyAlert alert;

  /// Emergency helpline summary (112, 181).
  List<String> helplines;

  /// Short confirmation message.
  String message;

  /// Returns a shallow copy of this [SosAlertResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SosAlertResponse copyWith({
    _ig53f8ga.SafetyAlert? alert,
    List<String>? helplines,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SosAlertResponse',
      'alert': alert.toJson(),
      'helplines': helplines.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SosAlertResponse',
      'alert': alert.toJsonForProtocol(),
      'helplines': helplines.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SosAlertResponseImpl extends SosAlertResponse {
  _SosAlertResponseImpl({
    required _ig53f8ga.SafetyAlert alert,
    required List<String> helplines,
    required String message,
  }) : super._(
         alert: alert,
         helplines: helplines,
         message: message,
       );

  /// Returns a shallow copy of this [SosAlertResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SosAlertResponse copyWith({
    _ig53f8ga.SafetyAlert? alert,
    List<String>? helplines,
    String? message,
  }) {
    return SosAlertResponse(
      alert: alert ?? this.alert.copyWith(),
      helplines: helplines ?? this.helplines.map((e0) => e0).toList(),
      message: message ?? this.message,
    );
  }
}
