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

/// A daily recurring or one-off route offered by a driver.
abstract class OfferedRoute
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  OfferedRoute._({
    this.id,
    required this.driverUserId,
    required this.title,
    required this.vehicleType,
    required this.departureTimeLabel,
    required this.departureMinutes,
    required this.repeatDays,
    required this.totalSeats,
    required this.estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) : womenOnlyOnly = womenOnlyOnly ?? false,
       isActive = isActive ?? true;

  factory OfferedRoute({
    int? id,
    required int driverUserId,
    required String title,
    required String vehicleType,
    required String departureTimeLabel,
    required int departureMinutes,
    required String repeatDays,
    required int totalSeats,
    required double estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) = _OfferedRouteImpl;

  factory OfferedRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfferedRoute(
      id: jsonSerialization['id'] as int?,
      driverUserId: jsonSerialization['driverUserId'] as int,
      title: jsonSerialization['title'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String,
      departureTimeLabel: jsonSerialization['departureTimeLabel'] as String,
      departureMinutes: jsonSerialization['departureMinutes'] as int,
      repeatDays: jsonSerialization['repeatDays'] as String,
      totalSeats: jsonSerialization['totalSeats'] as int,
      estimatedBaseFarePerKm:
          (jsonSerialization['estimatedBaseFarePerKm'] as num).toDouble(),
      womenOnlyOnly: jsonSerialization['womenOnlyOnly'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['womenOnlyOnly']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  static final t = OfferedRouteTable();

  static const db = OfferedRouteRepository._();

  @override
  int? id;

  /// Driver user id.
  int driverUserId;

  /// Short human-readable title (e.g. Secunderabad to MRCET).
  String title;

  /// Vehicle type: 'car' or 'bike'.
  String vehicleType;

  /// Formatted departure label (e.g. '08:30').
  String departureTimeLabel;

  /// Departure time expressed as minutes from midnight.
  int departureMinutes;

  /// Comma-separated repeat days (e.g. 'Mon,Tue,Wed,Thu,Fri').
  String repeatDays;

  /// Total passenger seats offered per segment.
  int totalSeats;

  /// Non-commercial fuel cost share per km (e.g. 4.0 car, 2.0 bike).
  double estimatedBaseFarePerKm;

  /// Whether this route is restricted to women riders only.
  bool womenOnlyOnly;

  /// Whether this route is currently active for matching.
  bool isActive;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [OfferedRoute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  OfferedRoute copyWith({
    int? id,
    int? driverUserId,
    String? title,
    String? vehicleType,
    String? departureTimeLabel,
    int? departureMinutes,
    String? repeatDays,
    int? totalSeats,
    double? estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfferedRoute',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'title': title,
      'vehicleType': vehicleType,
      'departureTimeLabel': departureTimeLabel,
      'departureMinutes': departureMinutes,
      'repeatDays': repeatDays,
      'totalSeats': totalSeats,
      'estimatedBaseFarePerKm': estimatedBaseFarePerKm,
      'womenOnlyOnly': womenOnlyOnly,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfferedRoute',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'title': title,
      'vehicleType': vehicleType,
      'departureTimeLabel': departureTimeLabel,
      'departureMinutes': departureMinutes,
      'repeatDays': repeatDays,
      'totalSeats': totalSeats,
      'estimatedBaseFarePerKm': estimatedBaseFarePerKm,
      'womenOnlyOnly': womenOnlyOnly,
      'isActive': isActive,
    };
  }

  static OfferedRouteInclude include() {
    return OfferedRouteInclude._();
  }

  static OfferedRouteIncludeList includeList({
    _is.WhereExpressionBuilder<OfferedRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    OfferedRouteInclude? include,
  }) {
    return OfferedRouteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferedRouteImpl extends OfferedRoute {
  _OfferedRouteImpl({
    int? id,
    required int driverUserId,
    required String title,
    required String vehicleType,
    required String departureTimeLabel,
    required int departureMinutes,
    required String repeatDays,
    required int totalSeats,
    required double estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) : super._(
         id: id,
         driverUserId: driverUserId,
         title: title,
         vehicleType: vehicleType,
         departureTimeLabel: departureTimeLabel,
         departureMinutes: departureMinutes,
         repeatDays: repeatDays,
         totalSeats: totalSeats,
         estimatedBaseFarePerKm: estimatedBaseFarePerKm,
         womenOnlyOnly: womenOnlyOnly,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [OfferedRoute]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  OfferedRoute copyWith({
    Object? id = _Undefined,
    int? driverUserId,
    String? title,
    String? vehicleType,
    String? departureTimeLabel,
    int? departureMinutes,
    String? repeatDays,
    int? totalSeats,
    double? estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) {
    return OfferedRoute(
      id: id is int? ? id : this.id,
      driverUserId: driverUserId ?? this.driverUserId,
      title: title ?? this.title,
      vehicleType: vehicleType ?? this.vehicleType,
      departureTimeLabel: departureTimeLabel ?? this.departureTimeLabel,
      departureMinutes: departureMinutes ?? this.departureMinutes,
      repeatDays: repeatDays ?? this.repeatDays,
      totalSeats: totalSeats ?? this.totalSeats,
      estimatedBaseFarePerKm:
          estimatedBaseFarePerKm ?? this.estimatedBaseFarePerKm,
      womenOnlyOnly: womenOnlyOnly ?? this.womenOnlyOnly,
      isActive: isActive ?? this.isActive,
    );
  }
}

class OfferedRouteUpdateTable extends _is.UpdateTable<OfferedRouteTable> {
  OfferedRouteUpdateTable(super.table);

  _is.ColumnValue<int, int> driverUserId(int value) => _is.ColumnValue(
    table.driverUserId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> vehicleType(String value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<String, String> departureTimeLabel(String value) =>
      _is.ColumnValue(
        table.departureTimeLabel,
        value,
      );

  _is.ColumnValue<int, int> departureMinutes(int value) => _is.ColumnValue(
    table.departureMinutes,
    value,
  );

  _is.ColumnValue<String, String> repeatDays(String value) => _is.ColumnValue(
    table.repeatDays,
    value,
  );

  _is.ColumnValue<int, int> totalSeats(int value) => _is.ColumnValue(
    table.totalSeats,
    value,
  );

  _is.ColumnValue<double, double> estimatedBaseFarePerKm(double value) =>
      _is.ColumnValue(
        table.estimatedBaseFarePerKm,
        value,
      );

  _is.ColumnValue<bool, bool> womenOnlyOnly(bool value) => _is.ColumnValue(
    table.womenOnlyOnly,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );
}

class OfferedRouteTable extends _is.Table<int?> {
  OfferedRouteTable({super.tableRelation}) : super(tableName: 'offered_route') {
    updateTable = OfferedRouteUpdateTable(this);
    driverUserId = _is.ColumnInt(
      'driverUserId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    vehicleType = _is.ColumnString(
      'vehicleType',
      this,
    );
    departureTimeLabel = _is.ColumnString(
      'departureTimeLabel',
      this,
    );
    departureMinutes = _is.ColumnInt(
      'departureMinutes',
      this,
    );
    repeatDays = _is.ColumnString(
      'repeatDays',
      this,
    );
    totalSeats = _is.ColumnInt(
      'totalSeats',
      this,
    );
    estimatedBaseFarePerKm = _is.ColumnDouble(
      'estimatedBaseFarePerKm',
      this,
    );
    womenOnlyOnly = _is.ColumnBool(
      'womenOnlyOnly',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
  }

  late final OfferedRouteUpdateTable updateTable;

  /// Driver user id.
  late final _is.ColumnInt driverUserId;

  /// Short human-readable title (e.g. Secunderabad to MRCET).
  late final _is.ColumnString title;

  /// Vehicle type: 'car' or 'bike'.
  late final _is.ColumnString vehicleType;

  /// Formatted departure label (e.g. '08:30').
  late final _is.ColumnString departureTimeLabel;

  /// Departure time expressed as minutes from midnight.
  late final _is.ColumnInt departureMinutes;

  /// Comma-separated repeat days (e.g. 'Mon,Tue,Wed,Thu,Fri').
  late final _is.ColumnString repeatDays;

  /// Total passenger seats offered per segment.
  late final _is.ColumnInt totalSeats;

  /// Non-commercial fuel cost share per km (e.g. 4.0 car, 2.0 bike).
  late final _is.ColumnDouble estimatedBaseFarePerKm;

  /// Whether this route is restricted to women riders only.
  late final _is.ColumnBool womenOnlyOnly;

  /// Whether this route is currently active for matching.
  late final _is.ColumnBool isActive;

  @override
  List<_is.Column> get columns => [
    id,
    driverUserId,
    title,
    vehicleType,
    departureTimeLabel,
    departureMinutes,
    repeatDays,
    totalSeats,
    estimatedBaseFarePerKm,
    womenOnlyOnly,
    isActive,
  ];
}

class OfferedRouteInclude extends _is.IncludeObject {
  OfferedRouteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => OfferedRoute.t;
}

class OfferedRouteIncludeList extends _is.IncludeList {
  OfferedRouteIncludeList._({
    _is.WhereExpressionBuilder<OfferedRouteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(OfferedRoute.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => OfferedRoute.t;
}

class OfferedRouteRepository {
  const OfferedRouteRepository._();

  /// Returns a list of [OfferedRoute]s matching the given query parameters.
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
  Future<List<OfferedRoute>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferedRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<OfferedRoute>(
      where: where?.call(OfferedRoute.t),
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [OfferedRoute]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `OfferedRoute.t`.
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
  _ida.Stream<List<OfferedRoute>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferedRouteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<OfferedRoute>(
      where: where?.call(OfferedRoute.t),
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [OfferedRoute] matching the given query parameters.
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
  Future<OfferedRoute?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferedRouteTable>? where,
    int? offset,
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<OfferedRoute>(
      where: where?.call(OfferedRoute.t),
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [OfferedRoute] by its [id] or null if no such row exists.
  Future<OfferedRoute?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<OfferedRoute>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [OfferedRoute]s in the list and returns the inserted rows.
  ///
  /// The returned [OfferedRoute]s will have their `id` fields set.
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
  Future<List<OfferedRoute>> insert(
    _is.DatabaseSession session,
    List<OfferedRoute> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<OfferedRoute>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [OfferedRoute] and returns the inserted row.
  ///
  /// The returned [OfferedRoute] will have its `id` field set.
  Future<OfferedRoute> insertRow(
    _is.DatabaseSession session,
    OfferedRoute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<OfferedRoute>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [OfferedRoute]s in the list and returns the resulting rows.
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
  /// The returned [OfferedRoute]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OfferedRoute>> upsert(
    _is.DatabaseSession session,
    List<OfferedRoute> rows, {
    required _is.ColumnSelections<OfferedRouteTable> conflictColumns,
    _is.ColumnSelections<OfferedRouteTable>? updateColumns,
    _is.WhereExpressionBuilder<OfferedRouteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<OfferedRoute>(
      rows,
      conflictColumns: conflictColumns(OfferedRoute.t),
      updateColumns: updateColumns?.call(OfferedRoute.t),
      updateWhere: updateWhere?.call(OfferedRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [OfferedRoute] and returns the resulting row.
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
  /// The returned [OfferedRoute] will have its `id` field set.
  Future<OfferedRoute?> upsertRow(
    _is.DatabaseSession session,
    OfferedRoute row, {
    required _is.ColumnSelections<OfferedRouteTable> conflictColumns,
    _is.ColumnSelections<OfferedRouteTable>? updateColumns,
    _is.WhereExpressionBuilder<OfferedRouteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<OfferedRoute>(
      row,
      conflictColumns: conflictColumns(OfferedRoute.t),
      updateColumns: updateColumns?.call(OfferedRoute.t),
      updateWhere: updateWhere?.call(OfferedRoute.t),
      transaction: transaction,
    );
  }

  /// Updates all [OfferedRoute]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OfferedRoute>> update(
    _is.DatabaseSession session,
    List<OfferedRoute> rows, {
    _is.ColumnSelections<OfferedRouteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<OfferedRoute>(
      rows,
      columns: columns?.call(OfferedRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [OfferedRoute]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<OfferedRoute> updateRow(
    _is.DatabaseSession session,
    OfferedRoute row, {
    _is.ColumnSelections<OfferedRouteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<OfferedRoute>(
      row,
      columns: columns?.call(OfferedRoute.t),
      transaction: transaction,
    );
  }

  /// Updates a single [OfferedRoute] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<OfferedRoute?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<OfferedRouteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<OfferedRoute>(
      id,
      columnValues: columnValues(OfferedRoute.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [OfferedRoute]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<OfferedRoute>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<OfferedRouteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<OfferedRouteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<OfferedRoute>(
      columnValues: columnValues(OfferedRoute.t.updateTable),
      where: where(OfferedRoute.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [OfferedRoute]s in the list and returns the deleted rows.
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
  Future<List<OfferedRoute>> delete(
    _is.DatabaseSession session,
    List<OfferedRoute> rows, {
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<OfferedRoute>(
      rows,
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [OfferedRoute].
  Future<OfferedRoute> deleteRow(
    _is.DatabaseSession session,
    OfferedRoute row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<OfferedRoute>(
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
  Future<List<OfferedRoute>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OfferedRouteTable> where,
    _is.OrderByBuilder<OfferedRouteTable>? orderBy,
    _is.OrderByListBuilder<OfferedRouteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<OfferedRoute>(
      where: where(OfferedRoute.t),
      orderBy: orderBy?.call(OfferedRoute.t),
      orderByList: orderByList?.call(OfferedRoute.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<OfferedRouteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<OfferedRoute>(
      where: where?.call(OfferedRoute.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [OfferedRoute] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<OfferedRouteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<OfferedRoute>(
      where: where(OfferedRoute.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
