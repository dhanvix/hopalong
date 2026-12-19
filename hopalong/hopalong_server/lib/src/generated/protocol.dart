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
import 'package:hopalong_server/src/generated/users/app_user.dart' as _i71bfpf7;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_iczy18ft.AppUser>,
          _is.getType<_idk4o8fw.DocumentBadgeItem>,
          _is.getType<_ini1oq6e.OtpRequestResponse>,
          _is.getType<_i90lu3vu.OtpSession>,
          _is.getType<_inoib9gs.UserTrustProfile>,
          _is.getType<_ir3401rk.VerificationException>,
          _is.getType<_iimqsqho.VerificationRecord>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_iczy18ft.AppUser?>,
          _is.getType<_idk4o8fw.DocumentBadgeItem?>,
          _is.getType<_ini1oq6e.OtpRequestResponse?>,
          _is.getType<_i90lu3vu.OtpSession?>,
          _is.getType<_inoib9gs.UserTrustProfile?>,
          _is.getType<_ir3401rk.VerificationException?>,
          _is.getType<_iimqsqho.VerificationRecord?>,
          _is.getType<List<_idk4o8fw.DocumentBadgeItem>>,
          _is.getType<List<_i71bfpf7.AppUser>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'orgName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rolePreference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'avatarInitials',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'womenOnlyPreference',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'streakCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'referralCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContactName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContactPhone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user__email__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'otp_session',
      dartName: 'OtpSession',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'identifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'otpCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isUsed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'otp_session_identifier_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'identifier',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'verification_record',
      dartName: 'VerificationRecord',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'verificationMethod',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'phoneVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'emailVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'selfieVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'aadhaarStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'maskedAadhaarLast4',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dlStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'dlNumberMasked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rcStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'rcNumberMasked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'orgDomain',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'verification_record_fk_0',
          columns: ['userId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'verification_record_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idk4o8fw.DocumentBadgeItem?>()) {
      return (data != null ? _idk4o8fw.DocumentBadgeItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ini1oq6e.OtpRequestResponse?>()) {
      return (data != null ? _ini1oq6e.OtpRequestResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i90lu3vu.OtpSession?>()) {
      return (data != null ? _i90lu3vu.OtpSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inoib9gs.UserTrustProfile?>()) {
      return (data != null ? _inoib9gs.UserTrustProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir3401rk.VerificationException?>()) {
      return (data != null
              ? _ir3401rk.VerificationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iimqsqho.VerificationRecord?>()) {
      return (data != null ? _iimqsqho.VerificationRecord.fromJson(data) : null)
          as T;
    }
    if (t == List<_idk4o8fw.DocumentBadgeItem>) {
      return (data as List)
              .map((e) => deserialize<_idk4o8fw.DocumentBadgeItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i71bfpf7.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_i71bfpf7.AppUser>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('hopalong', this);
    _iacs.Protocol().registerHostProtocol('hopalong', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iczy18ft.AppUser:
        return _iczy18ft.AppUser.t;
      case _i90lu3vu.OtpSession:
        return _i90lu3vu.OtpSession.t;
      case _iimqsqho.VerificationRecord:
        return _iimqsqho.VerificationRecord.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
