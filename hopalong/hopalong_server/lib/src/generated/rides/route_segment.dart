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

/// A single consecutive stop-to-stop segment along an OfferedRoute.
/// Enables Relay Seat handoffs (A->B occupied, B->C->D open).
abstract class RouteSegment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RouteSegment._({
    this.id,
    required this.routeId,
    required this.sequenceIndex,
    required this.fromStop,
    required this.toStop,
    required this.distanceKm,
    required this.estimatedMinutes,
    required this.availableSeats,
    required this.totalSeats,
    required this.segmentFareEstimate,
  });

  factory RouteSegment({
    int? id,
    required int routeId,
    required int sequenceIndex,
    required String fromStop,
    required String toStop,
    required double distanceKm,
    required int estimatedMinutes,
    required int availableSeats,
    required int totalSeats,
    required double segmentFareEstimate,
  }) = _RouteSegmentImpl;

  factory RouteSegment.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteSegment(
      id: jsonSerialization['id'] as int?,
      routeId: jsonSerialization['routeId'] as int,
      sequenceIndex: jsonSerialization['sequenceIndex'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      totalSeats: jsonSerialization['totalSeats'] as int,
      segmentFareEstimate: (jsonSerialization['segmentFareEstimate'] as num)
          .toDouble(),
    );
  }

  static final t = RouteSegmentTable();

  static const db = RouteSegmentRepository._();

  @override
  int? id;

  /// Linked OfferedRoute id.
  int routeId;

  /// Zero-based segment position along the route.
  int sequenceIndex;

  /// Segment boarding stop name.
  String fromStop;

  /// Segment drop stop name.
  String toStop;

  /// Estimated road distance in km.
  double distanceKm;

  /// Estimated travel duration in minutes.
  int estimatedMinutes;

  /// Remaining open seats on this specific segment.
  int availableSeats;

  /// Total seats originally offered on this segment.
  int totalSeats;

  /// Non-commercial fuel-share estimate for this segment (INR).
  double segmentFareEstimate;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RouteSegment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RouteSegment copyWith({
    int? id,
    int? routeId,
    int? sequenceIndex,
    String? fromStop,
    String? toStop,
    double? distanceKm,
    int? estimatedMinutes,
    int? availableSeats,
    int? totalSeats,
    double? segmentFareEstimate,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteSegment',
      if (id != null) 'id': id,
      'routeId': routeId,
      'sequenceIndex': sequenceIndex,
      'fromStop': fromStop,
      'toStop': toStop,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'availableSeats': availableSeats,
      'totalSeats': totalSeats,
      'segmentFareEstimate': segmentFareEstimate,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteSegment',
      if (id != null) 'id': id,
      'routeId': routeId,
      'sequenceIndex': sequenceIndex,
      'fromStop': fromStop,
      'toStop': toStop,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'availableSeats': availableSeats,
      'totalSeats': totalSeats,
      'segmentFareEstimate': segmentFareEstimate,
    };
  }

  static RouteSegmentInclude include() {
    return RouteSegmentInclude._();
  }

  static RouteSegmentIncludeList includeList({
    _is.WhereExpressionBuilder<RouteSegmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    RouteSegmentInclude? include,
  }) {
    return RouteSegmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RouteSegmentImpl extends RouteSegment {
  _RouteSegmentImpl({
    int? id,
    required int routeId,
    required int sequenceIndex,
    required String fromStop,
    required String toStop,
    required double distanceKm,
    required int estimatedMinutes,
    required int availableSeats,
    required int totalSeats,
    required double segmentFareEstimate,
  }) : super._(
         id: id,
         routeId: routeId,
         sequenceIndex: sequenceIndex,
         fromStop: fromStop,
         toStop: toStop,
         distanceKm: distanceKm,
         estimatedMinutes: estimatedMinutes,
         availableSeats: availableSeats,
         totalSeats: totalSeats,
         segmentFareEstimate: segmentFareEstimate,
       );

  /// Returns a shallow copy of this [RouteSegment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RouteSegment copyWith({
    Object? id = _Undefined,
    int? routeId,
    int? sequenceIndex,
    String? fromStop,
    String? toStop,
    double? distanceKm,
    int? estimatedMinutes,
    int? availableSeats,
    int? totalSeats,
    double? segmentFareEstimate,
  }) {
    return RouteSegment(
      id: id is int? ? id : this.id,
      routeId: routeId ?? this.routeId,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      availableSeats: availableSeats ?? this.availableSeats,
      totalSeats: totalSeats ?? this.totalSeats,
      segmentFareEstimate: segmentFareEstimate ?? this.segmentFareEstimate,
    );
  }
}

