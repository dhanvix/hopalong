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

/// Tracks a rider holding a seat over a slice of segments on an OfferedRoute.
abstract class RelaySeatHold
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RelaySeatHold._({
    this.id,
    required this.routeId,
    required this.riderUserId,
    required this.fromStop,
    required this.toStop,
    required this.startSegmentIndex,
    required this.endSegmentIndex,
    String? status,
    this.labelNote,
  }) : status = status ?? 'active';

  factory RelaySeatHold({
    int? id,
    required int routeId,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int startSegmentIndex,
    required int endSegmentIndex,
    String? status,
    String? labelNote,
  }) = _RelaySeatHoldImpl;

  factory RelaySeatHold.fromJson(Map<String, dynamic> jsonSerialization) {
    return RelaySeatHold(
      id: jsonSerialization['id'] as int?,
      routeId: jsonSerialization['routeId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      startSegmentIndex: jsonSerialization['startSegmentIndex'] as int,
      endSegmentIndex: jsonSerialization['endSegmentIndex'] as int,
      status: jsonSerialization['status'] as String?,
      labelNote: jsonSerialization['labelNote'] as String?,
    );
  }

  static final t = RelaySeatHoldTable();

  static const db = RelaySeatHoldRepository._();

  @override
  int? id;

  /// Linked OfferedRoute id.
  int routeId;

  /// Rider holding the seat slice.
  int riderUserId;

  /// Boarding stop name.
  String fromStop;

  /// Drop stop name.
  String toStop;

  /// First held segment index (inclusive).
  int startSegmentIndex;

  /// Last held segment index (inclusive).
  int endSegmentIndex;

  /// Status: 'confirmed_seed', 'active', or 'cancelled'.
  String status;

  /// Optional short note for UI timelines.
  String? labelNote;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RelaySeatHold]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RelaySeatHold copyWith({
    int? id,
    int? routeId,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? startSegmentIndex,
    int? endSegmentIndex,
    String? status,
    String? labelNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RelaySeatHold',
      if (id != null) 'id': id,
      'routeId': routeId,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'status': status,
      if (labelNote != null) 'labelNote': labelNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RelaySeatHold',
      if (id != null) 'id': id,
      'routeId': routeId,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'status': status,
      if (labelNote != null) 'labelNote': labelNote,
    };
  }

  static RelaySeatHoldInclude include() {
    return RelaySeatHoldInclude._();
  }

  static RelaySeatHoldIncludeList includeList({
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    RelaySeatHoldInclude? include,
  }) {
    return RelaySeatHoldIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RelaySeatHoldImpl extends RelaySeatHold {
  _RelaySeatHoldImpl({
    int? id,
    required int routeId,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int startSegmentIndex,
    required int endSegmentIndex,
    String? status,
    String? labelNote,
  }) : super._(
         id: id,
         routeId: routeId,
         riderUserId: riderUserId,
         fromStop: fromStop,
         toStop: toStop,
         startSegmentIndex: startSegmentIndex,
         endSegmentIndex: endSegmentIndex,
         status: status,
         labelNote: labelNote,
       );

  /// Returns a shallow copy of this [RelaySeatHold]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RelaySeatHold copyWith({
    Object? id = _Undefined,
    int? routeId,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? startSegmentIndex,
    int? endSegmentIndex,
    String? status,
    Object? labelNote = _Undefined,
  }) {
    return RelaySeatHold(
      id: id is int? ? id : this.id,
      routeId: routeId ?? this.routeId,
      riderUserId: riderUserId ?? this.riderUserId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      startSegmentIndex: startSegmentIndex ?? this.startSegmentIndex,
      endSegmentIndex: endSegmentIndex ?? this.endSegmentIndex,
      status: status ?? this.status,
      labelNote: labelNote is String? ? labelNote : this.labelNote,
    );
  }
}

class RelaySeatHoldUpdateTable extends _is.UpdateTable<RelaySeatHoldTable> {
  RelaySeatHoldUpdateTable(super.table);

  _is.ColumnValue<int, int> routeId(int value) => _is.ColumnValue(
    table.routeId,
    value,
  );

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

  _is.ColumnValue<int, int> startSegmentIndex(int value) => _is.ColumnValue(
    table.startSegmentIndex,
    value,
  );

