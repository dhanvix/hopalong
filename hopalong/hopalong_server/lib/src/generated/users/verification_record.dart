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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// Two-way verification statuses and masked document references for an AppUser.
/// Never stores raw Aadhaar numbers or raw ID image bytes.
abstract class VerificationRecord
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VerificationRecord._({
    this.id,
    required this.userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    this.maskedAadhaarLast4,
    String? dlStatus,
    this.dlNumberMasked,
    String? rcStatus,
    this.rcNumberMasked,
    this.orgDomain,
    DateTime? updatedAt,
  }) : verificationMethod = verificationMethod ?? 'none',
       phoneVerified = phoneVerified ?? false,
       emailVerified = emailVerified ?? false,
       selfieVerified = selfieVerified ?? false,
       aadhaarStatus = aadhaarStatus ?? 'none',
       dlStatus = dlStatus ?? 'none',
       rcStatus = rcStatus ?? 'none',
       updatedAt = updatedAt ?? DateTime.now();

  factory VerificationRecord({
    int? id,
    required int userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    String? maskedAadhaarLast4,
    String? dlStatus,
    String? dlNumberMasked,
    String? rcStatus,
    String? rcNumberMasked,
    String? orgDomain,
    DateTime? updatedAt,
  }) = _VerificationRecordImpl;

  factory VerificationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return VerificationRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      verificationMethod: jsonSerialization['verificationMethod'] as String?,
      phoneVerified: jsonSerialization['phoneVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['phoneVerified']),
      emailVerified: jsonSerialization['emailVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['emailVerified']),
      selfieVerified: jsonSerialization['selfieVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['selfieVerified']),
      aadhaarStatus: jsonSerialization['aadhaarStatus'] as String?,
      maskedAadhaarLast4: jsonSerialization['maskedAadhaarLast4'] as String?,
      dlStatus: jsonSerialization['dlStatus'] as String?,
      dlNumberMasked: jsonSerialization['dlNumberMasked'] as String?,
      rcStatus: jsonSerialization['rcStatus'] as String?,
      rcNumberMasked: jsonSerialization['rcNumberMasked'] as String?,
      orgDomain: jsonSerialization['orgDomain'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = VerificationRecordTable();

  static const db = VerificationRecordRepository._();

  @override
  int? id;

  /// Linked user id.
  int userId;

  /// Primary method used ('none', 'digilocker_demo', 'manual').
  String verificationMethod;

  /// Whether the phone number was verified via OTP.
  bool phoneVerified;

  /// Whether the email address was verified via OTP.
  bool emailVerified;

  /// Whether the live selfie check was completed.
  bool selfieVerified;

  /// Aadhaar status ('none', 'verified_digilocker', 'verified_offline_ekyc', 'pending_manual').
  String aadhaarStatus;

  /// Strictly the last 4 digits of Aadhaar (masked reference only).
  String? maskedAadhaarLast4;

  /// Driving license status ('none', 'verified_digilocker', 'pending_review').
  String dlStatus;

  /// Masked driving license reference.
  String? dlNumberMasked;

  /// Vehicle RC status ('none', 'verified_digilocker', 'pending_review').
  String rcStatus;

  /// Masked vehicle registration reference.
  String? rcNumberMasked;

  /// Extracted email organization domain (e.g. mrcet.ac.in).
  String? orgDomain;

  /// Last update timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VerificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VerificationRecord copyWith({
    int? id,
    int? userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    String? maskedAadhaarLast4,
    String? dlStatus,
    String? dlNumberMasked,
    String? rcStatus,
    String? rcNumberMasked,
    String? orgDomain,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VerificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'verificationMethod': verificationMethod,
      'phoneVerified': phoneVerified,
      'emailVerified': emailVerified,
      'selfieVerified': selfieVerified,
      'aadhaarStatus': aadhaarStatus,
      if (maskedAadhaarLast4 != null) 'maskedAadhaarLast4': maskedAadhaarLast4,
      'dlStatus': dlStatus,
      if (dlNumberMasked != null) 'dlNumberMasked': dlNumberMasked,
      'rcStatus': rcStatus,
      if (rcNumberMasked != null) 'rcNumberMasked': rcNumberMasked,
      if (orgDomain != null) 'orgDomain': orgDomain,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VerificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'verificationMethod': verificationMethod,
      'phoneVerified': phoneVerified,
      'emailVerified': emailVerified,
      'selfieVerified': selfieVerified,
      'aadhaarStatus': aadhaarStatus,
      if (maskedAadhaarLast4 != null) 'maskedAadhaarLast4': maskedAadhaarLast4,
      'dlStatus': dlStatus,
      if (dlNumberMasked != null) 'dlNumberMasked': dlNumberMasked,
      'rcStatus': rcStatus,
      if (rcNumberMasked != null) 'rcNumberMasked': rcNumberMasked,
      if (orgDomain != null) 'orgDomain': orgDomain,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static VerificationRecordInclude include() {
    return VerificationRecordInclude._();
  }

  static VerificationRecordIncludeList includeList({
    _is.WhereExpressionBuilder<VerificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    VerificationRecordInclude? include,
  }) {
    return VerificationRecordIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VerificationRecordImpl extends VerificationRecord {
  _VerificationRecordImpl({
    int? id,
    required int userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    String? maskedAadhaarLast4,
    String? dlStatus,
    String? dlNumberMasked,
    String? rcStatus,
    String? rcNumberMasked,
    String? orgDomain,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         verificationMethod: verificationMethod,
         phoneVerified: phoneVerified,
         emailVerified: emailVerified,
         selfieVerified: selfieVerified,
         aadhaarStatus: aadhaarStatus,
         maskedAadhaarLast4: maskedAadhaarLast4,
         dlStatus: dlStatus,
         dlNumberMasked: dlNumberMasked,
         rcStatus: rcStatus,
         rcNumberMasked: rcNumberMasked,
         orgDomain: orgDomain,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VerificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VerificationRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    Object? maskedAadhaarLast4 = _Undefined,
    String? dlStatus,
    Object? dlNumberMasked = _Undefined,
    String? rcStatus,
    Object? rcNumberMasked = _Undefined,
    Object? orgDomain = _Undefined,
    DateTime? updatedAt,
  }) {
    return VerificationRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      verificationMethod: verificationMethod ?? this.verificationMethod,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      emailVerified: emailVerified ?? this.emailVerified,
      selfieVerified: selfieVerified ?? this.selfieVerified,
      aadhaarStatus: aadhaarStatus ?? this.aadhaarStatus,
      maskedAadhaarLast4: maskedAadhaarLast4 is String?
          ? maskedAadhaarLast4
          : this.maskedAadhaarLast4,
      dlStatus: dlStatus ?? this.dlStatus,
      dlNumberMasked: dlNumberMasked is String?
          ? dlNumberMasked
          : this.dlNumberMasked,
      rcStatus: rcStatus ?? this.rcStatus,
      rcNumberMasked: rcNumberMasked is String?
          ? rcNumberMasked
          : this.rcNumberMasked,
      orgDomain: orgDomain is String? ? orgDomain : this.orgDomain,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class VerificationRecordUpdateTable
    extends _is.UpdateTable<VerificationRecordTable> {
  VerificationRecordUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> verificationMethod(String value) =>
      _is.ColumnValue(
        table.verificationMethod,
        value,
      );

  _is.ColumnValue<bool, bool> phoneVerified(bool value) => _is.ColumnValue(
    table.phoneVerified,
    value,
  );

  _is.ColumnValue<bool, bool> emailVerified(bool value) => _is.ColumnValue(
    table.emailVerified,
    value,
  );

  _is.ColumnValue<bool, bool> selfieVerified(bool value) => _is.ColumnValue(
    table.selfieVerified,
    value,
  );

  _is.ColumnValue<String, String> aadhaarStatus(String value) =>
      _is.ColumnValue(
        table.aadhaarStatus,
        value,
      );

  _is.ColumnValue<String, String> maskedAadhaarLast4(String? value) =>
      _is.ColumnValue(
        table.maskedAadhaarLast4,
        value,
      );

  _is.ColumnValue<String, String> dlStatus(String value) => _is.ColumnValue(
    table.dlStatus,
    value,
  );

  _is.ColumnValue<String, String> dlNumberMasked(String? value) =>
      _is.ColumnValue(
        table.dlNumberMasked,
        value,
      );

  _is.ColumnValue<String, String> rcStatus(String value) => _is.ColumnValue(
    table.rcStatus,
    value,
  );

  _is.ColumnValue<String, String> rcNumberMasked(String? value) =>
      _is.ColumnValue(
        table.rcNumberMasked,
        value,
      );

  _is.ColumnValue<String, String> orgDomain(String? value) => _is.ColumnValue(
    table.orgDomain,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class VerificationRecordTable extends _is.Table<int?> {
  VerificationRecordTable({super.tableRelation})
    : super(tableName: 'verification_record') {
    updateTable = VerificationRecordUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    verificationMethod = _is.ColumnString(
      'verificationMethod',
      this,
      hasDefault: true,
    );
    phoneVerified = _is.ColumnBool(
      'phoneVerified',
      this,
      hasDefault: true,
    );
    emailVerified = _is.ColumnBool(
      'emailVerified',
      this,
      hasDefault: true,
    );
    selfieVerified = _is.ColumnBool(
      'selfieVerified',
      this,
      hasDefault: true,
    );
    aadhaarStatus = _is.ColumnString(
      'aadhaarStatus',
      this,
      hasDefault: true,
    );
    maskedAadhaarLast4 = _is.ColumnString(
      'maskedAadhaarLast4',
      this,
    );
    dlStatus = _is.ColumnString(
      'dlStatus',
      this,
      hasDefault: true,
    );
    dlNumberMasked = _is.ColumnString(
      'dlNumberMasked',
      this,
    );
    rcStatus = _is.ColumnString(
      'rcStatus',
      this,
      hasDefault: true,
    );
    rcNumberMasked = _is.ColumnString(
      'rcNumberMasked',
      this,
    );
    orgDomain = _is.ColumnString(
      'orgDomain',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final VerificationRecordUpdateTable updateTable;

  /// Linked user id.
  late final _is.ColumnInt userId;

  /// Primary method used ('none', 'digilocker_demo', 'manual').
  late final _is.ColumnString verificationMethod;

  /// Whether the phone number was verified via OTP.
  late final _is.ColumnBool phoneVerified;

  /// Whether the email address was verified via OTP.
  late final _is.ColumnBool emailVerified;

  /// Whether the live selfie check was completed.
  late final _is.ColumnBool selfieVerified;

  /// Aadhaar status ('none', 'verified_digilocker', 'verified_offline_ekyc', 'pending_manual').
  late final _is.ColumnString aadhaarStatus;

  /// Strictly the last 4 digits of Aadhaar (masked reference only).
  late final _is.ColumnString maskedAadhaarLast4;

  /// Driving license status ('none', 'verified_digilocker', 'pending_review').
  late final _is.ColumnString dlStatus;

  /// Masked driving license reference.
  late final _is.ColumnString dlNumberMasked;

  /// Vehicle RC status ('none', 'verified_digilocker', 'pending_review').
  late final _is.ColumnString rcStatus;

  /// Masked vehicle registration reference.
  late final _is.ColumnString rcNumberMasked;

  /// Extracted email organization domain (e.g. mrcet.ac.in).
  late final _is.ColumnString orgDomain;

  /// Last update timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    verificationMethod,
    phoneVerified,
    emailVerified,
    selfieVerified,
    aadhaarStatus,
    maskedAadhaarLast4,
    dlStatus,
    dlNumberMasked,
    rcStatus,
    rcNumberMasked,
    orgDomain,
    updatedAt,
  ];
}

class VerificationRecordInclude extends _is.IncludeObject {
  VerificationRecordInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VerificationRecord.t;
}

class VerificationRecordIncludeList extends _is.IncludeList {
  VerificationRecordIncludeList._({
    _is.WhereExpressionBuilder<VerificationRecordTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VerificationRecord.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VerificationRecord.t;
}

class VerificationRecordRepository {
  const VerificationRecordRepository._();

  /// Returns a list of [VerificationRecord]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<VerificationRecord>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VerificationRecord>(
      where: where?.call(VerificationRecord.t),
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VerificationRecord]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `VerificationRecord.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<VerificationRecord>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationRecordTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VerificationRecord>(
      where: where?.call(VerificationRecord.t),
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VerificationRecord] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<VerificationRecord?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationRecordTable>? where,
    int? offset,
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VerificationRecord>(
      where: where?.call(VerificationRecord.t),
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VerificationRecord] by its [id] or null if no such row exists.
  Future<VerificationRecord?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VerificationRecord>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VerificationRecord]s in the list and returns the inserted rows.
  ///
  /// The returned [VerificationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationRecord>> insert(
    _is.DatabaseSession session,
    List<VerificationRecord> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VerificationRecord>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VerificationRecord] and returns the inserted row.
  ///
  /// The returned [VerificationRecord] will have its `id` field set.
  Future<VerificationRecord> insertRow(
    _is.DatabaseSession session,
    VerificationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VerificationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VerificationRecord]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [VerificationRecord]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationRecord>> upsert(
    _is.DatabaseSession session,
    List<VerificationRecord> rows, {
    required _is.ColumnSelections<VerificationRecordTable> conflictColumns,
    _is.ColumnSelections<VerificationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<VerificationRecordTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VerificationRecord>(
      rows,
      conflictColumns: conflictColumns(VerificationRecord.t),
      updateColumns: updateColumns?.call(VerificationRecord.t),
      updateWhere: updateWhere?.call(VerificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VerificationRecord] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [VerificationRecord] will have its `id` field set.
  Future<VerificationRecord?> upsertRow(
    _is.DatabaseSession session,
    VerificationRecord row, {
    required _is.ColumnSelections<VerificationRecordTable> conflictColumns,
    _is.ColumnSelections<VerificationRecordTable>? updateColumns,
    _is.WhereExpressionBuilder<VerificationRecordTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VerificationRecord>(
      row,
      conflictColumns: conflictColumns(VerificationRecord.t),
      updateColumns: updateColumns?.call(VerificationRecord.t),
      updateWhere: updateWhere?.call(VerificationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates all [VerificationRecord]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationRecord>> update(
    _is.DatabaseSession session,
    List<VerificationRecord> rows, {
    _is.ColumnSelections<VerificationRecordTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VerificationRecord>(
      rows,
      columns: columns?.call(VerificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VerificationRecord]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VerificationRecord> updateRow(
    _is.DatabaseSession session,
    VerificationRecord row, {
    _is.ColumnSelections<VerificationRecordTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VerificationRecord>(
      row,
      columns: columns?.call(VerificationRecord.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VerificationRecord] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VerificationRecord?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VerificationRecordUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VerificationRecord>(
      id,
      columnValues: columnValues(VerificationRecord.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VerificationRecord]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationRecord>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VerificationRecordUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<VerificationRecordTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VerificationRecord>(
      columnValues: columnValues(VerificationRecord.t.updateTable),
      where: where(VerificationRecord.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VerificationRecord]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationRecord>> delete(
    _is.DatabaseSession session,
    List<VerificationRecord> rows, {
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VerificationRecord>(
      rows,
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VerificationRecord].
  Future<VerificationRecord> deleteRow(
    _is.DatabaseSession session,
    VerificationRecord row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VerificationRecord>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VerificationRecord>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VerificationRecordTable> where,
    _is.OrderByBuilder<VerificationRecordTable>? orderBy,
    _is.OrderByListBuilder<VerificationRecordTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VerificationRecord>(
      where: where(VerificationRecord.t),
      orderBy: orderBy?.call(VerificationRecord.t),
      orderByList: orderByList?.call(VerificationRecord.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VerificationRecordTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VerificationRecord>(
      where: where?.call(VerificationRecord.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VerificationRecord] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VerificationRecordTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VerificationRecord>(
      where: where(VerificationRecord.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
