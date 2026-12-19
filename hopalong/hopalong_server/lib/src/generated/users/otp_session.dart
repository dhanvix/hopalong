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

/// Short-lived OTP session for demo phone/email verification.
abstract class OtpSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isUsed: jsonSerialization['isUsed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isUsed']),
    );
  }

  static final t = OtpSessionTable();

  static const db = OtpSessionRepository._();

  @override
  int? id;

  /// Phone number or email address being verified.
  String identifier;

  /// 6-digit OTP code.
  String otpCode;

  /// Expiry time (5 minutes from creation).
  DateTime expiresAt;

  /// Whether this OTP has already been consumed.
  bool isUsed;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OtpSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static OtpSessionInclude include() {
    return OtpSessionInclude._();
  }

  static OtpSessionIncludeList includeList({
    _is.WhereExpressionBuilder<OtpSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    OtpSessionInclude? include,
  }) {
    return OtpSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class OtpSessionUpdateTable extends _is.UpdateTable<OtpSessionTable> {
  OtpSessionUpdateTable(super.table);

  _is.ColumnValue<String, String> identifier(String value) => _is.ColumnValue(
    table.identifier,
    value,
  );

  _is.ColumnValue<String, String> otpCode(String value) => _is.ColumnValue(
    table.otpCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<bool, bool> isUsed(bool value) => _is.ColumnValue(
    table.isUsed,
    value,
  );
}

class OtpSessionTable extends _is.Table<int?> {
  OtpSessionTable({super.tableRelation}) : super(tableName: 'otp_session') {
    updateTable = OtpSessionUpdateTable(this);
    identifier = _is.ColumnString(
      'identifier',
      this,
    );
    otpCode = _is.ColumnString(
      'otpCode',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    isUsed = _is.ColumnBool(
      'isUsed',
      this,
      hasDefault: true,
    );
  }

  late final OtpSessionUpdateTable updateTable;

  /// Phone number or email address being verified.
  late final _is.ColumnString identifier;

  /// 6-digit OTP code.
  late final _is.ColumnString otpCode;

  /// Expiry time (5 minutes from creation).
  late final _is.ColumnDateTime expiresAt;

  /// Whether this OTP has already been consumed.
  late final _is.ColumnBool isUsed;

  @override
  List<_is.Column> get columns => [
    id,
    identifier,
    otpCode,
    expiresAt,
    isUsed,
  ];
}

class OtpSessionInclude extends _is.IncludeObject {
  OtpSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OtpSession.t;
}

class OtpSessionIncludeList extends _is.IncludeList {
  OtpSessionIncludeList._({
    _is.WhereExpressionBuilder<OtpSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OtpSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OtpSession.t;
}

class OtpSessionRepository {
  const OtpSessionRepository._();

  /// Returns a list of [OtpSession]s matching the given query parameters.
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
  Future<List<OtpSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OtpSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OtpSession>(
      where: where?.call(OtpSession.t),
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OtpSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OtpSession.t`.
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
  _ida.Stream<List<OtpSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OtpSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OtpSession>(
      where: where?.call(OtpSession.t),
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OtpSession] matching the given query parameters.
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
  Future<OtpSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OtpSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OtpSession>(
      where: where?.call(OtpSession.t),
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OtpSession] by its [id] or null if no such row exists.
  Future<OtpSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OtpSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OtpSession]s in the list and returns the inserted rows.
  ///
  /// The returned [OtpSession]s will have their `id` fields set.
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
  Future<List<OtpSession>> insert(
    _is.DatabaseSession session,
    List<OtpSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OtpSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OtpSession] and returns the inserted row.
  ///
  /// The returned [OtpSession] will have its `id` field set.
  Future<OtpSession> insertRow(
    _is.DatabaseSession session,
    OtpSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OtpSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OtpSession]s in the list and returns the resulting rows.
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
  /// The returned [OtpSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OtpSession>> upsert(
    _is.DatabaseSession session,
    List<OtpSession> rows, {
    required _is.ColumnSelections<OtpSessionTable> conflictColumns,
    _is.ColumnSelections<OtpSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<OtpSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OtpSession>(
      rows,
      conflictColumns: conflictColumns(OtpSession.t),
      updateColumns: updateColumns?.call(OtpSession.t),
      updateWhere: updateWhere?.call(OtpSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OtpSession] and returns the resulting row.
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
  /// The returned [OtpSession] will have its `id` field set.
  Future<OtpSession?> upsertRow(
    _is.DatabaseSession session,
    OtpSession row, {
    required _is.ColumnSelections<OtpSessionTable> conflictColumns,
    _is.ColumnSelections<OtpSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<OtpSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OtpSession>(
      row,
      conflictColumns: conflictColumns(OtpSession.t),
      updateColumns: updateColumns?.call(OtpSession.t),
      updateWhere: updateWhere?.call(OtpSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [OtpSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OtpSession>> update(
    _is.DatabaseSession session,
    List<OtpSession> rows, {
    _is.ColumnSelections<OtpSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OtpSession>(
      rows,
      columns: columns?.call(OtpSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OtpSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OtpSession> updateRow(
    _is.DatabaseSession session,
    OtpSession row, {
    _is.ColumnSelections<OtpSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OtpSession>(
      row,
      columns: columns?.call(OtpSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OtpSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OtpSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OtpSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OtpSession>(
      id,
      columnValues: columnValues(OtpSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OtpSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OtpSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OtpSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OtpSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OtpSession>(
      columnValues: columnValues(OtpSession.t.updateTable),
      where: where(OtpSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OtpSession]s in the list and returns the deleted rows.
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
  Future<List<OtpSession>> delete(
    _is.DatabaseSession session,
    List<OtpSession> rows, {
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OtpSession>(
      rows,
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OtpSession].
  Future<OtpSession> deleteRow(
    _is.DatabaseSession session,
    OtpSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OtpSession>(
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
  Future<List<OtpSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OtpSessionTable> where,
    _is.OrderByBuilder<OtpSessionTable>? orderBy,
    _is.OrderByListBuilder<OtpSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OtpSession>(
      where: where(OtpSession.t),
      orderBy: orderBy?.call(OtpSession.t),
      orderByList: orderByList?.call(OtpSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OtpSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OtpSession>(
      where: where?.call(OtpSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OtpSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OtpSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OtpSession>(
      where: where(OtpSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
