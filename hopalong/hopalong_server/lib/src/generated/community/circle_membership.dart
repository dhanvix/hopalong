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

/// Links an AppUser to a verified CommunityCircle with a unique referral code.
abstract class CircleMembership
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CircleMembership._({
    this.id,
    required this.circleId,
    required this.userId,
    String? roleLabel,
    required this.referralCode,
    DateTime? createdAt,
  }) : roleLabel = roleLabel ?? 'member',
       createdAt = createdAt ?? DateTime.now();

  factory CircleMembership({
    int? id,
    required int circleId,
    required int userId,
    String? roleLabel,
    required String referralCode,
    DateTime? createdAt,
  }) = _CircleMembershipImpl;

  factory CircleMembership.fromJson(Map<String, dynamic> jsonSerialization) {
    return CircleMembership(
      id: jsonSerialization['id'] as int?,
      circleId: jsonSerialization['circleId'] as int,
      userId: jsonSerialization['userId'] as int,
      roleLabel: jsonSerialization['roleLabel'] as String?,
      referralCode: jsonSerialization['referralCode'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CircleMembershipTable();

  static const db = CircleMembershipRepository._();

  @override
  int? id;

  /// Linked CommunityCircle id.
  int circleId;

  /// Linked AppUser id.
  int userId;

  /// Role label: 'member' or 'ambassador'.
  String roleLabel;

  /// Unique referral code for inviting peers.
  String referralCode;

  /// Created timestamp.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CircleMembership]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CircleMembership copyWith({
    int? id,
    int? circleId,
    int? userId,
    String? roleLabel,
    String? referralCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CircleMembership',
      if (id != null) 'id': id,
      'circleId': circleId,
      'userId': userId,
      'roleLabel': roleLabel,
      'referralCode': referralCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CircleMembership',
      if (id != null) 'id': id,
      'circleId': circleId,
      'userId': userId,
      'roleLabel': roleLabel,
      'referralCode': referralCode,
      'createdAt': createdAt.toJson(),
    };
  }

  static CircleMembershipInclude include() {
    return CircleMembershipInclude._();
  }

  static CircleMembershipIncludeList includeList({
    _is.WhereExpressionBuilder<CircleMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    CircleMembershipInclude? include,
  }) {
    return CircleMembershipIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CircleMembershipImpl extends CircleMembership {
  _CircleMembershipImpl({
    int? id,
    required int circleId,
    required int userId,
    String? roleLabel,
    required String referralCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         circleId: circleId,
         userId: userId,
         roleLabel: roleLabel,
         referralCode: referralCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CircleMembership]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CircleMembership copyWith({
    Object? id = _Undefined,
    int? circleId,
    int? userId,
    String? roleLabel,
    String? referralCode,
    DateTime? createdAt,
  }) {
    return CircleMembership(
      id: id is int? ? id : this.id,
      circleId: circleId ?? this.circleId,
      userId: userId ?? this.userId,
      roleLabel: roleLabel ?? this.roleLabel,
      referralCode: referralCode ?? this.referralCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CircleMembershipUpdateTable
    extends _is.UpdateTable<CircleMembershipTable> {
  CircleMembershipUpdateTable(super.table);

  _is.ColumnValue<int, int> circleId(int value) => _is.ColumnValue(
    table.circleId,
    value,
  );

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> roleLabel(String value) => _is.ColumnValue(
    table.roleLabel,
    value,
  );

  _is.ColumnValue<String, String> referralCode(String value) => _is.ColumnValue(
    table.referralCode,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CircleMembershipTable extends _is.Table<int?> {
  CircleMembershipTable({super.tableRelation})
    : super(tableName: 'circle_membership') {
    updateTable = CircleMembershipUpdateTable(this);
    circleId = _is.ColumnInt(
      'circleId',
      this,
    );
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    roleLabel = _is.ColumnString(
      'roleLabel',
      this,
      hasDefault: true,
    );
    referralCode = _is.ColumnString(
      'referralCode',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CircleMembershipUpdateTable updateTable;

  /// Linked CommunityCircle id.
  late final _is.ColumnInt circleId;

  /// Linked AppUser id.
  late final _is.ColumnInt userId;

  /// Role label: 'member' or 'ambassador'.
  late final _is.ColumnString roleLabel;

  /// Unique referral code for inviting peers.
  late final _is.ColumnString referralCode;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    circleId,
    userId,
    roleLabel,
    referralCode,
    createdAt,
  ];
}

class CircleMembershipInclude extends _is.IncludeObject {
  CircleMembershipInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CircleMembership.t;
}

class CircleMembershipIncludeList extends _is.IncludeList {
  CircleMembershipIncludeList._({
    _is.WhereExpressionBuilder<CircleMembershipTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CircleMembership.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CircleMembership.t;
}

class CircleMembershipRepository {
  const CircleMembershipRepository._();

  /// Returns a list of [CircleMembership]s matching the given query parameters.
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
  Future<List<CircleMembership>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CircleMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CircleMembership>(
      where: where?.call(CircleMembership.t),
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CircleMembership]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CircleMembership.t`.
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
  _ida.Stream<List<CircleMembership>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CircleMembershipTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CircleMembership>(
      where: where?.call(CircleMembership.t),
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CircleMembership] matching the given query parameters.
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
  Future<CircleMembership?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CircleMembershipTable>? where,
    int? offset,
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CircleMembership>(
      where: where?.call(CircleMembership.t),
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CircleMembership] by its [id] or null if no such row exists.
  Future<CircleMembership?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CircleMembership>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CircleMembership]s in the list and returns the inserted rows.
  ///
  /// The returned [CircleMembership]s will have their `id` fields set.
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
  Future<List<CircleMembership>> insert(
    _is.DatabaseSession session,
    List<CircleMembership> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CircleMembership>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CircleMembership] and returns the inserted row.
  ///
  /// The returned [CircleMembership] will have its `id` field set.
  Future<CircleMembership> insertRow(
    _is.DatabaseSession session,
    CircleMembership row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CircleMembership>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CircleMembership]s in the list and returns the resulting rows.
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
  /// The returned [CircleMembership]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CircleMembership>> upsert(
    _is.DatabaseSession session,
    List<CircleMembership> rows, {
    required _is.ColumnSelections<CircleMembershipTable> conflictColumns,
    _is.ColumnSelections<CircleMembershipTable>? updateColumns,
    _is.WhereExpressionBuilder<CircleMembershipTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CircleMembership>(
      rows,
      conflictColumns: conflictColumns(CircleMembership.t),
      updateColumns: updateColumns?.call(CircleMembership.t),
      updateWhere: updateWhere?.call(CircleMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CircleMembership] and returns the resulting row.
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
  /// The returned [CircleMembership] will have its `id` field set.
  Future<CircleMembership?> upsertRow(
    _is.DatabaseSession session,
    CircleMembership row, {
    required _is.ColumnSelections<CircleMembershipTable> conflictColumns,
    _is.ColumnSelections<CircleMembershipTable>? updateColumns,
    _is.WhereExpressionBuilder<CircleMembershipTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CircleMembership>(
      row,
      conflictColumns: conflictColumns(CircleMembership.t),
      updateColumns: updateColumns?.call(CircleMembership.t),
      updateWhere: updateWhere?.call(CircleMembership.t),
      transaction: transaction,
    );
  }

  /// Updates all [CircleMembership]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CircleMembership>> update(
    _is.DatabaseSession session,
    List<CircleMembership> rows, {
    _is.ColumnSelections<CircleMembershipTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CircleMembership>(
      rows,
      columns: columns?.call(CircleMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CircleMembership]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CircleMembership> updateRow(
    _is.DatabaseSession session,
    CircleMembership row, {
    _is.ColumnSelections<CircleMembershipTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CircleMembership>(
      row,
      columns: columns?.call(CircleMembership.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CircleMembership] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CircleMembership?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CircleMembershipUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CircleMembership>(
      id,
      columnValues: columnValues(CircleMembership.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CircleMembership]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CircleMembership>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CircleMembershipUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CircleMembershipTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CircleMembership>(
      columnValues: columnValues(CircleMembership.t.updateTable),
      where: where(CircleMembership.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CircleMembership]s in the list and returns the deleted rows.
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
  Future<List<CircleMembership>> delete(
    _is.DatabaseSession session,
    List<CircleMembership> rows, {
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CircleMembership>(
      rows,
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CircleMembership].
  Future<CircleMembership> deleteRow(
    _is.DatabaseSession session,
    CircleMembership row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CircleMembership>(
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
  Future<List<CircleMembership>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CircleMembershipTable> where,
    _is.OrderByBuilder<CircleMembershipTable>? orderBy,
    _is.OrderByListBuilder<CircleMembershipTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CircleMembership>(
      where: where(CircleMembership.t),
      orderBy: orderBy?.call(CircleMembership.t),
      orderByList: orderByList?.call(CircleMembership.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CircleMembershipTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CircleMembership>(
      where: where?.call(CircleMembership.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CircleMembership] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CircleMembershipTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CircleMembership>(
      where: where(CircleMembership.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
