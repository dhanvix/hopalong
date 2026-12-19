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

/// Audit record of a late driver cancellation and backup swap offer.
abstract class DriverCancellationEvent
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  DriverCancellationEvent._({
    this.id,
    this.tripId,
    required this.requestId,
    required this.cancelledDriverId,
    required this.riderUserId,
    required this.reason,
    bool? isLateCancel,
    int? reliabilityDelta,
    this.backupRouteId,
    this.backupDriverName,
    String? backupStatus,
    DateTime? createdAt,
  }) : isLateCancel = isLateCancel ?? true,
       reliabilityDelta = reliabilityDelta ?? -5,
       backupStatus = backupStatus ?? 'none',
       createdAt = createdAt ?? DateTime.now();

  factory DriverCancellationEvent({
    int? id,
    int? tripId,
    required int requestId,
    required int cancelledDriverId,
    required int riderUserId,
    required String reason,
    bool? isLateCancel,
    int? reliabilityDelta,
    int? backupRouteId,
    String? backupDriverName,
    String? backupStatus,
    DateTime? createdAt,
  }) = _DriverCancellationEventImpl;

  factory DriverCancellationEvent.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverCancellationEvent(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      cancelledDriverId: jsonSerialization['cancelledDriverId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      reason: jsonSerialization['reason'] as String,
      isLateCancel: jsonSerialization['isLateCancel'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isLateCancel']),
      reliabilityDelta: jsonSerialization['reliabilityDelta'] as int?,
      backupRouteId: jsonSerialization['backupRouteId'] as int?,
      backupDriverName: jsonSerialization['backupDriverName'] as String?,
      backupStatus: jsonSerialization['backupStatus'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DriverCancellationEventTable();

  static const db = DriverCancellationEventRepository._();

  @override
  int? id;

  /// Linked TripSession id, if trip existed.
  int? tripId;

  /// Linked RideRequest id.
  int requestId;

  /// Driver who cancelled.
  int cancelledDriverId;

  /// Affected rider.
  int riderUserId;

  /// Short cancellation reason.
  String reason;

  /// True when cancelled late (e.g. awaiting pickup).
  bool isLateCancel;

  /// Reliability delta applied (e.g. -5).
  int reliabilityDelta;

  /// Optional selected backup OfferedRoute id.
  int? backupRouteId;

  /// Optional selected backup driver display name.
  String? backupDriverName;

  /// Status: 'offered', 'requested', 'waitlisted', or 'none'.
  String backupStatus;

  /// Created timestamp.
  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DriverCancellationEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DriverCancellationEvent copyWith({
    int? id,
    int? tripId,
    int? requestId,
    int? cancelledDriverId,
    int? riderUserId,
    String? reason,
    bool? isLateCancel,
    int? reliabilityDelta,
    int? backupRouteId,
    String? backupDriverName,
    String? backupStatus,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverCancellationEvent',
      if (id != null) 'id': id,
      if (tripId != null) 'tripId': tripId,
      'requestId': requestId,
      'cancelledDriverId': cancelledDriverId,
      'riderUserId': riderUserId,
      'reason': reason,
      'isLateCancel': isLateCancel,
      'reliabilityDelta': reliabilityDelta,
      if (backupRouteId != null) 'backupRouteId': backupRouteId,
      if (backupDriverName != null) 'backupDriverName': backupDriverName,
      'backupStatus': backupStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverCancellationEvent',
      if (id != null) 'id': id,
      if (tripId != null) 'tripId': tripId,
      'requestId': requestId,
      'cancelledDriverId': cancelledDriverId,
      'riderUserId': riderUserId,
      'reason': reason,
      'isLateCancel': isLateCancel,
      'reliabilityDelta': reliabilityDelta,
      if (backupRouteId != null) 'backupRouteId': backupRouteId,
      if (backupDriverName != null) 'backupDriverName': backupDriverName,
      'backupStatus': backupStatus,
      'createdAt': createdAt.toJson(),
    };
  }

  static DriverCancellationEventInclude include() {
    return DriverCancellationEventInclude._();
  }

  static DriverCancellationEventIncludeList includeList({
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    DriverCancellationEventInclude? include,
  }) {
    return DriverCancellationEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DriverCancellationEventImpl extends DriverCancellationEvent {
  _DriverCancellationEventImpl({
    int? id,
    int? tripId,
    required int requestId,
    required int cancelledDriverId,
    required int riderUserId,
    required String reason,
    bool? isLateCancel,
    int? reliabilityDelta,
    int? backupRouteId,
    String? backupDriverName,
    String? backupStatus,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tripId: tripId,
         requestId: requestId,
         cancelledDriverId: cancelledDriverId,
         riderUserId: riderUserId,
         reason: reason,
         isLateCancel: isLateCancel,
         reliabilityDelta: reliabilityDelta,
         backupRouteId: backupRouteId,
         backupDriverName: backupDriverName,
         backupStatus: backupStatus,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DriverCancellationEvent]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DriverCancellationEvent copyWith({
    Object? id = _Undefined,
    Object? tripId = _Undefined,
    int? requestId,
    int? cancelledDriverId,
    int? riderUserId,
    String? reason,
    bool? isLateCancel,
    int? reliabilityDelta,
    Object? backupRouteId = _Undefined,
    Object? backupDriverName = _Undefined,
    String? backupStatus,
    DateTime? createdAt,
  }) {
    return DriverCancellationEvent(
      id: id is int? ? id : this.id,
      tripId: tripId is int? ? tripId : this.tripId,
      requestId: requestId ?? this.requestId,
      cancelledDriverId: cancelledDriverId ?? this.cancelledDriverId,
      riderUserId: riderUserId ?? this.riderUserId,
      reason: reason ?? this.reason,
      isLateCancel: isLateCancel ?? this.isLateCancel,
      reliabilityDelta: reliabilityDelta ?? this.reliabilityDelta,
      backupRouteId: backupRouteId is int? ? backupRouteId : this.backupRouteId,
      backupDriverName: backupDriverName is String?
          ? backupDriverName
          : this.backupDriverName,
      backupStatus: backupStatus ?? this.backupStatus,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DriverCancellationEventUpdateTable
    extends _is.UpdateTable<DriverCancellationEventTable> {
  DriverCancellationEventUpdateTable(super.table);

  _is.ColumnValue<int, int> tripId(int? value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
    value,
  );

  _is.ColumnValue<int, int> cancelledDriverId(int value) => _is.ColumnValue(
    table.cancelledDriverId,
    value,
  );

  _is.ColumnValue<int, int> riderUserId(int value) => _is.ColumnValue(
    table.riderUserId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<bool, bool> isLateCancel(bool value) => _is.ColumnValue(
    table.isLateCancel,
    value,
  );

  _is.ColumnValue<int, int> reliabilityDelta(int value) => _is.ColumnValue(
    table.reliabilityDelta,
    value,
  );

  _is.ColumnValue<int, int> backupRouteId(int? value) => _is.ColumnValue(
    table.backupRouteId,
    value,
  );

  _is.ColumnValue<String, String> backupDriverName(String? value) =>
      _is.ColumnValue(
        table.backupDriverName,
        value,
      );

  _is.ColumnValue<String, String> backupStatus(String value) => _is.ColumnValue(
    table.backupStatus,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class DriverCancellationEventTable extends _is.Table<int?> {
  DriverCancellationEventTable({super.tableRelation})
    : super(tableName: 'driver_cancellation_event') {
    updateTable = DriverCancellationEventUpdateTable(this);
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    requestId = _is.ColumnInt(
      'requestId',
      this,
    );
    cancelledDriverId = _is.ColumnInt(
      'cancelledDriverId',
      this,
    );
    riderUserId = _is.ColumnInt(
      'riderUserId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    isLateCancel = _is.ColumnBool(
      'isLateCancel',
      this,
      hasDefault: true,
    );
    reliabilityDelta = _is.ColumnInt(
      'reliabilityDelta',
      this,
      hasDefault: true,
    );
    backupRouteId = _is.ColumnInt(
      'backupRouteId',
      this,
    );
    backupDriverName = _is.ColumnString(
      'backupDriverName',
      this,
    );
    backupStatus = _is.ColumnString(
      'backupStatus',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DriverCancellationEventUpdateTable updateTable;

  /// Linked TripSession id, if trip existed.
  late final _is.ColumnInt tripId;

  /// Linked RideRequest id.
  late final _is.ColumnInt requestId;

  /// Driver who cancelled.
  late final _is.ColumnInt cancelledDriverId;

  /// Affected rider.
  late final _is.ColumnInt riderUserId;

  /// Short cancellation reason.
  late final _is.ColumnString reason;

  /// True when cancelled late (e.g. awaiting pickup).
  late final _is.ColumnBool isLateCancel;

  /// Reliability delta applied (e.g. -5).
  late final _is.ColumnInt reliabilityDelta;

  /// Optional selected backup OfferedRoute id.
  late final _is.ColumnInt backupRouteId;

  /// Optional selected backup driver display name.
  late final _is.ColumnString backupDriverName;

  /// Status: 'offered', 'requested', 'waitlisted', or 'none'.
  late final _is.ColumnString backupStatus;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    tripId,
    requestId,
    cancelledDriverId,
    riderUserId,
    reason,
    isLateCancel,
    reliabilityDelta,
    backupRouteId,
    backupDriverName,
    backupStatus,
    createdAt,
  ];
}

class DriverCancellationEventInclude extends _is.IncludeObject {
  DriverCancellationEventInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DriverCancellationEvent.t;
}

class DriverCancellationEventIncludeList extends _is.IncludeList {
  DriverCancellationEventIncludeList._({
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DriverCancellationEvent.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DriverCancellationEvent.t;
}

class DriverCancellationEventRepository {
  const DriverCancellationEventRepository._();

  /// Returns a list of [DriverCancellationEvent]s matching the given query parameters.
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
  Future<List<DriverCancellationEvent>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DriverCancellationEvent>(
      where: where?.call(DriverCancellationEvent.t),
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DriverCancellationEvent]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DriverCancellationEvent.t`.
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
  _ida.Stream<List<DriverCancellationEvent>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DriverCancellationEvent>(
      where: where?.call(DriverCancellationEvent.t),
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DriverCancellationEvent] matching the given query parameters.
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
  Future<DriverCancellationEvent?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? where,
    int? offset,
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DriverCancellationEvent>(
      where: where?.call(DriverCancellationEvent.t),
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DriverCancellationEvent] by its [id] or null if no such row exists.
  Future<DriverCancellationEvent?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DriverCancellationEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DriverCancellationEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [DriverCancellationEvent]s will have their `id` fields set.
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
  Future<List<DriverCancellationEvent>> insert(
    _is.DatabaseSession session,
    List<DriverCancellationEvent> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DriverCancellationEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DriverCancellationEvent] and returns the inserted row.
  ///
  /// The returned [DriverCancellationEvent] will have its `id` field set.
  Future<DriverCancellationEvent> insertRow(
    _is.DatabaseSession session,
    DriverCancellationEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DriverCancellationEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DriverCancellationEvent]s in the list and returns the resulting rows.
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
  /// The returned [DriverCancellationEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverCancellationEvent>> upsert(
    _is.DatabaseSession session,
    List<DriverCancellationEvent> rows, {
    required _is.ColumnSelections<DriverCancellationEventTable> conflictColumns,
    _is.ColumnSelections<DriverCancellationEventTable>? updateColumns,
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DriverCancellationEvent>(
      rows,
      conflictColumns: conflictColumns(DriverCancellationEvent.t),
      updateColumns: updateColumns?.call(DriverCancellationEvent.t),
      updateWhere: updateWhere?.call(DriverCancellationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DriverCancellationEvent] and returns the resulting row.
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
  /// The returned [DriverCancellationEvent] will have its `id` field set.
  Future<DriverCancellationEvent?> upsertRow(
    _is.DatabaseSession session,
    DriverCancellationEvent row, {
    required _is.ColumnSelections<DriverCancellationEventTable> conflictColumns,
    _is.ColumnSelections<DriverCancellationEventTable>? updateColumns,
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DriverCancellationEvent>(
      row,
      conflictColumns: conflictColumns(DriverCancellationEvent.t),
      updateColumns: updateColumns?.call(DriverCancellationEvent.t),
      updateWhere: updateWhere?.call(DriverCancellationEvent.t),
      transaction: transaction,
    );
  }

  /// Updates all [DriverCancellationEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverCancellationEvent>> update(
    _is.DatabaseSession session,
    List<DriverCancellationEvent> rows, {
    _is.ColumnSelections<DriverCancellationEventTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DriverCancellationEvent>(
      rows,
      columns: columns?.call(DriverCancellationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DriverCancellationEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DriverCancellationEvent> updateRow(
    _is.DatabaseSession session,
    DriverCancellationEvent row, {
    _is.ColumnSelections<DriverCancellationEventTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DriverCancellationEvent>(
      row,
      columns: columns?.call(DriverCancellationEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DriverCancellationEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DriverCancellationEvent?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DriverCancellationEventUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DriverCancellationEvent>(
      id,
      columnValues: columnValues(DriverCancellationEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DriverCancellationEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DriverCancellationEvent>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DriverCancellationEventUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DriverCancellationEventTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DriverCancellationEvent>(
      columnValues: columnValues(DriverCancellationEvent.t.updateTable),
      where: where(DriverCancellationEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DriverCancellationEvent]s in the list and returns the deleted rows.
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
  Future<List<DriverCancellationEvent>> delete(
    _is.DatabaseSession session,
    List<DriverCancellationEvent> rows, {
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DriverCancellationEvent>(
      rows,
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DriverCancellationEvent].
  Future<DriverCancellationEvent> deleteRow(
    _is.DatabaseSession session,
    DriverCancellationEvent row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DriverCancellationEvent>(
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
  Future<List<DriverCancellationEvent>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DriverCancellationEventTable> where,
    _is.OrderByBuilder<DriverCancellationEventTable>? orderBy,
    _is.OrderByListBuilder<DriverCancellationEventTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DriverCancellationEvent>(
      where: where(DriverCancellationEvent.t),
      orderBy: orderBy?.call(DriverCancellationEvent.t),
      orderByList: orderByList?.call(DriverCancellationEvent.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DriverCancellationEventTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DriverCancellationEvent>(
      where: where?.call(DriverCancellationEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DriverCancellationEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DriverCancellationEventTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DriverCancellationEvent>(
      where: where(DriverCancellationEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
