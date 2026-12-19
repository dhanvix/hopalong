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

/// GPS distance fare dispute attached to a CostSplitSettlement.
abstract class FareDispute
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  FareDispute._({
    this.id,
    required this.settlementId,
    required this.tripId,
    required this.raisedByUserId,
    required this.reason,
    required this.plannedDistanceKm,
    required this.actualDistanceKm,
    required this.gpsCheckPassed,
    String? status,
    this.adjustedFare,
    this.resolutionNote,
    DateTime? createdAt,
    this.resolvedAt,
  }) : status = status ?? 'open',
       createdAt = createdAt ?? DateTime.now();

  factory FareDispute({
    int? id,
    required int settlementId,
    required int tripId,
    required int raisedByUserId,
    required String reason,
    required double plannedDistanceKm,
    required double actualDistanceKm,
    required bool gpsCheckPassed,
    String? status,
    double? adjustedFare,
    String? resolutionNote,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _FareDisputeImpl;

  factory FareDispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return FareDispute(
      id: jsonSerialization['id'] as int?,
      settlementId: jsonSerialization['settlementId'] as int,
      tripId: jsonSerialization['tripId'] as int,
      raisedByUserId: jsonSerialization['raisedByUserId'] as int,
      reason: jsonSerialization['reason'] as String,
      plannedDistanceKm: (jsonSerialization['plannedDistanceKm'] as num)
          .toDouble(),
      actualDistanceKm: (jsonSerialization['actualDistanceKm'] as num)
          .toDouble(),
      gpsCheckPassed: _is.BoolJsonExtension.fromJson(
        jsonSerialization['gpsCheckPassed'],
      ),
      status: jsonSerialization['status'] as String?,
      adjustedFare: (jsonSerialization['adjustedFare'] as num?)?.toDouble(),
      resolutionNote: jsonSerialization['resolutionNote'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = FareDisputeTable();

  static const db = FareDisputeRepository._();

  @override
  int? id;

  /// Linked CostSplitSettlement id.
  int settlementId;

  /// Linked TripSession id.
  int tripId;

  /// User who raised the dispute.
  int raisedByUserId;

  /// Short reason label.
  String reason;

  /// Planned distance in km.
  double plannedDistanceKm;

  /// GPS/claimed actual distance in km.
  double actualDistanceKm;

  /// Whether pickup GPS proximity check passed.
  bool gpsCheckPassed;

  /// Status: 'open', 'resolved_adjusted', or 'resolved_no_change'.
  String status;

  /// Optional adjusted total fare per passenger (INR).
  double? adjustedFare;

  /// Short resolution note.
  String? resolutionNote;

  /// Created timestamp.
  DateTime createdAt;

  /// Resolved timestamp.
  DateTime? resolvedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [FareDispute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  FareDispute copyWith({
    int? id,
    int? settlementId,
    int? tripId,
    int? raisedByUserId,
    String? reason,
    double? plannedDistanceKm,
    double? actualDistanceKm,
    bool? gpsCheckPassed,
    String? status,
    double? adjustedFare,
    String? resolutionNote,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FareDispute',
      if (id != null) 'id': id,
      'settlementId': settlementId,
      'tripId': tripId,
      'raisedByUserId': raisedByUserId,
      'reason': reason,
      'plannedDistanceKm': plannedDistanceKm,
      'actualDistanceKm': actualDistanceKm,
      'gpsCheckPassed': gpsCheckPassed,
      'status': status,
      if (adjustedFare != null) 'adjustedFare': adjustedFare,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FareDispute',
      if (id != null) 'id': id,
      'settlementId': settlementId,
      'tripId': tripId,
      'raisedByUserId': raisedByUserId,
      'reason': reason,
      'plannedDistanceKm': plannedDistanceKm,
      'actualDistanceKm': actualDistanceKm,
      'gpsCheckPassed': gpsCheckPassed,
      'status': status,
      if (adjustedFare != null) 'adjustedFare': adjustedFare,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  static FareDisputeInclude include() {
    return FareDisputeInclude._();
  }

  static FareDisputeIncludeList includeList({
    _is.WhereExpressionBuilder<FareDisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    FareDisputeInclude? include,
  }) {
    return FareDisputeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FareDisputeImpl extends FareDispute {
  _FareDisputeImpl({
    int? id,
    required int settlementId,
    required int tripId,
    required int raisedByUserId,
    required String reason,
    required double plannedDistanceKm,
    required double actualDistanceKm,
    required bool gpsCheckPassed,
    String? status,
    double? adjustedFare,
    String? resolutionNote,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         settlementId: settlementId,
         tripId: tripId,
         raisedByUserId: raisedByUserId,
         reason: reason,
         plannedDistanceKm: plannedDistanceKm,
         actualDistanceKm: actualDistanceKm,
         gpsCheckPassed: gpsCheckPassed,
         status: status,
         adjustedFare: adjustedFare,
         resolutionNote: resolutionNote,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [FareDispute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  FareDispute copyWith({
    Object? id = _Undefined,
    int? settlementId,
    int? tripId,
    int? raisedByUserId,
    String? reason,
    double? plannedDistanceKm,
    double? actualDistanceKm,
    bool? gpsCheckPassed,
    String? status,
    Object? adjustedFare = _Undefined,
    Object? resolutionNote = _Undefined,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return FareDispute(
      id: id is int? ? id : this.id,
      settlementId: settlementId ?? this.settlementId,
      tripId: tripId ?? this.tripId,
      raisedByUserId: raisedByUserId ?? this.raisedByUserId,
      reason: reason ?? this.reason,
      plannedDistanceKm: plannedDistanceKm ?? this.plannedDistanceKm,
      actualDistanceKm: actualDistanceKm ?? this.actualDistanceKm,
      gpsCheckPassed: gpsCheckPassed ?? this.gpsCheckPassed,
      status: status ?? this.status,
      adjustedFare: adjustedFare is double? ? adjustedFare : this.adjustedFare,
      resolutionNote: resolutionNote is String?
          ? resolutionNote
          : this.resolutionNote,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class FareDisputeUpdateTable extends _is.UpdateTable<FareDisputeTable> {
  FareDisputeUpdateTable(super.table);

  _is.ColumnValue<int, int> settlementId(int value) => _is.ColumnValue(
    table.settlementId,
    value,
  );

  _is.ColumnValue<int, int> tripId(int value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<int, int> raisedByUserId(int value) => _is.ColumnValue(
    table.raisedByUserId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<double, double> plannedDistanceKm(double value) =>
      _is.ColumnValue(
        table.plannedDistanceKm,
        value,
      );

  _is.ColumnValue<double, double> actualDistanceKm(double value) =>
      _is.ColumnValue(
        table.actualDistanceKm,
        value,
      );

  _is.ColumnValue<bool, bool> gpsCheckPassed(bool value) => _is.ColumnValue(
    table.gpsCheckPassed,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<double, double> adjustedFare(double? value) =>
      _is.ColumnValue(
        table.adjustedFare,
        value,
      );

  _is.ColumnValue<String, String> resolutionNote(String? value) =>
      _is.ColumnValue(
        table.resolutionNote,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class FareDisputeTable extends _is.Table<int?> {
  FareDisputeTable({super.tableRelation}) : super(tableName: 'fare_dispute') {
    updateTable = FareDisputeUpdateTable(this);
    settlementId = _is.ColumnInt(
      'settlementId',
      this,
    );
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    raisedByUserId = _is.ColumnInt(
      'raisedByUserId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    plannedDistanceKm = _is.ColumnDouble(
      'plannedDistanceKm',
      this,
    );
    actualDistanceKm = _is.ColumnDouble(
      'actualDistanceKm',
      this,
    );
    gpsCheckPassed = _is.ColumnBool(
      'gpsCheckPassed',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    adjustedFare = _is.ColumnDouble(
      'adjustedFare',
      this,
    );
    resolutionNote = _is.ColumnString(
      'resolutionNote',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final FareDisputeUpdateTable updateTable;

  /// Linked CostSplitSettlement id.
  late final _is.ColumnInt settlementId;

  /// Linked TripSession id.
  late final _is.ColumnInt tripId;

  /// User who raised the dispute.
  late final _is.ColumnInt raisedByUserId;

  /// Short reason label.
  late final _is.ColumnString reason;

  /// Planned distance in km.
  late final _is.ColumnDouble plannedDistanceKm;

  /// GPS/claimed actual distance in km.
  late final _is.ColumnDouble actualDistanceKm;

  /// Whether pickup GPS proximity check passed.
  late final _is.ColumnBool gpsCheckPassed;

  /// Status: 'open', 'resolved_adjusted', or 'resolved_no_change'.
  late final _is.ColumnString status;

  /// Optional adjusted total fare per passenger (INR).
  late final _is.ColumnDouble adjustedFare;

  /// Short resolution note.
  late final _is.ColumnString resolutionNote;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Resolved timestamp.
  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    settlementId,
    tripId,
    raisedByUserId,
    reason,
    plannedDistanceKm,
    actualDistanceKm,
    gpsCheckPassed,
    status,
    adjustedFare,
    resolutionNote,
    createdAt,
    resolvedAt,
  ];
}

class FareDisputeInclude extends _is.IncludeObject {
  FareDisputeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => FareDispute.t;
}

class FareDisputeIncludeList extends _is.IncludeList {
  FareDisputeIncludeList._({
    _is.WhereExpressionBuilder<FareDisputeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(FareDispute.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => FareDispute.t;
}

class FareDisputeRepository {
  const FareDisputeRepository._();

  /// Returns a list of [FareDispute]s matching the given query parameters.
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
  Future<List<FareDispute>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FareDisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<FareDispute>(
      where: where?.call(FareDispute.t),
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [FareDispute]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `FareDispute.t`.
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
  _ida.Stream<List<FareDispute>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FareDisputeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<FareDispute>(
      where: where?.call(FareDispute.t),
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [FareDispute] matching the given query parameters.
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
  Future<FareDispute?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FareDisputeTable>? where,
    int? offset,
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<FareDispute>(
      where: where?.call(FareDispute.t),
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [FareDispute] by its [id] or null if no such row exists.
  Future<FareDispute?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<FareDispute>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [FareDispute]s in the list and returns the inserted rows.
  ///
  /// The returned [FareDispute]s will have their `id` fields set.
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
  Future<List<FareDispute>> insert(
    _is.DatabaseSession session,
    List<FareDispute> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<FareDispute>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [FareDispute] and returns the inserted row.
  ///
  /// The returned [FareDispute] will have its `id` field set.
  Future<FareDispute> insertRow(
    _is.DatabaseSession session,
    FareDispute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<FareDispute>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [FareDispute]s in the list and returns the resulting rows.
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
  /// The returned [FareDispute]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FareDispute>> upsert(
    _is.DatabaseSession session,
    List<FareDispute> rows, {
    required _is.ColumnSelections<FareDisputeTable> conflictColumns,
    _is.ColumnSelections<FareDisputeTable>? updateColumns,
    _is.WhereExpressionBuilder<FareDisputeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<FareDispute>(
      rows,
      conflictColumns: conflictColumns(FareDispute.t),
      updateColumns: updateColumns?.call(FareDispute.t),
      updateWhere: updateWhere?.call(FareDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [FareDispute] and returns the resulting row.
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
  /// The returned [FareDispute] will have its `id` field set.
  Future<FareDispute?> upsertRow(
    _is.DatabaseSession session,
    FareDispute row, {
    required _is.ColumnSelections<FareDisputeTable> conflictColumns,
    _is.ColumnSelections<FareDisputeTable>? updateColumns,
    _is.WhereExpressionBuilder<FareDisputeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<FareDispute>(
      row,
      conflictColumns: conflictColumns(FareDispute.t),
      updateColumns: updateColumns?.call(FareDispute.t),
      updateWhere: updateWhere?.call(FareDispute.t),
      transaction: transaction,
    );
  }

  /// Updates all [FareDispute]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FareDispute>> update(
    _is.DatabaseSession session,
    List<FareDispute> rows, {
    _is.ColumnSelections<FareDisputeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<FareDispute>(
      rows,
      columns: columns?.call(FareDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [FareDispute]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<FareDispute> updateRow(
    _is.DatabaseSession session,
    FareDispute row, {
    _is.ColumnSelections<FareDisputeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<FareDispute>(
      row,
      columns: columns?.call(FareDispute.t),
      transaction: transaction,
    );
  }

  /// Updates a single [FareDispute] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<FareDispute?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<FareDisputeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<FareDispute>(
      id,
      columnValues: columnValues(FareDispute.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [FareDispute]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<FareDispute>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<FareDisputeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<FareDisputeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<FareDispute>(
      columnValues: columnValues(FareDispute.t.updateTable),
      where: where(FareDispute.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [FareDispute]s in the list and returns the deleted rows.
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
  Future<List<FareDispute>> delete(
    _is.DatabaseSession session,
    List<FareDispute> rows, {
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<FareDispute>(
      rows,
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [FareDispute].
  Future<FareDispute> deleteRow(
    _is.DatabaseSession session,
    FareDispute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<FareDispute>(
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
  Future<List<FareDispute>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FareDisputeTable> where,
    _is.OrderByBuilder<FareDisputeTable>? orderBy,
    _is.OrderByListBuilder<FareDisputeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<FareDispute>(
      where: where(FareDispute.t),
      orderBy: orderBy?.call(FareDispute.t),
      orderByList: orderByList?.call(FareDispute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<FareDisputeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<FareDispute>(
      where: where?.call(FareDispute.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [FareDispute] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<FareDisputeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<FareDispute>(
      where: where(FareDispute.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
