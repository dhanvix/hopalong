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

/// Groups a rider's simultaneous ride requests to one or more drivers.
abstract class RideRequestBatch
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideRequestBatch._({
    this.id,
    required this.riderUserId,
    required this.fromStop,
    required this.toStop,
    required this.preferredMinutes,
    String? status,
    this.confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'open',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideRequestBatch({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    String? status,
    int? confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideRequestBatchImpl;

  factory RideRequestBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequestBatch(
      id: jsonSerialization['id'] as int?,
      riderUserId: jsonSerialization['riderUserId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      preferredMinutes: jsonSerialization['preferredMinutes'] as int,
      status: jsonSerialization['status'] as String?,
      confirmedRequestId: jsonSerialization['confirmedRequestId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RideRequestBatchTable();

  static const db = RideRequestBatchRepository._();

  @override
  int? id;

  /// Rider user id.
  int riderUserId;

  /// Requested pickup stop.
  String fromStop;

  /// Requested drop stop.
  String toStop;

  /// Preferred pickup time in minutes from midnight.
  int preferredMinutes;

  /// Batch status: 'open', 'confirmed', or 'cancelled'.
  String status;

  /// Winning RideRequest id once confirmed.
  int? confirmedRequestId;

  /// Created timestamp.
  DateTime createdAt;

  /// Last updated timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideRequestBatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideRequestBatch copyWith({
    int? id,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    String? status,
    int? confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequestBatch',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'status': status,
      if (confirmedRequestId != null) 'confirmedRequestId': confirmedRequestId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequestBatch',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'status': status,
      if (confirmedRequestId != null) 'confirmedRequestId': confirmedRequestId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideRequestBatchInclude include() {
    return RideRequestBatchInclude._();
  }

  static RideRequestBatchIncludeList includeList({
    _is.WhereExpressionBuilder<RideRequestBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    RideRequestBatchInclude? include,
  }) {
    return RideRequestBatchIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestBatchImpl extends RideRequestBatch {
  _RideRequestBatchImpl({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    String? status,
    int? confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         riderUserId: riderUserId,
         fromStop: fromStop,
         toStop: toStop,
         preferredMinutes: preferredMinutes,
         status: status,
         confirmedRequestId: confirmedRequestId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideRequestBatch]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideRequestBatch copyWith({
    Object? id = _Undefined,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    String? status,
    Object? confirmedRequestId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideRequestBatch(
      id: id is int? ? id : this.id,
      riderUserId: riderUserId ?? this.riderUserId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      preferredMinutes: preferredMinutes ?? this.preferredMinutes,
      status: status ?? this.status,
      confirmedRequestId: confirmedRequestId is int?
          ? confirmedRequestId
          : this.confirmedRequestId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideRequestBatchUpdateTable
    extends _is.UpdateTable<RideRequestBatchTable> {
  RideRequestBatchUpdateTable(super.table);

  _is.ColumnValue<int, int> riderUserId(int value) => _is.ColumnValue(
    table.riderUserId,
    value,
  );

  _is.ColumnValue<String, String> fromStop(String value) => _is.ColumnValue(
    table.fromStop,
    value,
  );

  _is.ColumnValue<String, String> toStop(String value) => _is.ColumnValue(
    table.toStop,
    value,
  );

  _is.ColumnValue<int, int> preferredMinutes(int value) => _is.ColumnValue(
    table.preferredMinutes,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> confirmedRequestId(int? value) => _is.ColumnValue(
    table.confirmedRequestId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RideRequestBatchTable extends _is.Table<int?> {
  RideRequestBatchTable({super.tableRelation})
    : super(tableName: 'ride_request_batch') {
    updateTable = RideRequestBatchUpdateTable(this);
    riderUserId = _is.ColumnInt(
      'riderUserId',
      this,
    );
    fromStop = _is.ColumnString(
      'fromStop',
      this,
    );
    toStop = _is.ColumnString(
      'toStop',
      this,
    );
    preferredMinutes = _is.ColumnInt(
      'preferredMinutes',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    confirmedRequestId = _is.ColumnInt(
      'confirmedRequestId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideRequestBatchUpdateTable updateTable;

  /// Rider user id.
  late final _is.ColumnInt riderUserId;

  /// Requested pickup stop.
  late final _is.ColumnString fromStop;

  /// Requested drop stop.
  late final _is.ColumnString toStop;

  /// Preferred pickup time in minutes from midnight.
  late final _is.ColumnInt preferredMinutes;

  /// Batch status: 'open', 'confirmed', or 'cancelled'.
  late final _is.ColumnString status;

  /// Winning RideRequest id once confirmed.
  late final _is.ColumnInt confirmedRequestId;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last updated timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    riderUserId,
    fromStop,
    toStop,
    preferredMinutes,
    status,
    confirmedRequestId,
    createdAt,
    updatedAt,
  ];
}

class RideRequestBatchInclude extends _is.IncludeObject {
  RideRequestBatchInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideRequestBatch.t;
}

class RideRequestBatchIncludeList extends _is.IncludeList {
  RideRequestBatchIncludeList._({
    _is.WhereExpressionBuilder<RideRequestBatchTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideRequestBatch.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideRequestBatch.t;
}

class RideRequestBatchRepository {
  const RideRequestBatchRepository._();

  /// Returns a list of [RideRequestBatch]s matching the given query parameters.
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
  Future<List<RideRequestBatch>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideRequestBatch>(
      where: where?.call(RideRequestBatch.t),
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideRequestBatch]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideRequestBatch.t`.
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
  _ida.Stream<List<RideRequestBatch>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestBatchTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideRequestBatch>(
      where: where?.call(RideRequestBatch.t),
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideRequestBatch] matching the given query parameters.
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
  Future<RideRequestBatch?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestBatchTable>? where,
    int? offset,
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideRequestBatch>(
      where: where?.call(RideRequestBatch.t),
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideRequestBatch] by its [id] or null if no such row exists.
  Future<RideRequestBatch?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideRequestBatch>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideRequestBatch]s in the list and returns the inserted rows.
  ///
  /// The returned [RideRequestBatch]s will have their `id` fields set.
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
  Future<List<RideRequestBatch>> insert(
    _is.DatabaseSession session,
    List<RideRequestBatch> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideRequestBatch>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideRequestBatch] and returns the inserted row.
  ///
  /// The returned [RideRequestBatch] will have its `id` field set.
  Future<RideRequestBatch> insertRow(
    _is.DatabaseSession session,
    RideRequestBatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideRequestBatch>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideRequestBatch]s in the list and returns the resulting rows.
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
  /// The returned [RideRequestBatch]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequestBatch>> upsert(
    _is.DatabaseSession session,
    List<RideRequestBatch> rows, {
    required _is.ColumnSelections<RideRequestBatchTable> conflictColumns,
    _is.ColumnSelections<RideRequestBatchTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestBatchTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideRequestBatch>(
      rows,
      conflictColumns: conflictColumns(RideRequestBatch.t),
      updateColumns: updateColumns?.call(RideRequestBatch.t),
      updateWhere: updateWhere?.call(RideRequestBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideRequestBatch] and returns the resulting row.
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
  /// The returned [RideRequestBatch] will have its `id` field set.
  Future<RideRequestBatch?> upsertRow(
    _is.DatabaseSession session,
    RideRequestBatch row, {
    required _is.ColumnSelections<RideRequestBatchTable> conflictColumns,
    _is.ColumnSelections<RideRequestBatchTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestBatchTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideRequestBatch>(
      row,
      conflictColumns: conflictColumns(RideRequestBatch.t),
      updateColumns: updateColumns?.call(RideRequestBatch.t),
      updateWhere: updateWhere?.call(RideRequestBatch.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequestBatch]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequestBatch>> update(
    _is.DatabaseSession session,
    List<RideRequestBatch> rows, {
    _is.ColumnSelections<RideRequestBatchTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideRequestBatch>(
      rows,
      columns: columns?.call(RideRequestBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideRequestBatch]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideRequestBatch> updateRow(
    _is.DatabaseSession session,
    RideRequestBatch row, {
    _is.ColumnSelections<RideRequestBatchTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideRequestBatch>(
      row,
      columns: columns?.call(RideRequestBatch.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideRequestBatch] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideRequestBatch?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideRequestBatchUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideRequestBatch>(
      id,
      columnValues: columnValues(RideRequestBatch.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequestBatch]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequestBatch>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideRequestBatchUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RideRequestBatchTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideRequestBatch>(
      columnValues: columnValues(RideRequestBatch.t.updateTable),
      where: where(RideRequestBatch.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideRequestBatch]s in the list and returns the deleted rows.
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
  Future<List<RideRequestBatch>> delete(
    _is.DatabaseSession session,
    List<RideRequestBatch> rows, {
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideRequestBatch>(
      rows,
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideRequestBatch].
  Future<RideRequestBatch> deleteRow(
    _is.DatabaseSession session,
    RideRequestBatch row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideRequestBatch>(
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
  Future<List<RideRequestBatch>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestBatchTable> where,
    _is.OrderByBuilder<RideRequestBatchTable>? orderBy,
    _is.OrderByListBuilder<RideRequestBatchTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideRequestBatch>(
      where: where(RideRequestBatch.t),
      orderBy: orderBy?.call(RideRequestBatch.t),
      orderByList: orderByList?.call(RideRequestBatch.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestBatchTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideRequestBatch>(
      where: where?.call(RideRequestBatch.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideRequestBatch] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestBatchTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideRequestBatch>(
      where: where(RideRequestBatch.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
