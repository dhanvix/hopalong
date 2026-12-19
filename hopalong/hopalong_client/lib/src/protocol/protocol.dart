/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hopalong_client/src/protocol/users/app_user.dart' as _i0969ntb;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'users/app_user.dart' as _iczy18ft;
import 'users/document_badge_item.dart' as _idk4o8fw;
import 'users/otp_request_response.dart' as _ini1oq6e;
import 'users/otp_session.dart' as _i90lu3vu;
import 'users/user_trust_profile.dart' as _inoib9gs;
import 'users/verification_exception.dart' as _ir3401rk;
import 'users/verification_record.dart' as _iimqsqho;
export 'greetings/greeting.dart';
export 'users/app_user.dart';
export 'users/document_badge_item.dart';
export 'users/otp_request_response.dart';
export 'users/otp_session.dart';
export 'users/user_trust_profile.dart';
export 'users/verification_exception.dart';
export 'users/verification_record.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iczy18ft.AppUser>,
          _isc.getType<_idk4o8fw.DocumentBadgeItem>,
          _isc.getType<_ini1oq6e.OtpRequestResponse>,
          _isc.getType<_i90lu3vu.OtpSession>,
          _isc.getType<_inoib9gs.UserTrustProfile>,
          _isc.getType<_ir3401rk.VerificationException>,
          _isc.getType<_iimqsqho.VerificationRecord>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iczy18ft.AppUser?>,
          _isc.getType<_idk4o8fw.DocumentBadgeItem?>,
          _isc.getType<_ini1oq6e.OtpRequestResponse?>,
          _isc.getType<_i90lu3vu.OtpSession?>,
          _isc.getType<_inoib9gs.UserTrustProfile?>,
          _isc.getType<_ir3401rk.VerificationException?>,
          _isc.getType<_iimqsqho.VerificationRecord?>,
          _isc.getType<List<_idk4o8fw.DocumentBadgeItem>>,
          _isc.getType<List<_i0969ntb.AppUser>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Greeting',
          'AppUser',
          'DocumentBadgeItem',
          'OtpRequestResponse',
          'OtpSession',
          'UserTrustProfile',
          'VerificationException',
          'VerificationRecord',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iczy18ft.AppUser) {
      return _iczy18ft.AppUser.fromJson(data) as T;
    }
    if (t == _idk4o8fw.DocumentBadgeItem) {
      return _idk4o8fw.DocumentBadgeItem.fromJson(data) as T;
    }
    if (t == _ini1oq6e.OtpRequestResponse) {
      return _ini1oq6e.OtpRequestResponse.fromJson(data) as T;
    }
    if (t == _i90lu3vu.OtpSession) {
      return _i90lu3vu.OtpSession.fromJson(data) as T;
    }
    if (t == _inoib9gs.UserTrustProfile) {
      return _inoib9gs.UserTrustProfile.fromJson(data) as T;
    }
    if (t == _ir3401rk.VerificationException) {
      return _ir3401rk.VerificationException.fromJson(data) as T;
    }
    if (t == _iimqsqho.VerificationRecord) {
      return _iimqsqho.VerificationRecord.fromJson(data) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idk4o8fw.DocumentBadgeItem?>()) {
      return (data != null ? _idk4o8fw.DocumentBadgeItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ini1oq6e.OtpRequestResponse?>()) {
      return (data != null ? _ini1oq6e.OtpRequestResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i90lu3vu.OtpSession?>()) {
      return (data != null ? _i90lu3vu.OtpSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inoib9gs.UserTrustProfile?>()) {
      return (data != null ? _inoib9gs.UserTrustProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir3401rk.VerificationException?>()) {
      return (data != null
              ? _ir3401rk.VerificationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iimqsqho.VerificationRecord?>()) {
      return (data != null ? _iimqsqho.VerificationRecord.fromJson(data) : null)
          as T;
    }
    if (t == List<_idk4o8fw.DocumentBadgeItem>) {
      return (data as List)
              .map((e) => deserialize<_idk4o8fw.DocumentBadgeItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i0969ntb.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_i0969ntb.AppUser>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _izw8z7ou.Greeting => 'Greeting',
      _iczy18ft.AppUser => 'AppUser',
      _idk4o8fw.DocumentBadgeItem => 'DocumentBadgeItem',
      _ini1oq6e.OtpRequestResponse => 'OtpRequestResponse',
      _i90lu3vu.OtpSession => 'OtpSession',
      _inoib9gs.UserTrustProfile => 'UserTrustProfile',
      _ir3401rk.VerificationException => 'VerificationException',
      _iimqsqho.VerificationRecord => 'VerificationRecord',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('hopalong.', '');
    }

    switch (data) {
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iczy18ft.AppUser():
        return 'AppUser';
      case _idk4o8fw.DocumentBadgeItem():
        return 'DocumentBadgeItem';
      case _ini1oq6e.OtpRequestResponse():
        return 'OtpRequestResponse';
      case _i90lu3vu.OtpSession():
        return 'OtpSession';
      case _inoib9gs.UserTrustProfile():
        return 'UserTrustProfile';
      case _ir3401rk.VerificationException():
        return 'VerificationException';
      case _iimqsqho.VerificationRecord():
        return 'VerificationRecord';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iczy18ft.AppUser>(data['data']);
    }
    if (dataClassName == 'DocumentBadgeItem') {
      return deserialize<_idk4o8fw.DocumentBadgeItem>(data['data']);
    }
    if (dataClassName == 'OtpRequestResponse') {
      return deserialize<_ini1oq6e.OtpRequestResponse>(data['data']);
    }
    if (dataClassName == 'OtpSession') {
      return deserialize<_i90lu3vu.OtpSession>(data['data']);
    }
    if (dataClassName == 'UserTrustProfile') {
      return deserialize<_inoib9gs.UserTrustProfile>(data['data']);
    }
    if (dataClassName == 'VerificationException') {
      return deserialize<_ir3401rk.VerificationException>(data['data']);
    }
    if (dataClassName == 'VerificationRecord') {
      return deserialize<_iimqsqho.VerificationRecord>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('hopalong', this);
    _iacc.Protocol().registerHostProtocol('hopalong', this);
  }

  @override
  String getModuleName() => 'hopalong';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
