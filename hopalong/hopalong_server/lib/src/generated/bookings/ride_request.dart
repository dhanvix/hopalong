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

/// An individual ride request sent to a driver within a RideRequestBatch.
abstract class RideRequest
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RideRequest._({
    this.id,
    required this.batchId,
    required this.routeId,
    required this.driverUserId,
    required this.riderUserId,
    required this.matchTier,
    required this.pickupStop,
    required this.dropStop,
    required this.startSegmentIndex,
    required this.endSegmentIndex,
    required this.pickupTimeLabel,
    required this.estimatedFare,
    this.meetPointNote,
    required this.acceptanceProbability,
    required this.acceptanceLabel,
    required this.acceptanceReason,
    String? status,
    this.driverNote,
    this.relaySeatHoldId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'sent',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideRequest({
    int? id,
    required int batchId,
    required int routeId,
    required int driverUserId,
    required int riderUserId,
    required String matchTier,
    required String pickupStop,
    required String dropStop,
    required int startSegmentIndex,
    required int endSegmentIndex,
    required String pickupTimeLabel,
    required double estimatedFare,
    String? meetPointNote,
    required int acceptanceProbability,
    required String acceptanceLabel,
    required String acceptanceReason,
    String? status,
    String? driverNote,
    int? relaySeatHoldId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideRequestImpl;

  factory RideRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequest(
      id: jsonSerialization['id'] as int?,
      batchId: jsonSerialization['batchId'] as int,
      routeId: jsonSerialization['routeId'] as int,
      driverUserId: jsonSerialization['driverUserId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      matchTier: jsonSerialization['matchTier'] as String,
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      startSegmentIndex: jsonSerialization['startSegmentIndex'] as int,
      endSegmentIndex: jsonSerialization['endSegmentIndex'] as int,
      pickupTimeLabel: jsonSerialization['pickupTimeLabel'] as String,
      estimatedFare: (jsonSerialization['estimatedFare'] as num).toDouble(),
      meetPointNote: jsonSerialization['meetPointNote'] as String?,
      acceptanceProbability: jsonSerialization['acceptanceProbability'] as int,
      acceptanceLabel: jsonSerialization['acceptanceLabel'] as String,
      acceptanceReason: jsonSerialization['acceptanceReason'] as String,
      status: jsonSerialization['status'] as String?,
      driverNote: jsonSerialization['driverNote'] as String?,
      relaySeatHoldId: jsonSerialization['relaySeatHoldId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RideRequestTable();

  static const db = RideRequestRepository._();

  @override
  int? id;

  /// Linked RideRequestBatch id.
  int batchId;

  /// Target OfferedRoute id.
  int routeId;

  /// Driver user id.
  int driverUserId;

  /// Rider user id.
  int riderUserId;

  /// Match tier: 'direct_overlap' or 'smart_meet_point'.
  String matchTier;

  /// Boarding stop name.
  String pickupStop;

  /// Drop stop name.
  String dropStop;

  /// First requested segment index (inclusive).
  int startSegmentIndex;

  /// Last requested segment index (inclusive).
  int endSegmentIndex;

  /// Formatted pickup ETA (e.g. '08:38').
  String pickupTimeLabel;

  /// Non-commercial fuel-share fare estimate (INR).
  double estimatedFare;

  /// Optional meet-point note for Tier 2 suggestions.
  String? meetPointNote;

  /// Rule-based acceptance probability estimate (25-95).
  int acceptanceProbability;

  /// Acceptance bucket: 'High', 'Good', or 'Low'.
  String acceptanceLabel;

  /// Short plain-English reason for the estimate.
  String acceptanceReason;

  /// Status: 'sent', 'seen', 'accepted', 'declined', 'confirmed', 'auto_released', or 'cancelled'.
  String status;

  /// Optional short note from the driver.
  String? driverNote;

  /// Linked RelaySeatHold id created upon confirmation.
  int? relaySeatHoldId;

  /// Created timestamp.
  DateTime createdAt;

  /// Last updated timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RideRequest copyWith({
    int? id,
    int? batchId,
    int? routeId,
    int? driverUserId,
    int? riderUserId,
    String? matchTier,
    String? pickupStop,
    String? dropStop,
    int? startSegmentIndex,
    int? endSegmentIndex,
    String? pickupTimeLabel,
    double? estimatedFare,
    String? meetPointNote,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
    String? status,
    String? driverNote,
    int? relaySeatHoldId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'batchId': batchId,
      'routeId': routeId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'matchTier': matchTier,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'pickupTimeLabel': pickupTimeLabel,
      'estimatedFare': estimatedFare,
      if (meetPointNote != null) 'meetPointNote': meetPointNote,
      'acceptanceProbability': acceptanceProbability,
      'acceptanceLabel': acceptanceLabel,
      'acceptanceReason': acceptanceReason,
      'status': status,
      if (driverNote != null) 'driverNote': driverNote,
      if (relaySeatHoldId != null) 'relaySeatHoldId': relaySeatHoldId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequest',
      if (id != null) 'id': id,
      'batchId': batchId,
      'routeId': routeId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'matchTier': matchTier,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'pickupTimeLabel': pickupTimeLabel,
      'estimatedFare': estimatedFare,
      if (meetPointNote != null) 'meetPointNote': meetPointNote,
      'acceptanceProbability': acceptanceProbability,
      'acceptanceLabel': acceptanceLabel,
      'acceptanceReason': acceptanceReason,
      'status': status,
      if (driverNote != null) 'driverNote': driverNote,
      if (relaySeatHoldId != null) 'relaySeatHoldId': relaySeatHoldId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RideRequestInclude include() {
    return RideRequestInclude._();
  }

  static RideRequestIncludeList includeList({
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    RideRequestInclude? include,
  }) {
    return RideRequestIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestImpl extends RideRequest {
  _RideRequestImpl({
    int? id,
    required int batchId,
    required int routeId,
    required int driverUserId,
    required int riderUserId,
    required String matchTier,
    required String pickupStop,
    required String dropStop,
    required int startSegmentIndex,
    required int endSegmentIndex,
    required String pickupTimeLabel,
    required double estimatedFare,
    String? meetPointNote,
    required int acceptanceProbability,
    required String acceptanceLabel,
    required String acceptanceReason,
    String? status,
    String? driverNote,
    int? relaySeatHoldId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         batchId: batchId,
         routeId: routeId,
         driverUserId: driverUserId,
         riderUserId: riderUserId,
         matchTier: matchTier,
         pickupStop: pickupStop,
         dropStop: dropStop,
         startSegmentIndex: startSegmentIndex,
         endSegmentIndex: endSegmentIndex,
         pickupTimeLabel: pickupTimeLabel,
         estimatedFare: estimatedFare,
         meetPointNote: meetPointNote,
         acceptanceProbability: acceptanceProbability,
         acceptanceLabel: acceptanceLabel,
         acceptanceReason: acceptanceReason,
         status: status,
         driverNote: driverNote,
         relaySeatHoldId: relaySeatHoldId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RideRequest copyWith({
    Object? id = _Undefined,
    int? batchId,
    int? routeId,
    int? driverUserId,
    int? riderUserId,
    String? matchTier,
    String? pickupStop,
    String? dropStop,
    int? startSegmentIndex,
    int? endSegmentIndex,
    String? pickupTimeLabel,
    double? estimatedFare,
    Object? meetPointNote = _Undefined,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
    String? status,
    Object? driverNote = _Undefined,
    Object? relaySeatHoldId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideRequest(
      id: id is int? ? id : this.id,
      batchId: batchId ?? this.batchId,
      routeId: routeId ?? this.routeId,
      driverUserId: driverUserId ?? this.driverUserId,
      riderUserId: riderUserId ?? this.riderUserId,
      matchTier: matchTier ?? this.matchTier,
      pickupStop: pickupStop ?? this.pickupStop,
      dropStop: dropStop ?? this.dropStop,
      startSegmentIndex: startSegmentIndex ?? this.startSegmentIndex,
      endSegmentIndex: endSegmentIndex ?? this.endSegmentIndex,
      pickupTimeLabel: pickupTimeLabel ?? this.pickupTimeLabel,
      estimatedFare: estimatedFare ?? this.estimatedFare,
      meetPointNote: meetPointNote is String?
          ? meetPointNote
          : this.meetPointNote,
      acceptanceProbability:
          acceptanceProbability ?? this.acceptanceProbability,
      acceptanceLabel: acceptanceLabel ?? this.acceptanceLabel,
      acceptanceReason: acceptanceReason ?? this.acceptanceReason,
      status: status ?? this.status,
      driverNote: driverNote is String? ? driverNote : this.driverNote,
      relaySeatHoldId: relaySeatHoldId is int?
          ? relaySeatHoldId
          : this.relaySeatHoldId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RideRequestUpdateTable extends _is.UpdateTable<RideRequestTable> {
  RideRequestUpdateTable(super.table);

  _is.ColumnValue<int, int> batchId(int value) => _is.ColumnValue(
    table.batchId,
    value,
  );

  _is.ColumnValue<int, int> routeId(int value) => _is.ColumnValue(
    table.routeId,
    value,
  );

  _is.ColumnValue<int, int> driverUserId(int value) => _is.ColumnValue(
    table.driverUserId,
    value,
  );

  _is.ColumnValue<int, int> riderUserId(int value) => _is.ColumnValue(
    table.riderUserId,
    value,
  );

  _is.ColumnValue<String, String> matchTier(String value) => _is.ColumnValue(
    table.matchTier,
    value,
  );

  _is.ColumnValue<String, String> pickupStop(String value) => _is.ColumnValue(
    table.pickupStop,
    value,
  );

  _is.ColumnValue<String, String> dropStop(String value) => _is.ColumnValue(
    table.dropStop,
    value,
  );

  _is.ColumnValue<int, int> startSegmentIndex(int value) => _is.ColumnValue(
    table.startSegmentIndex,
    value,
  );

  _is.ColumnValue<int, int> endSegmentIndex(int value) => _is.ColumnValue(
    table.endSegmentIndex,
    value,
  );

  _is.ColumnValue<String, String> pickupTimeLabel(String value) =>
      _is.ColumnValue(
        table.pickupTimeLabel,
        value,
      );

  _is.ColumnValue<double, double> estimatedFare(double value) =>
      _is.ColumnValue(
        table.estimatedFare,
        value,
      );

  _is.ColumnValue<String, String> meetPointNote(String? value) =>
      _is.ColumnValue(
        table.meetPointNote,
        value,
      );

  _is.ColumnValue<int, int> acceptanceProbability(int value) => _is.ColumnValue(
    table.acceptanceProbability,
    value,
  );

  _is.ColumnValue<String, String> acceptanceLabel(String value) =>
      _is.ColumnValue(
        table.acceptanceLabel,
        value,
      );

  _is.ColumnValue<String, String> acceptanceReason(String value) =>
      _is.ColumnValue(
        table.acceptanceReason,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> driverNote(String? value) => _is.ColumnValue(
    table.driverNote,
    value,
  );

  _is.ColumnValue<int, int> relaySeatHoldId(int? value) => _is.ColumnValue(
    table.relaySeatHoldId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class RideRequestTable extends _is.Table<int?> {
  RideRequestTable({super.tableRelation}) : super(tableName: 'ride_request') {
    updateTable = RideRequestUpdateTable(this);
    batchId = _is.ColumnInt(
      'batchId',
      this,
    );
    routeId = _is.ColumnInt(
      'routeId',
      this,
    );
    driverUserId = _is.ColumnInt(
      'driverUserId',
      this,
    );
    riderUserId = _is.ColumnInt(
      'riderUserId',
      this,
    );
    matchTier = _is.ColumnString(
      'matchTier',
      this,
    );
    pickupStop = _is.ColumnString(
      'pickupStop',
      this,
    );
    dropStop = _is.ColumnString(
      'dropStop',
      this,
    );
    startSegmentIndex = _is.ColumnInt(
      'startSegmentIndex',
      this,
    );
    endSegmentIndex = _is.ColumnInt(
      'endSegmentIndex',
      this,
    );
    pickupTimeLabel = _is.ColumnString(
      'pickupTimeLabel',
      this,
    );
    estimatedFare = _is.ColumnDouble(
      'estimatedFare',
      this,
    );
    meetPointNote = _is.ColumnString(
      'meetPointNote',
      this,
    );
    acceptanceProbability = _is.ColumnInt(
      'acceptanceProbability',
      this,
    );
    acceptanceLabel = _is.ColumnString(
      'acceptanceLabel',
      this,
    );
    acceptanceReason = _is.ColumnString(
      'acceptanceReason',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
      hasDefault: true,
    );
    driverNote = _is.ColumnString(
      'driverNote',
      this,
    );
    relaySeatHoldId = _is.ColumnInt(
      'relaySeatHoldId',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final RideRequestUpdateTable updateTable;

  /// Linked RideRequestBatch id.
  late final _is.ColumnInt batchId;

  /// Target OfferedRoute id.
  late final _is.ColumnInt routeId;

  /// Driver user id.
  late final _is.ColumnInt driverUserId;

  /// Rider user id.
  late final _is.ColumnInt riderUserId;

  /// Match tier: 'direct_overlap' or 'smart_meet_point'.
  late final _is.ColumnString matchTier;

  /// Boarding stop name.
  late final _is.ColumnString pickupStop;

  /// Drop stop name.
  late final _is.ColumnString dropStop;

  /// First requested segment index (inclusive).
  late final _is.ColumnInt startSegmentIndex;

  /// Last requested segment index (inclusive).
  late final _is.ColumnInt endSegmentIndex;

  /// Formatted pickup ETA (e.g. '08:38').
  late final _is.ColumnString pickupTimeLabel;

  /// Non-commercial fuel-share fare estimate (INR).
  late final _is.ColumnDouble estimatedFare;

  /// Optional meet-point note for Tier 2 suggestions.
  late final _is.ColumnString meetPointNote;

  /// Rule-based acceptance probability estimate (25-95).
  late final _is.ColumnInt acceptanceProbability;

  /// Acceptance bucket: 'High', 'Good', or 'Low'.
  late final _is.ColumnString acceptanceLabel;

  /// Short plain-English reason for the estimate.
  late final _is.ColumnString acceptanceReason;

  /// Status: 'sent', 'seen', 'accepted', 'declined', 'confirmed', 'auto_released', or 'cancelled'.
  late final _is.ColumnString status;

  /// Optional short note from the driver.
  late final _is.ColumnString driverNote;

  /// Linked RelaySeatHold id created upon confirmation.
  late final _is.ColumnInt relaySeatHoldId;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last updated timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    batchId,
    routeId,
    driverUserId,
    riderUserId,
    matchTier,
    pickupStop,
    dropStop,
    startSegmentIndex,
    endSegmentIndex,
    pickupTimeLabel,
    estimatedFare,
    meetPointNote,
    acceptanceProbability,
    acceptanceLabel,
    acceptanceReason,
    status,
    driverNote,
    relaySeatHoldId,
    createdAt,
    updatedAt,
  ];
}

class RideRequestInclude extends _is.IncludeObject {
  RideRequestInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RideRequest.t;
}

class RideRequestIncludeList extends _is.IncludeList {
  RideRequestIncludeList._({
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RideRequest.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RideRequest.t;
}

class RideRequestRepository {
  const RideRequestRepository._();

  /// Returns a list of [RideRequest]s matching the given query parameters.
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
  Future<List<RideRequest>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RideRequest]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RideRequest.t`.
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
  _ida.Stream<List<RideRequest>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RideRequest] matching the given query parameters.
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
  Future<RideRequest?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RideRequest>(
      where: where?.call(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RideRequest] by its [id] or null if no such row exists.
  Future<RideRequest?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RideRequest>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RideRequest]s in the list and returns the inserted rows.
  ///
  /// The returned [RideRequest]s will have their `id` fields set.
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
  Future<List<RideRequest>> insert(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RideRequest>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RideRequest] and returns the inserted row.
  ///
  /// The returned [RideRequest] will have its `id` field set.
  Future<RideRequest> insertRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RideRequest>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RideRequest]s in the list and returns the resulting rows.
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
  /// The returned [RideRequest]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> upsert(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    required _is.ColumnSelections<RideRequestTable> conflictColumns,
    _is.ColumnSelections<RideRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RideRequest>(
      rows,
      conflictColumns: conflictColumns(RideRequest.t),
      updateColumns: updateColumns?.call(RideRequest.t),
      updateWhere: updateWhere?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RideRequest] and returns the resulting row.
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
  /// The returned [RideRequest] will have its `id` field set.
  Future<RideRequest?> upsertRow(
    _is.DatabaseSession session,
    RideRequest row, {
    required _is.ColumnSelections<RideRequestTable> conflictColumns,
    _is.ColumnSelections<RideRequestTable>? updateColumns,
    _is.WhereExpressionBuilder<RideRequestTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RideRequest>(
      row,
      conflictColumns: conflictColumns(RideRequest.t),
      updateColumns: updateColumns?.call(RideRequest.t),
      updateWhere: updateWhere?.call(RideRequest.t),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequest]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> update(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.ColumnSelections<RideRequestTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RideRequest>(
      rows,
      columns: columns?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RideRequest]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RideRequest> updateRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.ColumnSelections<RideRequestTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RideRequest>(
      row,
      columns: columns?.call(RideRequest.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RideRequest] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RideRequest?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RideRequestUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RideRequest>(
      id,
      columnValues: columnValues(RideRequest.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RideRequest]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RideRequest>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RideRequestUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RideRequest>(
      columnValues: columnValues(RideRequest.t.updateTable),
      where: where(RideRequest.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RideRequest]s in the list and returns the deleted rows.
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
  Future<List<RideRequest>> delete(
    _is.DatabaseSession session,
    List<RideRequest> rows, {
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RideRequest>(
      rows,
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RideRequest].
  Future<RideRequest> deleteRow(
    _is.DatabaseSession session,
    RideRequest row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RideRequest>(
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
  Future<List<RideRequest>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    _is.OrderByBuilder<RideRequestTable>? orderBy,
    _is.OrderByListBuilder<RideRequestTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RideRequest>(
      where: where(RideRequest.t),
      orderBy: orderBy?.call(RideRequest.t),
      orderByList: orderByList?.call(RideRequest.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RideRequestTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RideRequest>(
      where: where?.call(RideRequest.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RideRequest] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RideRequestTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RideRequest>(
      where: where(RideRequest.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
