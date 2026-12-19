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

/// Rider's recurring Mon-Fri commute schedule for Morning Autopilot.
abstract class RecurringRidePlan
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RecurringRidePlan._({
    this.id,
    required this.riderUserId,
    required this.fromStop,
    required this.toStop,
    required this.preferredMinutes,
    int? flexMinutes,
    required this.repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    this.lastActionDate,
    bool? isActive,
  }) : flexMinutes = flexMinutes ?? 15,
       vehiclePref = vehiclePref ?? 'any',
       womenOnlyOnly = womenOnlyOnly ?? false,
       lastActionStatus = lastActionStatus ?? 'pending',
       isActive = isActive ?? true;

  factory RecurringRidePlan({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    int? flexMinutes,
    required String repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    String? lastActionDate,
    bool? isActive,
  }) = _RecurringRidePlanImpl;

  factory RecurringRidePlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringRidePlan(
      id: jsonSerialization['id'] as int?,
      riderUserId: jsonSerialization['riderUserId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      preferredMinutes: jsonSerialization['preferredMinutes'] as int,
      flexMinutes: jsonSerialization['flexMinutes'] as int?,
      repeatDays: jsonSerialization['repeatDays'] as String,
      vehiclePref: jsonSerialization['vehiclePref'] as String?,
      womenOnlyOnly: jsonSerialization['womenOnlyOnly'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['womenOnlyOnly']),
      lastActionStatus: jsonSerialization['lastActionStatus'] as String?,
      lastActionDate: jsonSerialization['lastActionDate'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = RecurringRidePlanTable();

  static const db = RecurringRidePlanRepository._();

  @override
  int? id;

  /// Rider user id.
  int riderUserId;

  /// Pickup stop name.
  String fromStop;

  /// Drop stop name.
  String toStop;

  /// Preferred pickup time in minutes from midnight.
  int preferredMinutes;

  /// Flexible window (+/- minutes).
  int flexMinutes;

  /// Comma-separated repeat days (e.g. 'Mon,Tue,Wed,Thu,Fri').
  String repeatDays;

  /// Preferred vehicle: 'any', 'car', or 'bike'.
  String vehiclePref;

  /// Whether to match women drivers only.
  bool womenOnlyOnly;

  /// Daily autopilot response: 'pending', 'in', or 'skipped'.
  String lastActionStatus;

  /// ISO date string (YYYY-MM-DD) for last action.
  String? lastActionDate;

  /// Whether the recurring plan is active.
  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RecurringRidePlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RecurringRidePlan copyWith({
    int? id,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    int? flexMinutes,
    String? repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    String? lastActionDate,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringRidePlan',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'flexMinutes': flexMinutes,
      'repeatDays': repeatDays,
      'vehiclePref': vehiclePref,
      'womenOnlyOnly': womenOnlyOnly,
      'lastActionStatus': lastActionStatus,
      if (lastActionDate != null) 'lastActionDate': lastActionDate,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringRidePlan',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'flexMinutes': flexMinutes,
      'repeatDays': repeatDays,
      'vehiclePref': vehiclePref,
      'womenOnlyOnly': womenOnlyOnly,
      'lastActionStatus': lastActionStatus,
      if (lastActionDate != null) 'lastActionDate': lastActionDate,
      'isActive': isActive,
    };
  }

  static RecurringRidePlanInclude include() {
    return RecurringRidePlanInclude._();
  }

  static RecurringRidePlanIncludeList includeList({
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    RecurringRidePlanInclude? include,
  }) {
    return RecurringRidePlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringRidePlanImpl extends RecurringRidePlan {
  _RecurringRidePlanImpl({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    int? flexMinutes,
    required String repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    String? lastActionDate,
    bool? isActive,
  }) : super._(
         id: id,
         riderUserId: riderUserId,
         fromStop: fromStop,
         toStop: toStop,
         preferredMinutes: preferredMinutes,
         flexMinutes: flexMinutes,
         repeatDays: repeatDays,
         vehiclePref: vehiclePref,
         womenOnlyOnly: womenOnlyOnly,
         lastActionStatus: lastActionStatus,
         lastActionDate: lastActionDate,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [RecurringRidePlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RecurringRidePlan copyWith({
    Object? id = _Undefined,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    int? flexMinutes,
    String? repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    Object? lastActionDate = _Undefined,
    bool? isActive,
  }) {
    return RecurringRidePlan(
      id: id is int? ? id : this.id,
      riderUserId: riderUserId ?? this.riderUserId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      preferredMinutes: preferredMinutes ?? this.preferredMinutes,
      flexMinutes: flexMinutes ?? this.flexMinutes,
      repeatDays: repeatDays ?? this.repeatDays,
      vehiclePref: vehiclePref ?? this.vehiclePref,
      womenOnlyOnly: womenOnlyOnly ?? this.womenOnlyOnly,
      lastActionStatus: lastActionStatus ?? this.lastActionStatus,
      lastActionDate: lastActionDate is String?
          ? lastActionDate
          : this.lastActionDate,
      isActive: isActive ?? this.isActive,
    );
  }
}

class RecurringRidePlanUpdateTable
    extends _is.UpdateTable<RecurringRidePlanTable> {
  RecurringRidePlanUpdateTable(super.table);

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

  _is.ColumnValue<int, int> flexMinutes(int value) => _is.ColumnValue(
    table.flexMinutes,
    value,
  );

  _is.ColumnValue<String, String> repeatDays(String value) => _is.ColumnValue(
    table.repeatDays,
    value,
  );

  _is.ColumnValue<String, String> vehiclePref(String value) => _is.ColumnValue(
    table.vehiclePref,
    value,
  );

  _is.ColumnValue<bool, bool> womenOnlyOnly(bool value) => _is.ColumnValue(
    table.womenOnlyOnly,
    value,
  );

  _is.ColumnValue<String, String> lastActionStatus(String value) =>
      _is.ColumnValue(
        table.lastActionStatus,
        value,
      );

  _is.ColumnValue<String, String> lastActionDate(String? value) =>
      _is.ColumnValue(
        table.lastActionDate,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class RecurringRidePlanTable extends _is.Table<int?> {
  RecurringRidePlanTable({super.tableRelation})
    : super(tableName: 'recurring_ride_plan') {
    updateTable = RecurringRidePlanUpdateTable(this);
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
    flexMinutes = _is.ColumnInt(
      'flexMinutes',
      this,
      hasDefault: true,
    );
    repeatDays = _is.ColumnString(
      'repeatDays',
      this,
    );
    vehiclePref = _is.ColumnString(
      'vehiclePref',
      this,
      hasDefault: true,
    );
    womenOnlyOnly = _is.ColumnBool(
      'womenOnlyOnly',
      this,
      hasDefault: true,
    );
    lastActionStatus = _is.ColumnString(
      'lastActionStatus',
      this,
      hasDefault: true,
    );
    lastActionDate = _is.ColumnString(
      'lastActionDate',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
  }

  late final RecurringRidePlanUpdateTable updateTable;

  /// Rider user id.
  late final _is.ColumnInt riderUserId;

  /// Pickup stop name.
  late final _is.ColumnString fromStop;

  /// Drop stop name.
  late final _is.ColumnString toStop;

  /// Preferred pickup time in minutes from midnight.
  late final _is.ColumnInt preferredMinutes;

  /// Flexible window (+/- minutes).
  late final _is.ColumnInt flexMinutes;

  /// Comma-separated repeat days (e.g. 'Mon,Tue,Wed,Thu,Fri').
  late final _is.ColumnString repeatDays;

  /// Preferred vehicle: 'any', 'car', or 'bike'.
  late final _is.ColumnString vehiclePref;

  /// Whether to match women drivers only.
  late final _is.ColumnBool womenOnlyOnly;

  /// Daily autopilot response: 'pending', 'in', or 'skipped'.
  late final _is.ColumnString lastActionStatus;

  /// ISO date string (YYYY-MM-DD) for last action.
  late final _is.ColumnString lastActionDate;

  /// Whether the recurring plan is active.
  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    riderUserId,
    fromStop,
    toStop,
    preferredMinutes,
    flexMinutes,
    repeatDays,
    vehiclePref,
    womenOnlyOnly,
    lastActionStatus,
    lastActionDate,
    isActive,
  ];
}

class RecurringRidePlanInclude extends _is.IncludeObject {
  RecurringRidePlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RecurringRidePlan.t;
}

class RecurringRidePlanIncludeList extends _is.IncludeList {
  RecurringRidePlanIncludeList._({
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RecurringRidePlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RecurringRidePlan.t;
}

class RecurringRidePlanRepository {
  const RecurringRidePlanRepository._();

  /// Returns a list of [RecurringRidePlan]s matching the given query parameters.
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
  Future<List<RecurringRidePlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RecurringRidePlan>(
      where: where?.call(RecurringRidePlan.t),
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RecurringRidePlan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RecurringRidePlan.t`.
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
  _ida.Stream<List<RecurringRidePlan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RecurringRidePlan>(
      where: where?.call(RecurringRidePlan.t),
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RecurringRidePlan] matching the given query parameters.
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
  Future<RecurringRidePlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? where,
    int? offset,
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RecurringRidePlan>(
      where: where?.call(RecurringRidePlan.t),
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RecurringRidePlan] by its [id] or null if no such row exists.
  Future<RecurringRidePlan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RecurringRidePlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RecurringRidePlan]s in the list and returns the inserted rows.
  ///
  /// The returned [RecurringRidePlan]s will have their `id` fields set.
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
  Future<List<RecurringRidePlan>> insert(
    _is.DatabaseSession session,
    List<RecurringRidePlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RecurringRidePlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RecurringRidePlan] and returns the inserted row.
  ///
  /// The returned [RecurringRidePlan] will have its `id` field set.
  Future<RecurringRidePlan> insertRow(
    _is.DatabaseSession session,
    RecurringRidePlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RecurringRidePlan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RecurringRidePlan]s in the list and returns the resulting rows.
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
  /// The returned [RecurringRidePlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringRidePlan>> upsert(
    _is.DatabaseSession session,
    List<RecurringRidePlan> rows, {
    required _is.ColumnSelections<RecurringRidePlanTable> conflictColumns,
    _is.ColumnSelections<RecurringRidePlanTable>? updateColumns,
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RecurringRidePlan>(
      rows,
      conflictColumns: conflictColumns(RecurringRidePlan.t),
      updateColumns: updateColumns?.call(RecurringRidePlan.t),
      updateWhere: updateWhere?.call(RecurringRidePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RecurringRidePlan] and returns the resulting row.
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
  /// The returned [RecurringRidePlan] will have its `id` field set.
  Future<RecurringRidePlan?> upsertRow(
    _is.DatabaseSession session,
    RecurringRidePlan row, {
    required _is.ColumnSelections<RecurringRidePlanTable> conflictColumns,
    _is.ColumnSelections<RecurringRidePlanTable>? updateColumns,
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RecurringRidePlan>(
      row,
      conflictColumns: conflictColumns(RecurringRidePlan.t),
      updateColumns: updateColumns?.call(RecurringRidePlan.t),
      updateWhere: updateWhere?.call(RecurringRidePlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringRidePlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringRidePlan>> update(
    _is.DatabaseSession session,
    List<RecurringRidePlan> rows, {
    _is.ColumnSelections<RecurringRidePlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RecurringRidePlan>(
      rows,
      columns: columns?.call(RecurringRidePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RecurringRidePlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RecurringRidePlan> updateRow(
    _is.DatabaseSession session,
    RecurringRidePlan row, {
    _is.ColumnSelections<RecurringRidePlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RecurringRidePlan>(
      row,
      columns: columns?.call(RecurringRidePlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RecurringRidePlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RecurringRidePlan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RecurringRidePlanUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RecurringRidePlan>(
      id,
      columnValues: columnValues(RecurringRidePlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RecurringRidePlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RecurringRidePlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RecurringRidePlanUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<RecurringRidePlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RecurringRidePlan>(
      columnValues: columnValues(RecurringRidePlan.t.updateTable),
      where: where(RecurringRidePlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RecurringRidePlan]s in the list and returns the deleted rows.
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
  Future<List<RecurringRidePlan>> delete(
    _is.DatabaseSession session,
    List<RecurringRidePlan> rows, {
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RecurringRidePlan>(
      rows,
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RecurringRidePlan].
  Future<RecurringRidePlan> deleteRow(
    _is.DatabaseSession session,
    RecurringRidePlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RecurringRidePlan>(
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
  Future<List<RecurringRidePlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecurringRidePlanTable> where,
    _is.OrderByBuilder<RecurringRidePlanTable>? orderBy,
    _is.OrderByListBuilder<RecurringRidePlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RecurringRidePlan>(
      where: where(RecurringRidePlan.t),
      orderBy: orderBy?.call(RecurringRidePlan.t),
      orderByList: orderByList?.call(RecurringRidePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RecurringRidePlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RecurringRidePlan>(
      where: where?.call(RecurringRidePlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RecurringRidePlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RecurringRidePlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RecurringRidePlan>(
      where: where(RecurringRidePlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
