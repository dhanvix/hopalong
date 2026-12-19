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

/// Safety alert persisted for SOS audit (retained even after chat is cleared).
abstract class SafetyAlert
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SafetyAlert._({
    this.id,
    required this.tripId,
    required this.triggeredByUserId,
    String? alertType,
    required this.lat,
    required this.lng,
    required this.nearestStop,
    this.trustedContactName,
    this.trustedContactMasked,
    this.note,
    String? status,
    DateTime? createdAt,
    this.resolvedAt,
  }) : alertType = alertType ?? 'sos',
       status = status ?? 'active',
       createdAt = createdAt ?? DateTime.now();

  factory SafetyAlert({
    int? id,
    required int tripId,
    required int triggeredByUserId,
    String? alertType,
    required double lat,
    required double lng,
    required String nearestStop,
    String? trustedContactName,
    String? trustedContactMasked,
    String? note,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _SafetyAlertImpl;

  factory SafetyAlert.fromJson(Map<String, dynamic> jsonSerialization) {
    return SafetyAlert(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int,
      triggeredByUserId: jsonSerialization['triggeredByUserId'] as int,
      alertType: jsonSerialization['alertType'] as String?,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      nearestStop: jsonSerialization['nearestStop'] as String,
      trustedContactName: jsonSerialization['trustedContactName'] as String?,
      trustedContactMasked:
          jsonSerialization['trustedContactMasked'] as String?,
      note: jsonSerialization['note'] as String?,
      status: jsonSerialization['status'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = SafetyAlertTable();

  static const db = SafetyAlertRepository._();

  @override
  int? id;

  /// Linked TripSession id.
  int tripId;

  /// User who triggered the alert.
  int triggeredByUserId;

  /// Alert type: 'sos' or 'route_deviation_demo'.
  String alertType;

  /// Snapshot latitude when triggered.
  double lat;

  /// Snapshot longitude when triggered.
  double lng;

  /// Nearest corridor stop name.
  String nearestStop;

  /// Trusted contact name snapshot (if saved).
  String? trustedContactName;

  /// Masked trusted contact phone snapshot (if saved).
  String? trustedContactMasked;

  /// Optional short user note.
  String? note;

  /// Status: 'active' or 'resolved'.
  String status;

  /// Created timestamp.
  DateTime createdAt;

  /// Resolved timestamp.
  DateTime? resolvedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SafetyAlert]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SafetyAlert copyWith({
    int? id,
    int? tripId,
    int? triggeredByUserId,
    String? alertType,
    double? lat,
    double? lng,
    String? nearestStop,
    String? trustedContactName,
    String? trustedContactMasked,
    String? note,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SafetyAlert',
      if (id != null) 'id': id,
      'tripId': tripId,
      'triggeredByUserId': triggeredByUserId,
      'alertType': alertType,
      'lat': lat,
      'lng': lng,
      'nearestStop': nearestStop,
      if (trustedContactName != null) 'trustedContactName': trustedContactName,
      if (trustedContactMasked != null)
        'trustedContactMasked': trustedContactMasked,
      if (note != null) 'note': note,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SafetyAlert',
      if (id != null) 'id': id,
      'tripId': tripId,
      'triggeredByUserId': triggeredByUserId,
      'alertType': alertType,
      'lat': lat,
      'lng': lng,
      'nearestStop': nearestStop,
      if (trustedContactName != null) 'trustedContactName': trustedContactName,
      if (trustedContactMasked != null)
        'trustedContactMasked': trustedContactMasked,
      if (note != null) 'note': note,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  static SafetyAlertInclude include() {
    return SafetyAlertInclude._();
  }

  static SafetyAlertIncludeList includeList({
    _is.WhereExpressionBuilder<SafetyAlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    SafetyAlertInclude? include,
  }) {
    return SafetyAlertIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SafetyAlertImpl extends SafetyAlert {
  _SafetyAlertImpl({
    int? id,
    required int tripId,
    required int triggeredByUserId,
    String? alertType,
    required double lat,
    required double lng,
    required String nearestStop,
    String? trustedContactName,
    String? trustedContactMasked,
    String? note,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         tripId: tripId,
         triggeredByUserId: triggeredByUserId,
         alertType: alertType,
         lat: lat,
         lng: lng,
         nearestStop: nearestStop,
         trustedContactName: trustedContactName,
         trustedContactMasked: trustedContactMasked,
         note: note,
         status: status,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [SafetyAlert]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SafetyAlert copyWith({
    Object? id = _Undefined,
    int? tripId,
    int? triggeredByUserId,
    String? alertType,
    double? lat,
    double? lng,
    String? nearestStop,
    Object? trustedContactName = _Undefined,
    Object? trustedContactMasked = _Undefined,
    Object? note = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
  }) {
    return SafetyAlert(
      id: id is int? ? id : this.id,
      tripId: tripId ?? this.tripId,
      triggeredByUserId: triggeredByUserId ?? this.triggeredByUserId,
      alertType: alertType ?? this.alertType,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      nearestStop: nearestStop ?? this.nearestStop,
      trustedContactName: trustedContactName is String?
          ? trustedContactName
          : this.trustedContactName,
      trustedContactMasked: trustedContactMasked is String?
          ? trustedContactMasked
          : this.trustedContactMasked,
      note: note is String? ? note : this.note,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}

class SafetyAlertUpdateTable extends _is.UpdateTable<SafetyAlertTable> {
  SafetyAlertUpdateTable(super.table);

  _is.ColumnValue<int, int> tripId(int value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<int, int> triggeredByUserId(int value) => _is.ColumnValue(
    table.triggeredByUserId,
    value,
  );

  _is.ColumnValue<String, String> alertType(String value) => _is.ColumnValue(
    table.alertType,
    value,
  );

  _is.ColumnValue<double, double> lat(double value) => _is.ColumnValue(
    table.lat,
    value,
  );

  _is.ColumnValue<double, double> lng(double value) => _is.ColumnValue(
    table.lng,
    value,
  );

  _is.ColumnValue<String, String> nearestStop(String value) => _is.ColumnValue(
    table.nearestStop,
    value,
  );

  _is.ColumnValue<String, String> trustedContactName(String? value) =>
      _is.ColumnValue(
        table.trustedContactName,
        value,
      );

  _is.ColumnValue<String, String> trustedContactMasked(String? value) =>
      _is.ColumnValue(
        table.trustedContactMasked,
        value,
      );

  _is.ColumnValue<String, String> note(String? value) => _is.ColumnValue(
    table.note,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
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

class SafetyAlertTable extends _is.Table<int?> {
  SafetyAlertTable({super.tableRelation}) : super(tableName: 'safety_alert') {
    updateTable = SafetyAlertUpdateTable(this);
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    triggeredByUserId = _is.ColumnInt(
      'triggeredByUserId',
      this,
    );
    alertType = _is.ColumnString(
      'alertType',
      this,
      hasDefault: true,
    );
    lat = _is.ColumnDouble(
      'lat',
      this,
    );
    lng = _is.ColumnDouble(
      'lng',
      this,
    );
    nearestStop = _is.ColumnString(
      'nearestStop',
      this,
    );
    trustedContactName = _is.ColumnString(
      'trustedContactName',
      this,
    );
    trustedContactMasked = _is.ColumnString(
      'trustedContactMasked',
      this,
    );
    note = _is.ColumnString(
      'note',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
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

  late final SafetyAlertUpdateTable updateTable;

  /// Linked TripSession id.
  late final _is.ColumnInt tripId;

  /// User who triggered the alert.
  late final _is.ColumnInt triggeredByUserId;

  /// Alert type: 'sos' or 'route_deviation_demo'.
  late final _is.ColumnString alertType;

  /// Snapshot latitude when triggered.
  late final _is.ColumnDouble lat;

  /// Snapshot longitude when triggered.
  late final _is.ColumnDouble lng;

  /// Nearest corridor stop name.
  late final _is.ColumnString nearestStop;

  /// Trusted contact name snapshot (if saved).
  late final _is.ColumnString trustedContactName;

  /// Masked trusted contact phone snapshot (if saved).
  late final _is.ColumnString trustedContactMasked;

  /// Optional short user note.
  late final _is.ColumnString note;

  /// Status: 'active' or 'resolved'.
  late final _is.ColumnString status;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Resolved timestamp.
  late final _is.ColumnDateTime resolvedAt;

  @override
  List<_is.Column> get columns => [
    id,
    tripId,
    triggeredByUserId,
    alertType,
    lat,
    lng,
    nearestStop,
    trustedContactName,
    trustedContactMasked,
    note,
    status,
    createdAt,
    resolvedAt,
  ];
}

class SafetyAlertInclude extends _is.IncludeObject {
  SafetyAlertInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SafetyAlert.t;
}

class SafetyAlertIncludeList extends _is.IncludeList {
  SafetyAlertIncludeList._({
    _is.WhereExpressionBuilder<SafetyAlertTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SafetyAlert.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SafetyAlert.t;
}

class SafetyAlertRepository {
  const SafetyAlertRepository._();

  /// Returns a list of [SafetyAlert]s matching the given query parameters.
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
  Future<List<SafetyAlert>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyAlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SafetyAlert>(
      where: where?.call(SafetyAlert.t),
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SafetyAlert]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SafetyAlert.t`.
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
  _ida.Stream<List<SafetyAlert>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyAlertTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SafetyAlert>(
      where: where?.call(SafetyAlert.t),
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SafetyAlert] matching the given query parameters.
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
  Future<SafetyAlert?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyAlertTable>? where,
    int? offset,
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SafetyAlert>(
      where: where?.call(SafetyAlert.t),
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SafetyAlert] by its [id] or null if no such row exists.
  Future<SafetyAlert?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SafetyAlert>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SafetyAlert]s in the list and returns the inserted rows.
  ///
  /// The returned [SafetyAlert]s will have their `id` fields set.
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
  Future<List<SafetyAlert>> insert(
    _is.DatabaseSession session,
    List<SafetyAlert> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SafetyAlert>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SafetyAlert] and returns the inserted row.
  ///
  /// The returned [SafetyAlert] will have its `id` field set.
  Future<SafetyAlert> insertRow(
    _is.DatabaseSession session,
    SafetyAlert row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SafetyAlert>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SafetyAlert]s in the list and returns the resulting rows.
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
  /// The returned [SafetyAlert]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SafetyAlert>> upsert(
    _is.DatabaseSession session,
    List<SafetyAlert> rows, {
    required _is.ColumnSelections<SafetyAlertTable> conflictColumns,
    _is.ColumnSelections<SafetyAlertTable>? updateColumns,
    _is.WhereExpressionBuilder<SafetyAlertTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SafetyAlert>(
      rows,
      conflictColumns: conflictColumns(SafetyAlert.t),
      updateColumns: updateColumns?.call(SafetyAlert.t),
      updateWhere: updateWhere?.call(SafetyAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SafetyAlert] and returns the resulting row.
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
  /// The returned [SafetyAlert] will have its `id` field set.
  Future<SafetyAlert?> upsertRow(
    _is.DatabaseSession session,
    SafetyAlert row, {
    required _is.ColumnSelections<SafetyAlertTable> conflictColumns,
    _is.ColumnSelections<SafetyAlertTable>? updateColumns,
    _is.WhereExpressionBuilder<SafetyAlertTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SafetyAlert>(
      row,
      conflictColumns: conflictColumns(SafetyAlert.t),
      updateColumns: updateColumns?.call(SafetyAlert.t),
      updateWhere: updateWhere?.call(SafetyAlert.t),
      transaction: transaction,
    );
  }

  /// Updates all [SafetyAlert]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SafetyAlert>> update(
    _is.DatabaseSession session,
    List<SafetyAlert> rows, {
    _is.ColumnSelections<SafetyAlertTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SafetyAlert>(
      rows,
      columns: columns?.call(SafetyAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SafetyAlert]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SafetyAlert> updateRow(
    _is.DatabaseSession session,
    SafetyAlert row, {
    _is.ColumnSelections<SafetyAlertTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SafetyAlert>(
      row,
      columns: columns?.call(SafetyAlert.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SafetyAlert] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SafetyAlert?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SafetyAlertUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SafetyAlert>(
      id,
      columnValues: columnValues(SafetyAlert.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SafetyAlert]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SafetyAlert>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SafetyAlertUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SafetyAlertTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SafetyAlert>(
      columnValues: columnValues(SafetyAlert.t.updateTable),
      where: where(SafetyAlert.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SafetyAlert]s in the list and returns the deleted rows.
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
  Future<List<SafetyAlert>> delete(
    _is.DatabaseSession session,
    List<SafetyAlert> rows, {
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SafetyAlert>(
      rows,
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SafetyAlert].
  Future<SafetyAlert> deleteRow(
    _is.DatabaseSession session,
    SafetyAlert row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SafetyAlert>(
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
  Future<List<SafetyAlert>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SafetyAlertTable> where,
    _is.OrderByBuilder<SafetyAlertTable>? orderBy,
    _is.OrderByListBuilder<SafetyAlertTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SafetyAlert>(
      where: where(SafetyAlert.t),
      orderBy: orderBy?.call(SafetyAlert.t),
      orderByList: orderByList?.call(SafetyAlert.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SafetyAlertTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SafetyAlert>(
      where: where?.call(SafetyAlert.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SafetyAlert] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SafetyAlertTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SafetyAlert>(
      where: where(SafetyAlert.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
