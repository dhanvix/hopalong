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

/// Tracks redeemed referral codes so bonus points are awarded once per user.
abstract class ReferralRedemption
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ReferralRedemption._({
    this.id,
    required this.referrerUserId,
    required this.referredUserId,
    required this.circleId,
    required this.codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) : bonusPoints = bonusPoints ?? 50,
       createdAt = createdAt ?? DateTime.now();

  factory ReferralRedemption({
    int? id,
    required int referrerUserId,
    required int referredUserId,
    required int circleId,
    required String codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) = _ReferralRedemptionImpl;

  factory ReferralRedemption.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReferralRedemption(
      id: jsonSerialization['id'] as int?,
      referrerUserId: jsonSerialization['referrerUserId'] as int,
      referredUserId: jsonSerialization['referredUserId'] as int,
      circleId: jsonSerialization['circleId'] as int,
      codeUsed: jsonSerialization['codeUsed'] as String,
      bonusPoints: jsonSerialization['bonusPoints'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ReferralRedemptionTable();

  static const db = ReferralRedemptionRepository._();

  @override
  int? id;

  /// User who owns the referral code.
  int referrerUserId;

  /// User who redeemed the code.
  int referredUserId;

  /// Linked circle id.
  int circleId;

  /// Code redeemed.
  String codeUsed;

  /// Points awarded to each user.
  int bonusPoints;

  /// Created timestamp.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ReferralRedemption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReferralRedemption copyWith({
    int? id,
    int? referrerUserId,
    int? referredUserId,
    int? circleId,
    String? codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReferralRedemption',
      if (id != null) 'id': id,
      'referrerUserId': referrerUserId,
      'referredUserId': referredUserId,
      'circleId': circleId,
      'codeUsed': codeUsed,
      'bonusPoints': bonusPoints,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReferralRedemption',
      if (id != null) 'id': id,
      'referrerUserId': referrerUserId,
      'referredUserId': referredUserId,
      'circleId': circleId,
      'codeUsed': codeUsed,
      'bonusPoints': bonusPoints,
      'createdAt': createdAt.toJson(),
    };
  }

  static ReferralRedemptionInclude include() {
    return ReferralRedemptionInclude._();
  }

  static ReferralRedemptionIncludeList includeList({
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    ReferralRedemptionInclude? include,
  }) {
    return ReferralRedemptionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReferralRedemptionImpl extends ReferralRedemption {
  _ReferralRedemptionImpl({
    int? id,
    required int referrerUserId,
    required int referredUserId,
    required int circleId,
    required String codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) : super._(
         id: id,
         referrerUserId: referrerUserId,
         referredUserId: referredUserId,
         circleId: circleId,
         codeUsed: codeUsed,
         bonusPoints: bonusPoints,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReferralRedemption]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReferralRedemption copyWith({
    Object? id = _Undefined,
    int? referrerUserId,
    int? referredUserId,
    int? circleId,
    String? codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) {
    return ReferralRedemption(
      id: id is int? ? id : this.id,
      referrerUserId: referrerUserId ?? this.referrerUserId,
      referredUserId: referredUserId ?? this.referredUserId,
      circleId: circleId ?? this.circleId,
      codeUsed: codeUsed ?? this.codeUsed,
      bonusPoints: bonusPoints ?? this.bonusPoints,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ReferralRedemptionUpdateTable
    extends _is.UpdateTable<ReferralRedemptionTable> {
  ReferralRedemptionUpdateTable(super.table);

  _is.ColumnValue<int, int> referrerUserId(int value) => _is.ColumnValue(
    table.referrerUserId,
    value,
  );

  _is.ColumnValue<int, int> referredUserId(int value) => _is.ColumnValue(
    table.referredUserId,
    value,
  );

  _is.ColumnValue<int, int> circleId(int value) => _is.ColumnValue(
    table.circleId,
    value,
  );

  _is.ColumnValue<String, String> codeUsed(String value) => _is.ColumnValue(
    table.codeUsed,
    value,
  );

  _is.ColumnValue<int, int> bonusPoints(int value) => _is.ColumnValue(
    table.bonusPoints,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ReferralRedemptionTable extends _is.Table<int?> {
  ReferralRedemptionTable({super.tableRelation})
    : super(tableName: 'referral_redemption') {
    updateTable = ReferralRedemptionUpdateTable(this);
    referrerUserId = _is.ColumnInt(
      'referrerUserId',
      this,
    );
    referredUserId = _is.ColumnInt(
      'referredUserId',
      this,
    );
    circleId = _is.ColumnInt(
      'circleId',
      this,
    );
    codeUsed = _is.ColumnString(
      'codeUsed',
      this,
    );
    bonusPoints = _is.ColumnInt(
      'bonusPoints',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ReferralRedemptionUpdateTable updateTable;

  /// User who owns the referral code.
  late final _is.ColumnInt referrerUserId;

  /// User who redeemed the code.
  late final _is.ColumnInt referredUserId;

  /// Linked circle id.
  late final _is.ColumnInt circleId;

  /// Code redeemed.
  late final _is.ColumnString codeUsed;

  /// Points awarded to each user.
  late final _is.ColumnInt bonusPoints;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    referrerUserId,
    referredUserId,
    circleId,
    codeUsed,
    bonusPoints,
    createdAt,
  ];
}

class ReferralRedemptionInclude extends _is.IncludeObject {
  ReferralRedemptionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ReferralRedemption.t;
}

class ReferralRedemptionIncludeList extends _is.IncludeList {
  ReferralRedemptionIncludeList._({
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ReferralRedemption.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ReferralRedemption.t;
}

class ReferralRedemptionRepository {
  const ReferralRedemptionRepository._();

  /// Returns a list of [ReferralRedemption]s matching the given query parameters.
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
  Future<List<ReferralRedemption>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ReferralRedemption>(
      where: where?.call(ReferralRedemption.t),
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ReferralRedemption]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ReferralRedemption.t`.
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
  _ida.Stream<List<ReferralRedemption>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ReferralRedemption>(
      where: where?.call(ReferralRedemption.t),
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ReferralRedemption] matching the given query parameters.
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
  Future<ReferralRedemption?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? where,
    int? offset,
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ReferralRedemption>(
      where: where?.call(ReferralRedemption.t),
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ReferralRedemption] by its [id] or null if no such row exists.
  Future<ReferralRedemption?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ReferralRedemption>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ReferralRedemption]s in the list and returns the inserted rows.
  ///
  /// The returned [ReferralRedemption]s will have their `id` fields set.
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
  Future<List<ReferralRedemption>> insert(
    _is.DatabaseSession session,
    List<ReferralRedemption> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ReferralRedemption>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ReferralRedemption] and returns the inserted row.
  ///
  /// The returned [ReferralRedemption] will have its `id` field set.
  Future<ReferralRedemption> insertRow(
    _is.DatabaseSession session,
    ReferralRedemption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ReferralRedemption>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ReferralRedemption]s in the list and returns the resulting rows.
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
  /// The returned [ReferralRedemption]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReferralRedemption>> upsert(
    _is.DatabaseSession session,
    List<ReferralRedemption> rows, {
    required _is.ColumnSelections<ReferralRedemptionTable> conflictColumns,
    _is.ColumnSelections<ReferralRedemptionTable>? updateColumns,
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ReferralRedemption>(
      rows,
      conflictColumns: conflictColumns(ReferralRedemption.t),
      updateColumns: updateColumns?.call(ReferralRedemption.t),
      updateWhere: updateWhere?.call(ReferralRedemption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ReferralRedemption] and returns the resulting row.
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
  /// The returned [ReferralRedemption] will have its `id` field set.
  Future<ReferralRedemption?> upsertRow(
    _is.DatabaseSession session,
    ReferralRedemption row, {
    required _is.ColumnSelections<ReferralRedemptionTable> conflictColumns,
    _is.ColumnSelections<ReferralRedemptionTable>? updateColumns,
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ReferralRedemption>(
      row,
      conflictColumns: conflictColumns(ReferralRedemption.t),
      updateColumns: updateColumns?.call(ReferralRedemption.t),
      updateWhere: updateWhere?.call(ReferralRedemption.t),
      transaction: transaction,
    );
  }

  /// Updates all [ReferralRedemption]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReferralRedemption>> update(
    _is.DatabaseSession session,
    List<ReferralRedemption> rows, {
    _is.ColumnSelections<ReferralRedemptionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ReferralRedemption>(
      rows,
      columns: columns?.call(ReferralRedemption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ReferralRedemption]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ReferralRedemption> updateRow(
    _is.DatabaseSession session,
    ReferralRedemption row, {
    _is.ColumnSelections<ReferralRedemptionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ReferralRedemption>(
      row,
      columns: columns?.call(ReferralRedemption.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ReferralRedemption] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ReferralRedemption?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ReferralRedemptionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ReferralRedemption>(
      id,
      columnValues: columnValues(ReferralRedemption.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ReferralRedemption]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ReferralRedemption>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ReferralRedemptionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ReferralRedemptionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ReferralRedemption>(
      columnValues: columnValues(ReferralRedemption.t.updateTable),
      where: where(ReferralRedemption.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ReferralRedemption]s in the list and returns the deleted rows.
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
  Future<List<ReferralRedemption>> delete(
    _is.DatabaseSession session,
    List<ReferralRedemption> rows, {
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ReferralRedemption>(
      rows,
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ReferralRedemption].
  Future<ReferralRedemption> deleteRow(
    _is.DatabaseSession session,
    ReferralRedemption row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ReferralRedemption>(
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
  Future<List<ReferralRedemption>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReferralRedemptionTable> where,
    _is.OrderByBuilder<ReferralRedemptionTable>? orderBy,
    _is.OrderByListBuilder<ReferralRedemptionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ReferralRedemption>(
      where: where(ReferralRedemption.t),
      orderBy: orderBy?.call(ReferralRedemption.t),
      orderByList: orderByList?.call(ReferralRedemption.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ReferralRedemptionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ReferralRedemption>(
      where: where?.call(ReferralRedemption.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ReferralRedemption] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ReferralRedemptionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ReferralRedemption>(
      where: where(ReferralRedemption.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