class RouteSegmentUpdateTable extends _is.UpdateTable<RouteSegmentTable> {
  RouteSegmentUpdateTable(super.table);

  _is.ColumnValue<int, int> routeId(int value) => _is.ColumnValue(
    table.routeId,
    value,
  );

  _is.ColumnValue<int, int> sequenceIndex(int value) => _is.ColumnValue(
    table.sequenceIndex,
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

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<int, int> estimatedMinutes(int value) => _is.ColumnValue(
    table.estimatedMinutes,
    value,
  );

  _is.ColumnValue<int, int> availableSeats(int value) => _is.ColumnValue(
    table.availableSeats,
    value,
  );

  _is.ColumnValue<int, int> totalSeats(int value) => _is.ColumnValue(
    table.totalSeats,
    value,
  );

  _is.ColumnValue<double, double> segmentFareEstimate(double value) =>
      _is.ColumnValue(
        table.segmentFareEstimate,
        value,
      );
}

class RouteSegmentTable extends _is.Table<int?> {
  RouteSegmentTable({super.tableRelation}) : super(tableName: 'route_segment') {
    updateTable = RouteSegmentUpdateTable(this);
    routeId = _is.ColumnInt(
      'routeId',
      this,
    );
    sequenceIndex = _is.ColumnInt(
      'sequenceIndex',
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
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    estimatedMinutes = _is.ColumnInt(
      'estimatedMinutes',
      this,
    );
    availableSeats = _is.ColumnInt(
      'availableSeats',
      this,
    );
    totalSeats = _is.ColumnInt(
      'totalSeats',
      this,
    );
    segmentFareEstimate = _is.ColumnDouble(
      'segmentFareEstimate',
      this,
    );
  }

  late final RouteSegmentUpdateTable updateTable;

  /// Linked OfferedRoute id.
  late final _is.ColumnInt routeId;

  /// Zero-based segment position along the route.
  late final _is.ColumnInt sequenceIndex;

  /// Segment boarding stop name.
  late final _is.ColumnString fromStop;

  /// Segment drop stop name.
  late final _is.ColumnString toStop;

  /// Estimated road distance in km.
  late final _is.ColumnDouble distanceKm;

  /// Estimated travel duration in minutes.
  late final _is.ColumnInt estimatedMinutes;

  /// Remaining open seats on this specific segment.
  late final _is.ColumnInt availableSeats;

  /// Total seats originally offered on this segment.
  late final _is.ColumnInt totalSeats;

  /// Non-commercial fuel-share estimate for this segment (INR).
  late final _is.ColumnDouble segmentFareEstimate;

  @override
  List<_is.Column> get columns => [
    id,
    routeId,
    sequenceIndex,
    fromStop,
    toStop,
    distanceKm,
    estimatedMinutes,
    availableSeats,
    totalSeats,
    segmentFareEstimate,
  ];
}

class RouteSegmentInclude extends _is.IncludeObject {
  RouteSegmentInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RouteSegment.t;
}

class RouteSegmentIncludeList extends _is.IncludeList {
  RouteSegmentIncludeList._({
    _is.WhereExpressionBuilder<RouteSegmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RouteSegment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RouteSegment.t;
}

class RouteSegmentRepository {
  const RouteSegmentRepository._();

  /// Returns a list of [RouteSegment]s matching the given query parameters.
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
  Future<List<RouteSegment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteSegmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RouteSegment>(
      where: where?.call(RouteSegment.t),
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RouteSegment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RouteSegment.t`.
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
  _ida.Stream<List<RouteSegment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteSegmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RouteSegment>(
      where: where?.call(RouteSegment.t),
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RouteSegment] matching the given query parameters.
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
  Future<RouteSegment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteSegmentTable>? where,
    int? offset,
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RouteSegment>(
      where: where?.call(RouteSegment.t),
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RouteSegment] by its [id] or null if no such row exists.
  Future<RouteSegment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RouteSegment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RouteSegment]s in the list and returns the inserted rows.
  ///
  /// The returned [RouteSegment]s will have their `id` fields set.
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
  Future<List<RouteSegment>> insert(
    _is.DatabaseSession session,
    List<RouteSegment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RouteSegment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RouteSegment] and returns the inserted row.
  ///
  /// The returned [RouteSegment] will have its `id` field set.
  Future<RouteSegment> insertRow(
    _is.DatabaseSession session,
    RouteSegment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RouteSegment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RouteSegment]s in the list and returns the resulting rows.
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
  /// The returned [RouteSegment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RouteSegment>> upsert(
    _is.DatabaseSession session,
    List<RouteSegment> rows, {
    required _is.ColumnSelections<RouteSegmentTable> conflictColumns,
    _is.ColumnSelections<RouteSegmentTable>? updateColumns,
    _is.WhereExpressionBuilder<RouteSegmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RouteSegment>(
      rows,
      conflictColumns: conflictColumns(RouteSegment.t),
      updateColumns: updateColumns?.call(RouteSegment.t),
      updateWhere: updateWhere?.call(RouteSegment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RouteSegment] and returns the resulting row.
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
  /// The returned [RouteSegment] will have its `id` field set.
  Future<RouteSegment?> upsertRow(
    _is.DatabaseSession session,
    RouteSegment row, {
    required _is.ColumnSelections<RouteSegmentTable> conflictColumns,
    _is.ColumnSelections<RouteSegmentTable>? updateColumns,
    _is.WhereExpressionBuilder<RouteSegmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RouteSegment>(
      row,
      conflictColumns: conflictColumns(RouteSegment.t),
      updateColumns: updateColumns?.call(RouteSegment.t),
      updateWhere: updateWhere?.call(RouteSegment.t),
      transaction: transaction,
    );
  }

  /// Updates all [RouteSegment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RouteSegment>> update(
    _is.DatabaseSession session,
    List<RouteSegment> rows, {
    _is.ColumnSelections<RouteSegmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RouteSegment>(
      rows,
      columns: columns?.call(RouteSegment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RouteSegment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RouteSegment> updateRow(
    _is.DatabaseSession session,
    RouteSegment row, {
    _is.ColumnSelections<RouteSegmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RouteSegment>(
      row,
      columns: columns?.call(RouteSegment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RouteSegment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RouteSegment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RouteSegmentUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RouteSegment>(
      id,
      columnValues: columnValues(RouteSegment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RouteSegment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RouteSegment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RouteSegmentUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RouteSegmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RouteSegment>(
      columnValues: columnValues(RouteSegment.t.updateTable),
      where: where(RouteSegment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RouteSegment]s in the list and returns the deleted rows.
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
  Future<List<RouteSegment>> delete(
    _is.DatabaseSession session,
    List<RouteSegment> rows, {
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RouteSegment>(
      rows,
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RouteSegment].
  Future<RouteSegment> deleteRow(
    _is.DatabaseSession session,
    RouteSegment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RouteSegment>(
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
  Future<List<RouteSegment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RouteSegmentTable> where,
    _is.OrderByBuilder<RouteSegmentTable>? orderBy,
    _is.OrderByListBuilder<RouteSegmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RouteSegment>(
      where: where(RouteSegment.t),
      orderBy: orderBy?.call(RouteSegment.t),
      orderByList: orderByList?.call(RouteSegment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RouteSegmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RouteSegment>(
      where: where?.call(RouteSegment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RouteSegment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RouteSegmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RouteSegment>(
      where: where(RouteSegment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
