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

/// Verified campus or office community circle.
abstract class CommunityCircle
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CommunityCircle._({
    this.id,
    required this.name,
    required this.domainSuffix,
    required this.circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) : totalRides = totalRides ?? 0,
       estimatedCo2SavedKg = estimatedCo2SavedKg ?? 0.0,
       verifiedMemberCount = verifiedMemberCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory CommunityCircle({
    int? id,
    required String name,
    required String domainSuffix,
    required String circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) = _CommunityCircleImpl;

  factory CommunityCircle.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityCircle(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      domainSuffix: jsonSerialization['domainSuffix'] as String,
      circleType: jsonSerialization['circleType'] as String,
      totalRides: jsonSerialization['totalRides'] as int?,
      estimatedCo2SavedKg: (jsonSerialization['estimatedCo2SavedKg'] as num?)
          ?.toDouble(),
      verifiedMemberCount: jsonSerialization['verifiedMemberCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = CommunityCircleTable();

  static const db = CommunityCircleRepository._();

  @override
  int? id;

  /// Display name (e.g. MRCET Campus).
  String name;

  /// Verified domain suffix (e.g. @mrcet.ac.in).
  String domainSuffix;

  /// Circle type: 'campus' or 'office'.
  String circleType;

  /// Total completed shared rides inside the circle.
  int totalRides;

  /// Approximate total CO2 saved in kg (~0.12 kg/km per solo seat replaced).
  double estimatedCo2SavedKg;

  /// Verified member count.
  int verifiedMemberCount;

  /// Created timestamp.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CommunityCircle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CommunityCircle copyWith({
    int? id,
    String? name,
    String? domainSuffix,
    String? circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityCircle',
      if (id != null) 'id': id,
      'name': name,
      'domainSuffix': domainSuffix,
      'circleType': circleType,
      'totalRides': totalRides,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'verifiedMemberCount': verifiedMemberCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityCircle',
      if (id != null) 'id': id,
      'name': name,
      'domainSuffix': domainSuffix,
      'circleType': circleType,
      'totalRides': totalRides,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'verifiedMemberCount': verifiedMemberCount,
      'createdAt': createdAt.toJson(),
    };
  }

  static CommunityCircleInclude include() {
    return CommunityCircleInclude._();
  }

  static CommunityCircleIncludeList includeList({
    _is.WhereExpressionBuilder<CommunityCircleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    CommunityCircleInclude? include,
  }) {
    return CommunityCircleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityCircleImpl extends CommunityCircle {
  _CommunityCircleImpl({
    int? id,
    required String name,
    required String domainSuffix,
    required String circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         domainSuffix: domainSuffix,
         circleType: circleType,
         totalRides: totalRides,
         estimatedCo2SavedKg: estimatedCo2SavedKg,
         verifiedMemberCount: verifiedMemberCount,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommunityCircle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CommunityCircle copyWith({
    Object? id = _Undefined,
    String? name,
    String? domainSuffix,
    String? circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) {
    return CommunityCircle(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      domainSuffix: domainSuffix ?? this.domainSuffix,
      circleType: circleType ?? this.circleType,
      totalRides: totalRides ?? this.totalRides,
      estimatedCo2SavedKg: estimatedCo2SavedKg ?? this.estimatedCo2SavedKg,
      verifiedMemberCount: verifiedMemberCount ?? this.verifiedMemberCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CommunityCircleUpdateTable extends _is.UpdateTable<CommunityCircleTable> {
  CommunityCircleUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> domainSuffix(String value) => _is.ColumnValue(
    table.domainSuffix,
    value,
  );

  _is.ColumnValue<String, String> circleType(String value) => _is.ColumnValue(
    table.circleType,
    value,
  );

  _is.ColumnValue<int, int> totalRides(int value) => _is.ColumnValue(
    table.totalRides,
    value,
  );

  _is.ColumnValue<double, double> estimatedCo2SavedKg(double value) =>
      _is.ColumnValue(
        table.estimatedCo2SavedKg,
        value,
      );

  _is.ColumnValue<int, int> verifiedMemberCount(int value) => _is.ColumnValue(
    table.verifiedMemberCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CommunityCircleTable extends _is.Table<int?> {
  CommunityCircleTable({super.tableRelation})
    : super(tableName: 'community_circle') {
    updateTable = CommunityCircleUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    domainSuffix = _is.ColumnString(
      'domainSuffix',
      this,
    );
    circleType = _is.ColumnString(
      'circleType',
      this,
    );
    totalRides = _is.ColumnInt(
      'totalRides',
      this,
      hasDefault: true,
    );
    estimatedCo2SavedKg = _is.ColumnDouble(
      'estimatedCo2SavedKg',
      this,
      hasDefault: true,
    );
    verifiedMemberCount = _is.ColumnInt(
      'verifiedMemberCount',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final CommunityCircleUpdateTable updateTable;

  /// Display name (e.g. MRCET Campus).
  late final _is.ColumnString name;

  /// Verified domain suffix (e.g. @mrcet.ac.in).
  late final _is.ColumnString domainSuffix;

  /// Circle type: 'campus' or 'office'.
  late final _is.ColumnString circleType;

  /// Total completed shared rides inside the circle.
  late final _is.ColumnInt totalRides;

  /// Approximate total CO2 saved in kg (~0.12 kg/km per solo seat replaced).
  late final _is.ColumnDouble estimatedCo2SavedKg;

  /// Verified member count.
  late final _is.ColumnInt verifiedMemberCount;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    domainSuffix,
    circleType,
    totalRides,
    estimatedCo2SavedKg,
    verifiedMemberCount,
    createdAt,
  ];
}

class CommunityCircleInclude extends _is.IncludeObject {
  CommunityCircleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CommunityCircle.t;
}

class CommunityCircleIncludeList extends _is.IncludeList {
  CommunityCircleIncludeList._({
    _is.WhereExpressionBuilder<CommunityCircleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CommunityCircle.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CommunityCircle.t;
}

class CommunityCircleRepository {
  const CommunityCircleRepository._();

  /// Returns a list of [CommunityCircle]s matching the given query parameters.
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
  Future<List<CommunityCircle>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityCircleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CommunityCircle>(
      where: where?.call(CommunityCircle.t),
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CommunityCircle]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CommunityCircle.t`.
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
  _ida.Stream<List<CommunityCircle>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityCircleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CommunityCircle>(
      where: where?.call(CommunityCircle.t),
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CommunityCircle] matching the given query parameters.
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
  Future<CommunityCircle?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityCircleTable>? where,
    int? offset,
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CommunityCircle>(
      where: where?.call(CommunityCircle.t),
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CommunityCircle] by its [id] or null if no such row exists.
  Future<CommunityCircle?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CommunityCircle>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CommunityCircle]s in the list and returns the inserted rows.
  ///
  /// The returned [CommunityCircle]s will have their `id` fields set.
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
  Future<List<CommunityCircle>> insert(
    _is.DatabaseSession session,
    List<CommunityCircle> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CommunityCircle>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CommunityCircle] and returns the inserted row.
  ///
  /// The returned [CommunityCircle] will have its `id` field set.
  Future<CommunityCircle> insertRow(
    _is.DatabaseSession session,
    CommunityCircle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CommunityCircle>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CommunityCircle]s in the list and returns the resulting rows.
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
  /// The returned [CommunityCircle]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommunityCircle>> upsert(
    _is.DatabaseSession session,
    List<CommunityCircle> rows, {
    required _is.ColumnSelections<CommunityCircleTable> conflictColumns,
    _is.ColumnSelections<CommunityCircleTable>? updateColumns,
    _is.WhereExpressionBuilder<CommunityCircleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CommunityCircle>(
      rows,
      conflictColumns: conflictColumns(CommunityCircle.t),
      updateColumns: updateColumns?.call(CommunityCircle.t),
      updateWhere: updateWhere?.call(CommunityCircle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CommunityCircle] and returns the resulting row.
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
  /// The returned [CommunityCircle] will have its `id` field set.
  Future<CommunityCircle?> upsertRow(
    _is.DatabaseSession session,
    CommunityCircle row, {
    required _is.ColumnSelections<CommunityCircleTable> conflictColumns,
    _is.ColumnSelections<CommunityCircleTable>? updateColumns,
    _is.WhereExpressionBuilder<CommunityCircleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CommunityCircle>(
      row,
      conflictColumns: conflictColumns(CommunityCircle.t),
      updateColumns: updateColumns?.call(CommunityCircle.t),
      updateWhere: updateWhere?.call(CommunityCircle.t),
      transaction: transaction,
    );
  }

  /// Updates all [CommunityCircle]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommunityCircle>> update(
    _is.DatabaseSession session,
    List<CommunityCircle> rows, {
    _is.ColumnSelections<CommunityCircleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CommunityCircle>(
      rows,
      columns: columns?.call(CommunityCircle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CommunityCircle]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CommunityCircle> updateRow(
    _is.DatabaseSession session,
    CommunityCircle row, {
    _is.ColumnSelections<CommunityCircleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CommunityCircle>(
      row,
      columns: columns?.call(CommunityCircle.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CommunityCircle] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CommunityCircle?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CommunityCircleUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CommunityCircle>(
      id,
      columnValues: columnValues(CommunityCircle.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CommunityCircle]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CommunityCircle>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CommunityCircleUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CommunityCircleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CommunityCircle>(
      columnValues: columnValues(CommunityCircle.t.updateTable),
      where: where(CommunityCircle.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CommunityCircle]s in the list and returns the deleted rows.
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
  Future<List<CommunityCircle>> delete(
    _is.DatabaseSession session,
    List<CommunityCircle> rows, {
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CommunityCircle>(
      rows,
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CommunityCircle].
  Future<CommunityCircle> deleteRow(
    _is.DatabaseSession session,
    CommunityCircle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CommunityCircle>(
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
  Future<List<CommunityCircle>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommunityCircleTable> where,
    _is.OrderByBuilder<CommunityCircleTable>? orderBy,
    _is.OrderByListBuilder<CommunityCircleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CommunityCircle>(
      where: where(CommunityCircle.t),
      orderBy: orderBy?.call(CommunityCircle.t),
      orderByList: orderByList?.call(CommunityCircle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CommunityCircleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CommunityCircle>(
      where: where?.call(CommunityCircle.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CommunityCircle] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CommunityCircleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CommunityCircle>(
      where: where(CommunityCircle.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