  _is.ColumnValue<int, int> endSegmentIndex(int value) => _is.ColumnValue(
    table.endSegmentIndex,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> labelNote(String? value) => _is.ColumnValue(
    table.labelNote,
    value,
  );
}

class RelaySeatHoldTable extends _is.Table<int?> {
  RelaySeatHoldTable({super.tableRelation})
    : super(tableName: 'relay_seat_hold') {
    updateTable = RelaySeatHoldUpdateTable(this);
    routeId = _is.ColumnInt(
      'routeId',
      this,
    );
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
    startSegmentIndex = _is.ColumnInt(
      'startSegmentIndex',
      this,
    );
    endSegmentIndex = _is.ColumnInt(
      'endSegmentIndex',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    labelNote = _is.ColumnString(
      'labelNote',
      this,
    );
  }

  late final RelaySeatHoldUpdateTable updateTable;

  /// Linked OfferedRoute id.
  late final _is.ColumnInt routeId;

  /// Rider holding the seat slice.
  late final _is.ColumnInt riderUserId;

  /// Boarding stop name.
  late final _is.ColumnString fromStop;

  /// Drop stop name.
  late final _is.ColumnString toStop;

  /// First held segment index (inclusive).
  late final _is.ColumnInt startSegmentIndex;

  /// Last held segment index (inclusive).
  late final _is.ColumnInt endSegmentIndex;

  /// Status: 'confirmed_seed', 'active', or 'cancelled'.
  late final _is.ColumnString status;

  /// Optional short note for UI timelines.
  late final _is.ColumnString labelNote;

  @override
  List<_is.Column> get columns => [
    id,
    routeId,
    riderUserId,
    fromStop,
    toStop,
    startSegmentIndex,
    endSegmentIndex,
    status,
    labelNote,
  ];
}

class RelaySeatHoldInclude extends _is.IncludeObject {
  RelaySeatHoldInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RelaySeatHold.t;
}

class RelaySeatHoldIncludeList extends _is.IncludeList {
  RelaySeatHoldIncludeList._({
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RelaySeatHold.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RelaySeatHold.t;
}

class RelaySeatHoldRepository {
  const RelaySeatHoldRepository._();

  /// Returns a list of [RelaySeatHold]s matching the given query parameters.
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
  Future<List<RelaySeatHold>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RelaySeatHold>(
      where: where?.call(RelaySeatHold.t),
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RelaySeatHold]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RelaySeatHold.t`.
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
  _ida.Stream<List<RelaySeatHold>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RelaySeatHold>(
      where: where?.call(RelaySeatHold.t),
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RelaySeatHold] matching the given query parameters.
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
  Future<RelaySeatHold?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? where,
    int? offset,
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RelaySeatHold>(
      where: where?.call(RelaySeatHold.t),
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RelaySeatHold] by its [id] or null if no such row exists.
  Future<RelaySeatHold?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RelaySeatHold>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RelaySeatHold]s in the list and returns the inserted rows.
  ///
  /// The returned [RelaySeatHold]s will have their `id` fields set.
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
  Future<List<RelaySeatHold>> insert(
    _is.DatabaseSession session,
    List<RelaySeatHold> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RelaySeatHold>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RelaySeatHold] and returns the inserted row.
  ///
  /// The returned [RelaySeatHold] will have its `id` field set.
  Future<RelaySeatHold> insertRow(
    _is.DatabaseSession session,
    RelaySeatHold row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RelaySeatHold>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RelaySeatHold]s in the list and returns the resulting rows.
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
  /// The returned [RelaySeatHold]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RelaySeatHold>> upsert(
    _is.DatabaseSession session,
    List<RelaySeatHold> rows, {
    required _is.ColumnSelections<RelaySeatHoldTable> conflictColumns,
    _is.ColumnSelections<RelaySeatHoldTable>? updateColumns,
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RelaySeatHold>(
      rows,
      conflictColumns: conflictColumns(RelaySeatHold.t),
      updateColumns: updateColumns?.call(RelaySeatHold.t),
      updateWhere: updateWhere?.call(RelaySeatHold.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RelaySeatHold] and returns the resulting row.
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
  /// The returned [RelaySeatHold] will have its `id` field set.
  Future<RelaySeatHold?> upsertRow(
    _is.DatabaseSession session,
    RelaySeatHold row, {
    required _is.ColumnSelections<RelaySeatHoldTable> conflictColumns,
    _is.ColumnSelections<RelaySeatHoldTable>? updateColumns,
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RelaySeatHold>(
      row,
      conflictColumns: conflictColumns(RelaySeatHold.t),
      updateColumns: updateColumns?.call(RelaySeatHold.t),
      updateWhere: updateWhere?.call(RelaySeatHold.t),
      transaction: transaction,
    );
  }

  /// Updates all [RelaySeatHold]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RelaySeatHold>> update(
    _is.DatabaseSession session,
    List<RelaySeatHold> rows, {
    _is.ColumnSelections<RelaySeatHoldTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RelaySeatHold>(
      rows,
      columns: columns?.call(RelaySeatHold.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RelaySeatHold]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RelaySeatHold> updateRow(
    _is.DatabaseSession session,
    RelaySeatHold row, {
    _is.ColumnSelections<RelaySeatHoldTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RelaySeatHold>(
      row,
      columns: columns?.call(RelaySeatHold.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RelaySeatHold] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RelaySeatHold?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RelaySeatHoldUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RelaySeatHold>(
      id,
      columnValues: columnValues(RelaySeatHold.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RelaySeatHold]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RelaySeatHold>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RelaySeatHoldUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RelaySeatHoldTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RelaySeatHold>(
      columnValues: columnValues(RelaySeatHold.t.updateTable),
      where: where(RelaySeatHold.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RelaySeatHold]s in the list and returns the deleted rows.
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
  Future<List<RelaySeatHold>> delete(
    _is.DatabaseSession session,
    List<RelaySeatHold> rows, {
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RelaySeatHold>(
      rows,
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RelaySeatHold].
  Future<RelaySeatHold> deleteRow(
    _is.DatabaseSession session,
    RelaySeatHold row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RelaySeatHold>(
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
  Future<List<RelaySeatHold>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RelaySeatHoldTable> where,
    _is.OrderByBuilder<RelaySeatHoldTable>? orderBy,
    _is.OrderByListBuilder<RelaySeatHoldTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RelaySeatHold>(
      where: where(RelaySeatHold.t),
      orderBy: orderBy?.call(RelaySeatHold.t),
      orderByList: orderByList?.call(RelaySeatHold.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RelaySeatHoldTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RelaySeatHold>(
      where: where?.call(RelaySeatHold.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RelaySeatHold] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RelaySeatHoldTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RelaySeatHold>(
      where: where(RelaySeatHold.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
