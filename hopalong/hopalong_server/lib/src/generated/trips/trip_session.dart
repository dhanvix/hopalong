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

/// Active trip session created when a booking is confirmed.
/// Holds live corridor position, rotating QR secret (server-side only),
/// masked proxy state, and completion privacy timestamps.
abstract class TripSession
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TripSession._({
    this.id,
    required this.requestId,
    required this.batchId,
    required this.routeId,
    required this.driverUserId,
    required this.riderUserId,
    required this.pickupStop,
    required this.dropStop,
    required this.vehicleLabel,
    this.vehiclePlateMasked,
    String? tripStatus,
    this.pickupQrSecret,
    int? currentStopIndex,
    required this.driverLat,
    required this.driverLng,
    required this.riderLat,
    required this.riderLng,
    int? estimatedEtaMinutes,
    required this.maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    this.pickupVerifiedAt,
    this.startedAt,
    this.completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : tripStatus = tripStatus ?? 'awaiting_pickup',
       currentStopIndex = currentStopIndex ?? 0,
       estimatedEtaMinutes = estimatedEtaMinutes ?? 0,
       maskedLineActive = maskedLineActive ?? true,
       chatActive = chatActive ?? true,
       gpsCheckPassed = gpsCheckPassed ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory TripSession({
    int? id,
    required int requestId,
    required int batchId,
    required int routeId,
    required int driverUserId,
    required int riderUserId,
    required String pickupStop,
    required String dropStop,
    required String vehicleLabel,
    String? vehiclePlateMasked,
    String? tripStatus,
    String? pickupQrSecret,
    int? currentStopIndex,
    required double driverLat,
    required double driverLng,
    required double riderLat,
    required double riderLng,
    int? estimatedEtaMinutes,
    required String maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    DateTime? pickupVerifiedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _TripSessionImpl;

  factory TripSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripSession(
      id: jsonSerialization['id'] as int?,
      requestId: jsonSerialization['requestId'] as int,
      batchId: jsonSerialization['batchId'] as int,
      routeId: jsonSerialization['routeId'] as int,
      driverUserId: jsonSerialization['driverUserId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      vehicleLabel: jsonSerialization['vehicleLabel'] as String,
      vehiclePlateMasked: jsonSerialization['vehiclePlateMasked'] as String?,
      tripStatus: jsonSerialization['tripStatus'] as String?,
      pickupQrSecret: jsonSerialization['pickupQrSecret'] as String?,
      currentStopIndex: jsonSerialization['currentStopIndex'] as int?,
      driverLat: (jsonSerialization['driverLat'] as num).toDouble(),
      driverLng: (jsonSerialization['driverLng'] as num).toDouble(),
      riderLat: (jsonSerialization['riderLat'] as num).toDouble(),
      riderLng: (jsonSerialization['riderLng'] as num).toDouble(),
      estimatedEtaMinutes: jsonSerialization['estimatedEtaMinutes'] as int?,
      maskedLineDisplay: jsonSerialization['maskedLineDisplay'] as String,
      maskedLineActive: jsonSerialization['maskedLineActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['maskedLineActive'],
            ),
      chatActive: jsonSerialization['chatActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['chatActive']),
      gpsCheckPassed: jsonSerialization['gpsCheckPassed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['gpsCheckPassed']),
      pickupVerifiedAt: jsonSerialization['pickupVerifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['pickupVerifiedAt'],
            ),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = TripSessionTable();

  static const db = TripSessionRepository._();

  @override
  int? id;

  /// Linked confirmed RideRequest id (one trip per request).
  int requestId;

  /// Linked RideRequestBatch id.
  int batchId;

  /// Linked OfferedRoute id.
  int routeId;

  /// Driver user id.
  int driverUserId;

  /// Rider user id.
  int riderUserId;

  /// Pickup stop name.
  String pickupStop;

  /// Drop stop name.
  String dropStop;

  /// Vehicle display label (e.g. 'Car' or 'Bike').
  String vehicleLabel;

  /// Masked vehicle plate reference (e.g. 'TS 09 •• 4821').
  String? vehiclePlateMasked;

  /// Status: 'awaiting_pickup', 'in_ride', 'completed', or 'cancelled'.
  String tripStatus;

  /// Random secret for 30s rotating QR (never exposed in client DTOs; cleared on drop-off).
  String? pickupQrSecret;

  /// Current stop index along the route stops list.
  int currentStopIndex;

  /// Live driver latitude.
  double driverLat;

  /// Live driver longitude.
  double driverLng;

  /// Rider pickup latitude.
  double riderLat;

  /// Rider pickup longitude.
  double riderLng;

  /// Estimated minutes remaining until drop-off.
  int estimatedEtaMinutes;

  /// Demo masked proxy line (e.g. '+91 80-4800-XXXX').
  String maskedLineDisplay;

  /// Whether the masked proxy line is active.
  bool maskedLineActive;

  /// Whether temporary trip chat is active.
  bool chatActive;

  /// Whether the GPS proximity check passed at pickup.
  bool gpsCheckPassed;

  /// Timestamp when pickup QR + GPS succeeded.
  DateTime? pickupVerifiedAt;

  /// Timestamp when ride transitioned to in_ride.
  DateTime? startedAt;

  /// Timestamp when trip completed.
  DateTime? completedAt;

  /// Created timestamp.
  DateTime createdAt;

  /// Last updated timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TripSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TripSession copyWith({
    int? id,
    int? requestId,
    int? batchId,
    int? routeId,
    int? driverUserId,
    int? riderUserId,
    String? pickupStop,
    String? dropStop,
    String? vehicleLabel,
    String? vehiclePlateMasked,
    String? tripStatus,
    String? pickupQrSecret,
    int? currentStopIndex,
    double? driverLat,
    double? driverLng,
    double? riderLat,
    double? riderLng,
    int? estimatedEtaMinutes,
    String? maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    DateTime? pickupVerifiedAt = const _is.$UndefinedDateTime(),
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripSession',
      if (id != null) 'id': id,
      'requestId': requestId,
      'batchId': batchId,
      'routeId': routeId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'vehicleLabel': vehicleLabel,
      if (vehiclePlateMasked != null) 'vehiclePlateMasked': vehiclePlateMasked,
      'tripStatus': tripStatus,
      if (pickupQrSecret != null) 'pickupQrSecret': pickupQrSecret,
      'currentStopIndex': currentStopIndex,
      'driverLat': driverLat,
      'driverLng': driverLng,
      'riderLat': riderLat,
      'riderLng': riderLng,
      'estimatedEtaMinutes': estimatedEtaMinutes,
      'maskedLineDisplay': maskedLineDisplay,
      'maskedLineActive': maskedLineActive,
      'chatActive': chatActive,
      'gpsCheckPassed': gpsCheckPassed,
      if (pickupVerifiedAt != null)
        'pickupVerifiedAt': pickupVerifiedAt?.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripSession',
      if (id != null) 'id': id,
      'requestId': requestId,
      'batchId': batchId,
      'routeId': routeId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'pickupStop': pickupStop,
      'dropStop': dropStop,
      'vehicleLabel': vehicleLabel,
      if (vehiclePlateMasked != null) 'vehiclePlateMasked': vehiclePlateMasked,
      'tripStatus': tripStatus,
      'currentStopIndex': currentStopIndex,
      'driverLat': driverLat,
      'driverLng': driverLng,
      'riderLat': riderLat,
      'riderLng': riderLng,
      'estimatedEtaMinutes': estimatedEtaMinutes,
      'maskedLineDisplay': maskedLineDisplay,
      'maskedLineActive': maskedLineActive,
      'chatActive': chatActive,
      'gpsCheckPassed': gpsCheckPassed,
      if (pickupVerifiedAt != null)
        'pickupVerifiedAt': pickupVerifiedAt?.toJson(),
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static TripSessionInclude include() {
    return TripSessionInclude._();
  }

  static TripSessionIncludeList includeList({
    _is.WhereExpressionBuilder<TripSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    TripSessionInclude? include,
  }) {
    return TripSessionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripSessionImpl extends TripSession {
  _TripSessionImpl({
    int? id,
    required int requestId,
    required int batchId,
    required int routeId,
    required int driverUserId,
    required int riderUserId,
    required String pickupStop,
    required String dropStop,
    required String vehicleLabel,
    String? vehiclePlateMasked,
    String? tripStatus,
    String? pickupQrSecret,
    int? currentStopIndex,
    required double driverLat,
    required double driverLng,
    required double riderLat,
    required double riderLng,
    int? estimatedEtaMinutes,
    required String maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    DateTime? pickupVerifiedAt,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         requestId: requestId,
         batchId: batchId,
         routeId: routeId,
         driverUserId: driverUserId,
         riderUserId: riderUserId,
         pickupStop: pickupStop,
         dropStop: dropStop,
         vehicleLabel: vehicleLabel,
         vehiclePlateMasked: vehiclePlateMasked,
         tripStatus: tripStatus,
         pickupQrSecret: pickupQrSecret,
         currentStopIndex: currentStopIndex,
         driverLat: driverLat,
         driverLng: driverLng,
         riderLat: riderLat,
         riderLng: riderLng,
         estimatedEtaMinutes: estimatedEtaMinutes,
         maskedLineDisplay: maskedLineDisplay,
         maskedLineActive: maskedLineActive,
         chatActive: chatActive,
         gpsCheckPassed: gpsCheckPassed,
         pickupVerifiedAt: pickupVerifiedAt,
         startedAt: startedAt,
         completedAt: completedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [TripSession]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TripSession copyWith({
    Object? id = _Undefined,
    int? requestId,
    int? batchId,
    int? routeId,
    int? driverUserId,
    int? riderUserId,
    String? pickupStop,
    String? dropStop,
    String? vehicleLabel,
    Object? vehiclePlateMasked = _Undefined,
    String? tripStatus,
    Object? pickupQrSecret = _Undefined,
    int? currentStopIndex,
    double? driverLat,
    double? driverLng,
    double? riderLat,
    double? riderLng,
    int? estimatedEtaMinutes,
    String? maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    DateTime? pickupVerifiedAt = const _is.$UndefinedDateTime(),
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? completedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TripSession(
      id: id is int? ? id : this.id,
      requestId: requestId ?? this.requestId,
      batchId: batchId ?? this.batchId,
      routeId: routeId ?? this.routeId,
      driverUserId: driverUserId ?? this.driverUserId,
      riderUserId: riderUserId ?? this.riderUserId,
      pickupStop: pickupStop ?? this.pickupStop,
      dropStop: dropStop ?? this.dropStop,
      vehicleLabel: vehicleLabel ?? this.vehicleLabel,
      vehiclePlateMasked: vehiclePlateMasked is String?
          ? vehiclePlateMasked
          : this.vehiclePlateMasked,
      tripStatus: tripStatus ?? this.tripStatus,
      pickupQrSecret: pickupQrSecret is String?
          ? pickupQrSecret
          : this.pickupQrSecret,
      currentStopIndex: currentStopIndex ?? this.currentStopIndex,
      driverLat: driverLat ?? this.driverLat,
      driverLng: driverLng ?? this.driverLng,
      riderLat: riderLat ?? this.riderLat,
      riderLng: riderLng ?? this.riderLng,
      estimatedEtaMinutes: estimatedEtaMinutes ?? this.estimatedEtaMinutes,
      maskedLineDisplay: maskedLineDisplay ?? this.maskedLineDisplay,
      maskedLineActive: maskedLineActive ?? this.maskedLineActive,
      chatActive: chatActive ?? this.chatActive,
      gpsCheckPassed: gpsCheckPassed ?? this.gpsCheckPassed,
      pickupVerifiedAt: pickupVerifiedAt is _is.UndefinedSentinel
          ? this.pickupVerifiedAt
          : pickupVerifiedAt,
      startedAt: startedAt is _is.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      completedAt: completedAt is _is.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TripSessionUpdateTable extends _is.UpdateTable<TripSessionTable> {
  TripSessionUpdateTable(super.table);

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
    value,
  );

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

  _is.ColumnValue<String, String> pickupStop(String value) => _is.ColumnValue(
    table.pickupStop,
    value,
  );

  _is.ColumnValue<String, String> dropStop(String value) => _is.ColumnValue(
    table.dropStop,
    value,
  );

  _is.ColumnValue<String, String> vehicleLabel(String value) => _is.ColumnValue(
    table.vehicleLabel,
    value,
  );

  _is.ColumnValue<String, String> vehiclePlateMasked(String? value) =>
      _is.ColumnValue(
        table.vehiclePlateMasked,
        value,
      );

  _is.ColumnValue<String, String> tripStatus(String value) => _is.ColumnValue(
    table.tripStatus,
    value,
  );

  _is.ColumnValue<String, String> pickupQrSecret(String? value) =>
      _is.ColumnValue(
        table.pickupQrSecret,
        value,
      );

  _is.ColumnValue<int, int> currentStopIndex(int value) => _is.ColumnValue(
    table.currentStopIndex,
    value,
  );

  _is.ColumnValue<double, double> driverLat(double value) => _is.ColumnValue(
    table.driverLat,
    value,
  );

  _is.ColumnValue<double, double> driverLng(double value) => _is.ColumnValue(
    table.driverLng,
    value,
  );

  _is.ColumnValue<double, double> riderLat(double value) => _is.ColumnValue(
    table.riderLat,
    value,
  );

  _is.ColumnValue<double, double> riderLng(double value) => _is.ColumnValue(
    table.riderLng,
    value,
  );

  _is.ColumnValue<int, int> estimatedEtaMinutes(int value) => _is.ColumnValue(
    table.estimatedEtaMinutes,
    value,
  );

  _is.ColumnValue<String, String> maskedLineDisplay(String value) =>
      _is.ColumnValue(
        table.maskedLineDisplay,
        value,
      );

  _is.ColumnValue<bool, bool> maskedLineActive(bool value) => _is.ColumnValue(
    table.maskedLineActive,
    value,
  );

  _is.ColumnValue<bool, bool> chatActive(bool value) => _is.ColumnValue(
    table.chatActive,
    value,
  );

  _is.ColumnValue<bool, bool> gpsCheckPassed(bool value) => _is.ColumnValue(
    table.gpsCheckPassed,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> pickupVerifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.pickupVerifiedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime? value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _is.ColumnValue(
        table.completedAt,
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

class TripSessionTable extends _is.Table<int?> {
  TripSessionTable({super.tableRelation}) : super(tableName: 'trip_session') {
    updateTable = TripSessionUpdateTable(this);
    requestId = _is.ColumnInt(
      'requestId',
      this,
    );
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
    pickupStop = _is.ColumnString(
      'pickupStop',
      this,
    );
    dropStop = _is.ColumnString(
      'dropStop',
      this,
    );
    vehicleLabel = _is.ColumnString(
      'vehicleLabel',
      this,
    );
    vehiclePlateMasked = _is.ColumnString(
      'vehiclePlateMasked',
      this,
    );
    tripStatus = _is.ColumnString(
      'tripStatus',
      this,
      hasDefault: true,
    );
    pickupQrSecret = _is.ColumnString(
      'pickupQrSecret',
      this,
    );
    currentStopIndex = _is.ColumnInt(
      'currentStopIndex',
      this,
      hasDefault: true,
    );
    driverLat = _is.ColumnDouble(
      'driverLat',
      this,
    );
    driverLng = _is.ColumnDouble(
      'driverLng',
      this,
    );
    riderLat = _is.ColumnDouble(
      'riderLat',
      this,
    );
    riderLng = _is.ColumnDouble(
      'riderLng',
      this,
    );
    estimatedEtaMinutes = _is.ColumnInt(
      'estimatedEtaMinutes',
      this,
      hasDefault: true,
    );
    maskedLineDisplay = _is.ColumnString(
      'maskedLineDisplay',
      this,
    );
    maskedLineActive = _is.ColumnBool(
      'maskedLineActive',
      this,
      hasDefault: true,
    );
    chatActive = _is.ColumnBool(
      'chatActive',
      this,
      hasDefault: true,
    );
    gpsCheckPassed = _is.ColumnBool(
      'gpsCheckPassed',
      this,
      hasDefault: true,
    );
    pickupVerifiedAt = _is.ColumnDateTime(
      'pickupVerifiedAt',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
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

  late final TripSessionUpdateTable updateTable;

  /// Linked confirmed RideRequest id (one trip per request).
  late final _is.ColumnInt requestId;

  /// Linked RideRequestBatch id.
  late final _is.ColumnInt batchId;

  /// Linked OfferedRoute id.
  late final _is.ColumnInt routeId;

  /// Driver user id.
  late final _is.ColumnInt driverUserId;

  /// Rider user id.
  late final _is.ColumnInt riderUserId;

  /// Pickup stop name.
  late final _is.ColumnString pickupStop;

  /// Drop stop name.
  late final _is.ColumnString dropStop;

  /// Vehicle display label (e.g. 'Car' or 'Bike').
  late final _is.ColumnString vehicleLabel;

  /// Masked vehicle plate reference (e.g. 'TS 09 •• 4821').
  late final _is.ColumnString vehiclePlateMasked;

  /// Status: 'awaiting_pickup', 'in_ride', 'completed', or 'cancelled'.
  late final _is.ColumnString tripStatus;

  /// Random secret for 30s rotating QR (never exposed in client DTOs; cleared on drop-off).
  late final _is.ColumnString pickupQrSecret;

  /// Current stop index along the route stops list.
  late final _is.ColumnInt currentStopIndex;

  /// Live driver latitude.
  late final _is.ColumnDouble driverLat;

  /// Live driver longitude.
  late final _is.ColumnDouble driverLng;

  /// Rider pickup latitude.
  late final _is.ColumnDouble riderLat;

  /// Rider pickup longitude.
  late final _is.ColumnDouble riderLng;

  /// Estimated minutes remaining until drop-off.
  late final _is.ColumnInt estimatedEtaMinutes;

  /// Demo masked proxy line (e.g. '+91 80-4800-XXXX').
  late final _is.ColumnString maskedLineDisplay;

  /// Whether the masked proxy line is active.
  late final _is.ColumnBool maskedLineActive;

  /// Whether temporary trip chat is active.
  late final _is.ColumnBool chatActive;

  /// Whether the GPS proximity check passed at pickup.
  late final _is.ColumnBool gpsCheckPassed;

  /// Timestamp when pickup QR + GPS succeeded.
  late final _is.ColumnDateTime pickupVerifiedAt;

  /// Timestamp when ride transitioned to in_ride.
  late final _is.ColumnDateTime startedAt;

  /// Timestamp when trip completed.
  late final _is.ColumnDateTime completedAt;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last updated timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    requestId,
    batchId,
    routeId,
    driverUserId,
    riderUserId,
    pickupStop,
    dropStop,
    vehicleLabel,
    vehiclePlateMasked,
    tripStatus,
    pickupQrSecret,
    currentStopIndex,
    driverLat,
    driverLng,
    riderLat,
    riderLng,
    estimatedEtaMinutes,
    maskedLineDisplay,
    maskedLineActive,
    chatActive,
    gpsCheckPassed,
    pickupVerifiedAt,
    startedAt,
    completedAt,
    createdAt,
    updatedAt,
  ];
}

class TripSessionInclude extends _is.IncludeObject {
  TripSessionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TripSession.t;
}

class TripSessionIncludeList extends _is.IncludeList {
  TripSessionIncludeList._({
    _is.WhereExpressionBuilder<TripSessionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TripSession.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TripSession.t;
}

class TripSessionRepository {
  const TripSessionRepository._();

  /// Returns a list of [TripSession]s matching the given query parameters.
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
  Future<List<TripSession>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TripSession>(
      where: where?.call(TripSession.t),
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TripSession]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TripSession.t`.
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
  _ida.Stream<List<TripSession>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripSessionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TripSession>(
      where: where?.call(TripSession.t),
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TripSession] matching the given query parameters.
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
  Future<TripSession?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripSessionTable>? where,
    int? offset,
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TripSession>(
      where: where?.call(TripSession.t),
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TripSession] by its [id] or null if no such row exists.
  Future<TripSession?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TripSession>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TripSession]s in the list and returns the inserted rows.
  ///
  /// The returned [TripSession]s will have their `id` fields set.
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
  Future<List<TripSession>> insert(
    _is.DatabaseSession session,
    List<TripSession> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TripSession>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TripSession] and returns the inserted row.
  ///
  /// The returned [TripSession] will have its `id` field set.
  Future<TripSession> insertRow(
    _is.DatabaseSession session,
    TripSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TripSession>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TripSession]s in the list and returns the resulting rows.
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
  /// The returned [TripSession]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripSession>> upsert(
    _is.DatabaseSession session,
    List<TripSession> rows, {
    required _is.ColumnSelections<TripSessionTable> conflictColumns,
    _is.ColumnSelections<TripSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<TripSessionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TripSession>(
      rows,
      conflictColumns: conflictColumns(TripSession.t),
      updateColumns: updateColumns?.call(TripSession.t),
      updateWhere: updateWhere?.call(TripSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TripSession] and returns the resulting row.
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
  /// The returned [TripSession] will have its `id` field set.
  Future<TripSession?> upsertRow(
    _is.DatabaseSession session,
    TripSession row, {
    required _is.ColumnSelections<TripSessionTable> conflictColumns,
    _is.ColumnSelections<TripSessionTable>? updateColumns,
    _is.WhereExpressionBuilder<TripSessionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TripSession>(
      row,
      conflictColumns: conflictColumns(TripSession.t),
      updateColumns: updateColumns?.call(TripSession.t),
      updateWhere: updateWhere?.call(TripSession.t),
      transaction: transaction,
    );
  }

  /// Updates all [TripSession]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripSession>> update(
    _is.DatabaseSession session,
    List<TripSession> rows, {
    _is.ColumnSelections<TripSessionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TripSession>(
      rows,
      columns: columns?.call(TripSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TripSession]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TripSession> updateRow(
    _is.DatabaseSession session,
    TripSession row, {
    _is.ColumnSelections<TripSessionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TripSession>(
      row,
      columns: columns?.call(TripSession.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TripSession] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TripSession?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TripSessionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TripSession>(
      id,
      columnValues: columnValues(TripSession.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TripSession]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TripSession>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TripSessionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TripSessionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TripSession>(
      columnValues: columnValues(TripSession.t.updateTable),
      where: where(TripSession.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TripSession]s in the list and returns the deleted rows.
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
  Future<List<TripSession>> delete(
    _is.DatabaseSession session,
    List<TripSession> rows, {
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TripSession>(
      rows,
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TripSession].
  Future<TripSession> deleteRow(
    _is.DatabaseSession session,
    TripSession row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TripSession>(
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
  Future<List<TripSession>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripSessionTable> where,
    _is.OrderByBuilder<TripSessionTable>? orderBy,
    _is.OrderByListBuilder<TripSessionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TripSession>(
      where: where(TripSession.t),
      orderBy: orderBy?.call(TripSession.t),
      orderByList: orderByList?.call(TripSession.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TripSessionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TripSession>(
      where: where?.call(TripSession.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TripSession] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TripSessionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TripSession>(
      where: where(TripSession.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
