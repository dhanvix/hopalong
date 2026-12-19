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

/// Temporary in-trip chat message cleared permanently upon drop-off.
abstract class TripChatMessage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TripChatMessage._({
    this.id,
    required this.tripId,
    required this.senderUserId,
    required this.senderRole,
    required this.body,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TripChatMessage({
    int? id,
    required int tripId,
    required int senderUserId,
    required String senderRole,
    required String body,
    DateTime? createdAt,
  }) = _TripChatMessageImpl;

  factory TripChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripChatMessage(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int,
      senderUserId: jsonSerialization['senderUserId'] as int,
      senderRole: jsonSerialization['senderRole'] as String,
      body: jsonSerialization['body'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = TripChatMessageTable();

  static const db = TripChatMessageRepository._();

  @override
  int? id;

  /// Linked TripSession id.
  int tripId;

  /// Sender user id.
  int senderUserId;

  /// Sender role: 'rider' or 'driver'.
  String senderRole;

  /// Short message text (max 400 chars).
  String body;

  /// Sent timestamp.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TripChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TripChatMessage copyWith({
    int? id,
    int? tripId,
    int? senderUserId,
    String? senderRole,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripChatMessage',
      if (id != null) 'id': id,
      'tripId': tripId,
      'senderUserId': senderUserId,
      'senderRole': senderRole,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripChatMessage',
      if (id != null) 'id': id,
      'tripId': tripId,
      'senderUserId': senderUserId,
      'senderRole': senderRole,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  static TripChatMessageInclude include() {
    return TripChatMessageInclude._();
  }

  static TripChatMessageIncludeList includeList({
    _is.WhereExpressionBuilder<TripChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    TripChatMessageInclude? include,
  }) {
    return TripChatMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripChatMessageImpl extends TripChatMessage {
  _TripChatMessageImpl({
    int? id,
    required int tripId,
    required int senderUserId,
    required String senderRole,
    required String body,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tripId: tripId,
         senderUserId: senderUserId,
         senderRole: senderRole,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TripChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TripChatMessage copyWith({
    Object? id = _Undefined,
    int? tripId,
    int? senderUserId,
    String? senderRole,
    String? body,
    DateTime? createdAt,
  }) {
    return TripChatMessage(
      id: id is int? ? id : this.id,
      tripId: tripId ?? this.tripId,
      senderUserId: senderUserId ?? this.senderUserId,
      senderRole: senderRole ?? this.senderRole,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TripChatMessageUpdateTable extends _is.UpdateTable<TripChatMessageTable> {
  TripChatMessageUpdateTable(super.table);

  _is.ColumnValue<int, int> tripId(int value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<int, int> senderUserId(int value) => _is.ColumnValue(
    table.senderUserId,
    value,
  );

  _is.ColumnValue<String, String> senderRole(String value) => _is.ColumnValue(
    table.senderRole,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TripChatMessageTable extends _is.Table<int?> {
  TripChatMessageTable({super.tableRelation})
    : super(tableName: 'trip_chat_message') {
    updateTable = TripChatMessageUpdateTable(this);
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    senderUserId = _is.ColumnInt(
      'senderUserId',
      this,
    );
    senderRole = _is.ColumnString(
      'senderRole',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final TripChatMessageUpdateTable updateTable;

  /// Linked TripSession id.
  late final _is.ColumnInt tripId;

  /// Sender user id.
  late final _is.ColumnInt senderUserId;

  /// Sender role: 'rider' or 'driver'.
  late final _is.ColumnString senderRole;

  /// Short message text (max 400 chars).
  late final _is.ColumnString body;

  /// Sent timestamp.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    tripId,
    senderUserId,
    senderRole,
    body,
    createdAt,
  ];
}

class TripChatMessageInclude extends _is.IncludeObject {
  TripChatMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TripChatMessage.t;
}

class TripChatMessageIncludeList extends _is.IncludeList {
  TripChatMessageIncludeList._({
    _is.WhereExpressionBuilder<TripChatMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TripChatMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TripChatMessage.t;
}

class TripChatMessageRepository {
  const TripChatMessageRepository._();

  /// Returns a list of [TripChatMessage]s matching the given query parameters.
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
  Future<List<TripChatMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TripChatMessage>(
      where: where?.call(TripChatMessage.t),
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TripChatMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TripChatMessage.t`.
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
  _ida.Stream<List<TripChatMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripChatMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TripChatMessage>(
      where: where?.call(TripChatMessage.t),
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TripChatMessage] matching the given query parameters.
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
  Future<TripChatMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripChatMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TripChatMessage>(
      where: where?.call(TripChatMessage.t),
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TripChatMessage] by its [id] or null if no such row exists.
  Future<TripChatMessage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TripChatMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TripChatMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [TripChatMessage]s will have their `id` fields set.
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
  Future<List<TripChatMessage>> insert(
    _is.DatabaseSession session,
    List<TripChatMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TripChatMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TripChatMessage] and returns the inserted row.
  ///
  /// The returned [TripChatMessage] will have its `id` field set.
  Future<TripChatMessage> insertRow(
    _is.DatabaseSession session,
    TripChatMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TripChatMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TripChatMessage]s in the list and returns the resulting rows.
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
  /// The returned [TripChatMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripChatMessage>> upsert(
    _is.DatabaseSession session,
    List<TripChatMessage> rows, {
    required _is.ColumnSelections<TripChatMessageTable> conflictColumns,
    _is.ColumnSelections<TripChatMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<TripChatMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TripChatMessage>(
      rows,
      conflictColumns: conflictColumns(TripChatMessage.t),
      updateColumns: updateColumns?.call(TripChatMessage.t),
      updateWhere: updateWhere?.call(TripChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TripChatMessage] and returns the resulting row.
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
  /// The returned [TripChatMessage] will have its `id` field set.
  Future<TripChatMessage?> upsertRow(
    _is.DatabaseSession session,
    TripChatMessage row, {
    required _is.ColumnSelections<TripChatMessageTable> conflictColumns,
    _is.ColumnSelections<TripChatMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<TripChatMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TripChatMessage>(
      row,
      conflictColumns: conflictColumns(TripChatMessage.t),
      updateColumns: updateColumns?.call(TripChatMessage.t),
      updateWhere: updateWhere?.call(TripChatMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [TripChatMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripChatMessage>> update(
    _is.DatabaseSession session,
    List<TripChatMessage> rows, {
    _is.ColumnSelections<TripChatMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TripChatMessage>(
      rows,
      columns: columns?.call(TripChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TripChatMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TripChatMessage> updateRow(
    _is.DatabaseSession session,
    TripChatMessage row, {
    _is.ColumnSelections<TripChatMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TripChatMessage>(
      row,
      columns: columns?.call(TripChatMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TripChatMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TripChatMessage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TripChatMessageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TripChatMessage>(
      id,
      columnValues: columnValues(TripChatMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TripChatMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripChatMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TripChatMessageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TripChatMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TripChatMessage>(
      columnValues: columnValues(TripChatMessage.t.updateTable),
      where: where(TripChatMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TripChatMessage]s in the list and returns the deleted rows.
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
  Future<List<TripChatMessage>> delete(
    _is.DatabaseSession session,
    List<TripChatMessage> rows, {
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TripChatMessage>(
      rows,
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TripChatMessage].
  Future<TripChatMessage> deleteRow(
    _is.DatabaseSession session,
    TripChatMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TripChatMessage>(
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
  Future<List<TripChatMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripChatMessageTable> where,
    _is.OrderByBuilder<TripChatMessageTable>? orderBy,
    _is.OrderByListBuilder<TripChatMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TripChatMessage>(
      where: where(TripChatMessage.t),
      orderBy: orderBy?.call(TripChatMessage.t),
      orderByList: orderByList?.call(TripChatMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripChatMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TripChatMessage>(
      where: where?.call(TripChatMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TripChatMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripChatMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TripChatMessage>(
      where: where(TripChatMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
