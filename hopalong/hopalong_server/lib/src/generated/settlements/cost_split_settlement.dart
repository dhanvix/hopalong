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

/// Post-trip cost-split settlement and P2P UPI payment tracking.
abstract class CostSplitSettlement
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CostSplitSettlement._({
    this.id,
    required this.tripId,
    required this.requestId,
    required this.driverUserId,
    required this.riderUserId,
    required this.vehicleType,
    this.bikeCategory,
    required this.distanceKm,
    required this.passengerCount,
    required this.totalPeople,
    required this.vehicleCostPerKm,
    required this.baseCostPerKm,
    required this.platformFeePerKm,
    required this.totalPerPassengerPerKm,
    required this.totalTripFarePerPassenger,
    required this.totalPlatformFee,
    required this.totalDriverPayout,
    this.nextPassengerPreviewFare,
    required this.upiIdDemo,
    required this.upiPayUri,
    String? paymentStatus,
    this.paymentMethod,
    this.gatewayOrderId,
    this.gatewayPaymentId,
    this.gatewayStatus,
    this.upiRefLast4,
    this.markedPaidAt,
    this.confirmedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : paymentStatus = paymentStatus ?? 'pending',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory CostSplitSettlement({
    int? id,
    required int tripId,
    required int requestId,
    required int driverUserId,
    required int riderUserId,
    required String vehicleType,
    String? bikeCategory,
    required double distanceKm,
    required int passengerCount,
    required int totalPeople,
    required double vehicleCostPerKm,
    required double baseCostPerKm,
    required double platformFeePerKm,
    required double totalPerPassengerPerKm,
    required double totalTripFarePerPassenger,
    required double totalPlatformFee,
    required double totalDriverPayout,
    double? nextPassengerPreviewFare,
    required String upiIdDemo,
    required String upiPayUri,
    String? paymentStatus,
    String? paymentMethod,
    String? gatewayOrderId,
    String? gatewayPaymentId,
    String? gatewayStatus,
    String? upiRefLast4,
    DateTime? markedPaidAt,
    DateTime? confirmedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _CostSplitSettlementImpl;

  factory CostSplitSettlement.fromJson(Map<String, dynamic> jsonSerialization) {
    return CostSplitSettlement(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int,
      requestId: jsonSerialization['requestId'] as int,
      driverUserId: jsonSerialization['driverUserId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      vehicleType: jsonSerialization['vehicleType'] as String,
      bikeCategory: jsonSerialization['bikeCategory'] as String?,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      passengerCount: jsonSerialization['passengerCount'] as int,
      totalPeople: jsonSerialization['totalPeople'] as int,
      vehicleCostPerKm: (jsonSerialization['vehicleCostPerKm'] as num)
          .toDouble(),
      baseCostPerKm: (jsonSerialization['baseCostPerKm'] as num).toDouble(),
      platformFeePerKm: (jsonSerialization['platformFeePerKm'] as num)
          .toDouble(),
      totalPerPassengerPerKm:
          (jsonSerialization['totalPerPassengerPerKm'] as num).toDouble(),
      totalTripFarePerPassenger:
          (jsonSerialization['totalTripFarePerPassenger'] as num).toDouble(),
      totalPlatformFee: (jsonSerialization['totalPlatformFee'] as num)
          .toDouble(),
      totalDriverPayout: (jsonSerialization['totalDriverPayout'] as num)
          .toDouble(),
      nextPassengerPreviewFare:
          (jsonSerialization['nextPassengerPreviewFare'] as num?)?.toDouble(),
      upiIdDemo: jsonSerialization['upiIdDemo'] as String,
      upiPayUri: jsonSerialization['upiPayUri'] as String,
      paymentStatus: jsonSerialization['paymentStatus'] as String?,
      paymentMethod: jsonSerialization['paymentMethod'] as String?,
      gatewayOrderId: jsonSerialization['gatewayOrderId'] as String?,
      gatewayPaymentId: jsonSerialization['gatewayPaymentId'] as String?,
      gatewayStatus: jsonSerialization['gatewayStatus'] as String?,
      upiRefLast4: jsonSerialization['upiRefLast4'] as String?,
      markedPaidAt: jsonSerialization['markedPaidAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['markedPaidAt'],
            ),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = CostSplitSettlementTable();

  static const db = CostSplitSettlementRepository._();

  @override
  int? id;

  /// Linked TripSession id (unique per trip).
  int tripId;

  /// Linked RideRequest id.
  int requestId;

  /// Driver user id.
  int driverUserId;

  /// Rider user id.
  int riderUserId;

  /// Vehicle type: 'car' or 'bike'.
  String vehicleType;

  /// Bike category ('average', 'commuter', 'scooter', 'cruiser') or null for car.
  String? bikeCategory;

  /// Trip distance in km.
  double distanceKm;

  /// Paying passenger count (excluding driver).
  int passengerCount;

  /// Total people sharing vehicle cost (1 driver + passengerCount).
  int totalPeople;

  /// Fixed vehicle total cost per km (e.g. 14.0 car, 4.71 avg bike).
  double vehicleCostPerKm;

  /// Base share per person per km (excluding platform fee).
  double baseCostPerKm;

  /// 10% platform fee per passenger per km.
  double platformFeePerKm;

  /// Total per passenger per km (base + 10% fee).
  double totalPerPassengerPerKm;

  /// Total trip fare per paying passenger (INR).
  double totalTripFarePerPassenger;

  /// Total platform fee across all paying passengers (INR).
  double totalPlatformFee;

  /// Total amount received by the driver from all passengers (INR).
  double totalDriverPayout;

  /// For cars with < 4 passengers: fare per passenger if 1 more joins.
  double? nextPassengerPreviewFare;

  /// Demo P2P UPI handle.
  String upiIdDemo;

  /// Standard upi://pay URI.
  String upiPayUri;

  /// Status: 'pending', 'marked_paid', 'confirmed', or 'disputed'.
  String paymentStatus;

  /// Payment method: 'in_app_demo' or 'upi_manual'.
  String? paymentMethod;

  /// Demo gateway order id (e.g. 'order_demo_...').
  String? gatewayOrderId;

  /// Demo gateway verified payment id (e.g. 'pay_demo_...').
  String? gatewayPaymentId;

  /// Gateway status: 'created', 'paid_verified', or 'failed'.
  String? gatewayStatus;

  /// Optional sanitized last 4 digits of UPI reference ID.
  String? upiRefLast4;

  /// Timestamp when rider tapped I've Paid.
  DateTime? markedPaidAt;

  /// Timestamp when driver tapped Confirm Received.
  DateTime? confirmedAt;

  /// Created timestamp.
  DateTime createdAt;

  /// Updated timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CostSplitSettlement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CostSplitSettlement copyWith({
    int? id,
    int? tripId,
    int? requestId,
    int? driverUserId,
    int? riderUserId,
    String? vehicleType,
    String? bikeCategory,
    double? distanceKm,
    int? passengerCount,
    int? totalPeople,
    double? vehicleCostPerKm,
    double? baseCostPerKm,
    double? platformFeePerKm,
    double? totalPerPassengerPerKm,
    double? totalTripFarePerPassenger,
    double? totalPlatformFee,
    double? totalDriverPayout,
    double? nextPassengerPreviewFare,
    String? upiIdDemo,
    String? upiPayUri,
    String? paymentStatus,
    String? paymentMethod,
    String? gatewayOrderId,
    String? gatewayPaymentId,
    String? gatewayStatus,
    String? upiRefLast4,
    DateTime? markedPaidAt = const _is.$UndefinedDateTime(),
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CostSplitSettlement',
      if (id != null) 'id': id,
      'tripId': tripId,
      'requestId': requestId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'vehicleType': vehicleType,
      if (bikeCategory != null) 'bikeCategory': bikeCategory,
      'distanceKm': distanceKm,
      'passengerCount': passengerCount,
      'totalPeople': totalPeople,
      'vehicleCostPerKm': vehicleCostPerKm,
      'baseCostPerKm': baseCostPerKm,
      'platformFeePerKm': platformFeePerKm,
      'totalPerPassengerPerKm': totalPerPassengerPerKm,
      'totalTripFarePerPassenger': totalTripFarePerPassenger,
      'totalPlatformFee': totalPlatformFee,
      'totalDriverPayout': totalDriverPayout,
      if (nextPassengerPreviewFare != null)
        'nextPassengerPreviewFare': nextPassengerPreviewFare,
      'upiIdDemo': upiIdDemo,
      'upiPayUri': upiPayUri,
      'paymentStatus': paymentStatus,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      if (gatewayOrderId != null) 'gatewayOrderId': gatewayOrderId,
      if (gatewayPaymentId != null) 'gatewayPaymentId': gatewayPaymentId,
      if (gatewayStatus != null) 'gatewayStatus': gatewayStatus,
      if (upiRefLast4 != null) 'upiRefLast4': upiRefLast4,
      if (markedPaidAt != null) 'markedPaidAt': markedPaidAt?.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CostSplitSettlement',
      if (id != null) 'id': id,
      'tripId': tripId,
      'requestId': requestId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'vehicleType': vehicleType,
      if (bikeCategory != null) 'bikeCategory': bikeCategory,
      'distanceKm': distanceKm,
      'passengerCount': passengerCount,
      'totalPeople': totalPeople,
      'vehicleCostPerKm': vehicleCostPerKm,
      'baseCostPerKm': baseCostPerKm,
      'platformFeePerKm': platformFeePerKm,
      'totalPerPassengerPerKm': totalPerPassengerPerKm,
      'totalTripFarePerPassenger': totalTripFarePerPassenger,
      'totalPlatformFee': totalPlatformFee,
      'totalDriverPayout': totalDriverPayout,
      if (nextPassengerPreviewFare != null)
        'nextPassengerPreviewFare': nextPassengerPreviewFare,
      'upiIdDemo': upiIdDemo,
      'upiPayUri': upiPayUri,
      'paymentStatus': paymentStatus,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
      if (gatewayOrderId != null) 'gatewayOrderId': gatewayOrderId,
      if (gatewayPaymentId != null) 'gatewayPaymentId': gatewayPaymentId,
      if (gatewayStatus != null) 'gatewayStatus': gatewayStatus,
      if (upiRefLast4 != null) 'upiRefLast4': upiRefLast4,
      if (markedPaidAt != null) 'markedPaidAt': markedPaidAt?.toJson(),
      if (confirmedAt != null) 'confirmedAt': confirmedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CostSplitSettlementInclude include() {
    return CostSplitSettlementInclude._();
  }

  static CostSplitSettlementIncludeList includeList({
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    CostSplitSettlementInclude? include,
  }) {
    return CostSplitSettlementIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CostSplitSettlementImpl extends CostSplitSettlement {
  _CostSplitSettlementImpl({
    int? id,
    required int tripId,
    required int requestId,
    required int driverUserId,
    required int riderUserId,
    required String vehicleType,
    String? bikeCategory,
    required double distanceKm,
    required int passengerCount,
    required int totalPeople,
    required double vehicleCostPerKm,
    required double baseCostPerKm,
    required double platformFeePerKm,
    required double totalPerPassengerPerKm,
    required double totalTripFarePerPassenger,
    required double totalPlatformFee,
    required double totalDriverPayout,
    double? nextPassengerPreviewFare,
    required String upiIdDemo,
    required String upiPayUri,
    String? paymentStatus,
    String? paymentMethod,
    String? gatewayOrderId,
    String? gatewayPaymentId,
    String? gatewayStatus,
    String? upiRefLast4,
    DateTime? markedPaidAt,
    DateTime? confirmedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         tripId: tripId,
         requestId: requestId,
         driverUserId: driverUserId,
         riderUserId: riderUserId,
         vehicleType: vehicleType,
         bikeCategory: bikeCategory,
         distanceKm: distanceKm,
         passengerCount: passengerCount,
         totalPeople: totalPeople,
         vehicleCostPerKm: vehicleCostPerKm,
         baseCostPerKm: baseCostPerKm,
         platformFeePerKm: platformFeePerKm,
         totalPerPassengerPerKm: totalPerPassengerPerKm,
         totalTripFarePerPassenger: totalTripFarePerPassenger,
         totalPlatformFee: totalPlatformFee,
         totalDriverPayout: totalDriverPayout,
         nextPassengerPreviewFare: nextPassengerPreviewFare,
         upiIdDemo: upiIdDemo,
         upiPayUri: upiPayUri,
         paymentStatus: paymentStatus,
         paymentMethod: paymentMethod,
         gatewayOrderId: gatewayOrderId,
         gatewayPaymentId: gatewayPaymentId,
         gatewayStatus: gatewayStatus,
         upiRefLast4: upiRefLast4,
         markedPaidAt: markedPaidAt,
         confirmedAt: confirmedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CostSplitSettlement]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CostSplitSettlement copyWith({
    Object? id = _Undefined,
    int? tripId,
    int? requestId,
    int? driverUserId,
    int? riderUserId,
    String? vehicleType,
    Object? bikeCategory = _Undefined,
    double? distanceKm,
    int? passengerCount,
    int? totalPeople,
    double? vehicleCostPerKm,
    double? baseCostPerKm,
    double? platformFeePerKm,
    double? totalPerPassengerPerKm,
    double? totalTripFarePerPassenger,
    double? totalPlatformFee,
    double? totalDriverPayout,
    Object? nextPassengerPreviewFare = _Undefined,
    String? upiIdDemo,
    String? upiPayUri,
    String? paymentStatus,
    Object? paymentMethod = _Undefined,
    Object? gatewayOrderId = _Undefined,
    Object? gatewayPaymentId = _Undefined,
    Object? gatewayStatus = _Undefined,
    Object? upiRefLast4 = _Undefined,
    DateTime? markedPaidAt = const _is.$UndefinedDateTime(),
    DateTime? confirmedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CostSplitSettlement(
      id: id is int? ? id : this.id,
      tripId: tripId ?? this.tripId,
      requestId: requestId ?? this.requestId,
      driverUserId: driverUserId ?? this.driverUserId,
      riderUserId: riderUserId ?? this.riderUserId,
      vehicleType: vehicleType ?? this.vehicleType,
      bikeCategory: bikeCategory is String? ? bikeCategory : this.bikeCategory,
      distanceKm: distanceKm ?? this.distanceKm,
      passengerCount: passengerCount ?? this.passengerCount,
      totalPeople: totalPeople ?? this.totalPeople,
      vehicleCostPerKm: vehicleCostPerKm ?? this.vehicleCostPerKm,
      baseCostPerKm: baseCostPerKm ?? this.baseCostPerKm,
      platformFeePerKm: platformFeePerKm ?? this.platformFeePerKm,
      totalPerPassengerPerKm:
          totalPerPassengerPerKm ?? this.totalPerPassengerPerKm,
      totalTripFarePerPassenger:
          totalTripFarePerPassenger ?? this.totalTripFarePerPassenger,
      totalPlatformFee: totalPlatformFee ?? this.totalPlatformFee,
      totalDriverPayout: totalDriverPayout ?? this.totalDriverPayout,
      nextPassengerPreviewFare: nextPassengerPreviewFare is double?
          ? nextPassengerPreviewFare
          : this.nextPassengerPreviewFare,
      upiIdDemo: upiIdDemo ?? this.upiIdDemo,
      upiPayUri: upiPayUri ?? this.upiPayUri,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod is String?
          ? paymentMethod
          : this.paymentMethod,
      gatewayOrderId: gatewayOrderId is String?
          ? gatewayOrderId
          : this.gatewayOrderId,
      gatewayPaymentId: gatewayPaymentId is String?
          ? gatewayPaymentId
          : this.gatewayPaymentId,
      gatewayStatus: gatewayStatus is String?
          ? gatewayStatus
          : this.gatewayStatus,
      upiRefLast4: upiRefLast4 is String? ? upiRefLast4 : this.upiRefLast4,
      markedPaidAt: markedPaidAt is _is.UndefinedSentinel
          ? this.markedPaidAt
          : markedPaidAt,
      confirmedAt: confirmedAt is _is.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CostSplitSettlementUpdateTable
    extends _is.UpdateTable<CostSplitSettlementTable> {
  CostSplitSettlementUpdateTable(super.table);

  _is.ColumnValue<int, int> tripId(int value) => _is.ColumnValue(
    table.tripId,
    value,
  );

  _is.ColumnValue<int, int> requestId(int value) => _is.ColumnValue(
    table.requestId,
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

  _is.ColumnValue<String, String> vehicleType(String value) => _is.ColumnValue(
    table.vehicleType,
    value,
  );

  _is.ColumnValue<String, String> bikeCategory(String? value) =>
      _is.ColumnValue(
        table.bikeCategory,
        value,
      );

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<int, int> passengerCount(int value) => _is.ColumnValue(
    table.passengerCount,
    value,
  );

  _is.ColumnValue<int, int> totalPeople(int value) => _is.ColumnValue(
    table.totalPeople,
    value,
  );

  _is.ColumnValue<double, double> vehicleCostPerKm(double value) =>
      _is.ColumnValue(
        table.vehicleCostPerKm,
        value,
      );

  _is.ColumnValue<double, double> baseCostPerKm(double value) =>
      _is.ColumnValue(
        table.baseCostPerKm,
        value,
      );

  _is.ColumnValue<double, double> platformFeePerKm(double value) =>
      _is.ColumnValue(
        table.platformFeePerKm,
        value,
      );

  _is.ColumnValue<double, double> totalPerPassengerPerKm(double value) =>
      _is.ColumnValue(
        table.totalPerPassengerPerKm,
        value,
      );

  _is.ColumnValue<double, double> totalTripFarePerPassenger(double value) =>
      _is.ColumnValue(
        table.totalTripFarePerPassenger,
        value,
      );

  _is.ColumnValue<double, double> totalPlatformFee(double value) =>
      _is.ColumnValue(
        table.totalPlatformFee,
        value,
      );

  _is.ColumnValue<double, double> totalDriverPayout(double value) =>
      _is.ColumnValue(
        table.totalDriverPayout,
        value,
      );

  _is.ColumnValue<double, double> nextPassengerPreviewFare(double? value) =>
      _is.ColumnValue(
        table.nextPassengerPreviewFare,
        value,
      );

  _is.ColumnValue<String, String> upiIdDemo(String value) => _is.ColumnValue(
    table.upiIdDemo,
    value,
  );

  _is.ColumnValue<String, String> upiPayUri(String value) => _is.ColumnValue(
    table.upiPayUri,
    value,
  );

  _is.ColumnValue<String, String> paymentStatus(String value) =>
      _is.ColumnValue(
        table.paymentStatus,
        value,
      );

  _is.ColumnValue<String, String> paymentMethod(String? value) =>
      _is.ColumnValue(
        table.paymentMethod,
        value,
      );

  _is.ColumnValue<String, String> gatewayOrderId(String? value) =>
      _is.ColumnValue(
        table.gatewayOrderId,
        value,
      );

  _is.ColumnValue<String, String> gatewayPaymentId(String? value) =>
      _is.ColumnValue(
        table.gatewayPaymentId,
        value,
      );

  _is.ColumnValue<String, String> gatewayStatus(String? value) =>
      _is.ColumnValue(
        table.gatewayStatus,
        value,
      );

  _is.ColumnValue<String, String> upiRefLast4(String? value) => _is.ColumnValue(
    table.upiRefLast4,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> markedPaidAt(DateTime? value) =>
      _is.ColumnValue(
        table.markedPaidAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> confirmedAt(DateTime? value) =>
      _is.ColumnValue(
        table.confirmedAt,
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

class CostSplitSettlementTable extends _is.Table<int?> {
  CostSplitSettlementTable({super.tableRelation})
    : super(tableName: 'cost_split_settlement') {
    updateTable = CostSplitSettlementUpdateTable(this);
    tripId = _is.ColumnInt(
      'tripId',
      this,
    );
    requestId = _is.ColumnInt(
      'requestId',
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
    vehicleType = _is.ColumnString(
      'vehicleType',
      this,
    );
    bikeCategory = _is.ColumnString(
      'bikeCategory',
      this,
    );
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    passengerCount = _is.ColumnInt(
      'passengerCount',
      this,
    );
    totalPeople = _is.ColumnInt(
      'totalPeople',
      this,
    );
    vehicleCostPerKm = _is.ColumnDouble(
      'vehicleCostPerKm',
      this,
    );
    baseCostPerKm = _is.ColumnDouble(
      'baseCostPerKm',
      this,
    );
    platformFeePerKm = _is.ColumnDouble(
      'platformFeePerKm',
      this,
    );
    totalPerPassengerPerKm = _is.ColumnDouble(
      'totalPerPassengerPerKm',
      this,
    );
    totalTripFarePerPassenger = _is.ColumnDouble(
      'totalTripFarePerPassenger',
      this,
    );
    totalPlatformFee = _is.ColumnDouble(
      'totalPlatformFee',
      this,
    );
    totalDriverPayout = _is.ColumnDouble(
      'totalDriverPayout',
      this,
    );
    nextPassengerPreviewFare = _is.ColumnDouble(
      'nextPassengerPreviewFare',
      this,
    );
    upiIdDemo = _is.ColumnString(
      'upiIdDemo',
      this,
    );
    upiPayUri = _is.ColumnString(
      'upiPayUri',
      this,
    );
    paymentStatus = _is.ColumnString(
      'paymentStatus',
      this,
      hasDefault: true,
    );
    paymentMethod = _is.ColumnString(
      'paymentMethod',
      this,
    );
    gatewayOrderId = _is.ColumnString(
      'gatewayOrderId',
      this,
    );
    gatewayPaymentId = _is.ColumnString(
      'gatewayPaymentId',
      this,
    );
    gatewayStatus = _is.ColumnString(
      'gatewayStatus',
      this,
    );
    upiRefLast4 = _is.ColumnString(
      'upiRefLast4',
      this,
    );
    markedPaidAt = _is.ColumnDateTime(
      'markedPaidAt',
      this,
    );
    confirmedAt = _is.ColumnDateTime(
      'confirmedAt',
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

  late final CostSplitSettlementUpdateTable updateTable;

  /// Linked TripSession id (unique per trip).
  late final _is.ColumnInt tripId;

  /// Linked RideRequest id.
  late final _is.ColumnInt requestId;

  /// Driver user id.
  late final _is.ColumnInt driverUserId;

  /// Rider user id.
  late final _is.ColumnInt riderUserId;

  /// Vehicle type: 'car' or 'bike'.
  late final _is.ColumnString vehicleType;

  /// Bike category ('average', 'commuter', 'scooter', 'cruiser') or null for car.
  late final _is.ColumnString bikeCategory;

  /// Trip distance in km.
  late final _is.ColumnDouble distanceKm;

  /// Paying passenger count (excluding driver).
  late final _is.ColumnInt passengerCount;

  /// Total people sharing vehicle cost (1 driver + passengerCount).
  late final _is.ColumnInt totalPeople;

  /// Fixed vehicle total cost per km (e.g. 14.0 car, 4.71 avg bike).
  late final _is.ColumnDouble vehicleCostPerKm;

  /// Base share per person per km (excluding platform fee).
  late final _is.ColumnDouble baseCostPerKm;

  /// 10% platform fee per passenger per km.
  late final _is.ColumnDouble platformFeePerKm;

  /// Total per passenger per km (base + 10% fee).
  late final _is.ColumnDouble totalPerPassengerPerKm;

  /// Total trip fare per paying passenger (INR).
  late final _is.ColumnDouble totalTripFarePerPassenger;

  /// Total platform fee across all paying passengers (INR).
  late final _is.ColumnDouble totalPlatformFee;

  /// Total amount received by the driver from all passengers (INR).
  late final _is.ColumnDouble totalDriverPayout;

  /// For cars with < 4 passengers: fare per passenger if 1 more joins.
  late final _is.ColumnDouble nextPassengerPreviewFare;

  /// Demo P2P UPI handle.
  late final _is.ColumnString upiIdDemo;

  /// Standard upi://pay URI.
  late final _is.ColumnString upiPayUri;

  /// Status: 'pending', 'marked_paid', 'confirmed', or 'disputed'.
  late final _is.ColumnString paymentStatus;

  /// Payment method: 'in_app_demo' or 'upi_manual'.
  late final _is.ColumnString paymentMethod;

  /// Demo gateway order id (e.g. 'order_demo_...').
  late final _is.ColumnString gatewayOrderId;

  /// Demo gateway verified payment id (e.g. 'pay_demo_...').
  late final _is.ColumnString gatewayPaymentId;

  /// Gateway status: 'created', 'paid_verified', or 'failed'.
  late final _is.ColumnString gatewayStatus;

  /// Optional sanitized last 4 digits of UPI reference ID.
  late final _is.ColumnString upiRefLast4;

  /// Timestamp when rider tapped I've Paid.
  late final _is.ColumnDateTime markedPaidAt;

  /// Timestamp when driver tapped Confirm Received.
  late final _is.ColumnDateTime confirmedAt;

  /// Created timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Updated timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    tripId,
    requestId,
    driverUserId,
    riderUserId,
    vehicleType,
    bikeCategory,
    distanceKm,
    passengerCount,
    totalPeople,
    vehicleCostPerKm,
    baseCostPerKm,
    platformFeePerKm,
    totalPerPassengerPerKm,
    totalTripFarePerPassenger,
    totalPlatformFee,
    totalDriverPayout,
    nextPassengerPreviewFare,
    upiIdDemo,
    upiPayUri,
    paymentStatus,
    paymentMethod,
    gatewayOrderId,
    gatewayPaymentId,
    gatewayStatus,
    upiRefLast4,
    markedPaidAt,
    confirmedAt,
    createdAt,
    updatedAt,
  ];
}

class CostSplitSettlementInclude extends _is.IncludeObject {
  CostSplitSettlementInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CostSplitSettlement.t;
}

class CostSplitSettlementIncludeList extends _is.IncludeList {
  CostSplitSettlementIncludeList._({
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CostSplitSettlement.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CostSplitSettlement.t;
}

class CostSplitSettlementRepository {
  const CostSplitSettlementRepository._();

  /// Returns a list of [CostSplitSettlement]s matching the given query parameters.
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
  Future<List<CostSplitSettlement>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CostSplitSettlement>(
      where: where?.call(CostSplitSettlement.t),
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CostSplitSettlement]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CostSplitSettlement.t`.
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
  _ida.Stream<List<CostSplitSettlement>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CostSplitSettlement>(
      where: where?.call(CostSplitSettlement.t),
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CostSplitSettlement] matching the given query parameters.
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
  Future<CostSplitSettlement?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? where,
    int? offset,
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CostSplitSettlement>(
      where: where?.call(CostSplitSettlement.t),
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CostSplitSettlement] by its [id] or null if no such row exists.
  Future<CostSplitSettlement?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CostSplitSettlement>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CostSplitSettlement]s in the list and returns the inserted rows.
  ///
  /// The returned [CostSplitSettlement]s will have their `id` fields set.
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
  Future<List<CostSplitSettlement>> insert(
    _is.DatabaseSession session,
    List<CostSplitSettlement> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CostSplitSettlement>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CostSplitSettlement] and returns the inserted row.
  ///
  /// The returned [CostSplitSettlement] will have its `id` field set.
  Future<CostSplitSettlement> insertRow(
    _is.DatabaseSession session,
    CostSplitSettlement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CostSplitSettlement>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CostSplitSettlement]s in the list and returns the resulting rows.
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
  /// The returned [CostSplitSettlement]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CostSplitSettlement>> upsert(
    _is.DatabaseSession session,
    List<CostSplitSettlement> rows, {
    required _is.ColumnSelections<CostSplitSettlementTable> conflictColumns,
    _is.ColumnSelections<CostSplitSettlementTable>? updateColumns,
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CostSplitSettlement>(
      rows,
      conflictColumns: conflictColumns(CostSplitSettlement.t),
      updateColumns: updateColumns?.call(CostSplitSettlement.t),
      updateWhere: updateWhere?.call(CostSplitSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CostSplitSettlement] and returns the resulting row.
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
  /// The returned [CostSplitSettlement] will have its `id` field set.
  Future<CostSplitSettlement?> upsertRow(
    _is.DatabaseSession session,
    CostSplitSettlement row, {
    required _is.ColumnSelections<CostSplitSettlementTable> conflictColumns,
    _is.ColumnSelections<CostSplitSettlementTable>? updateColumns,
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CostSplitSettlement>(
      row,
      conflictColumns: conflictColumns(CostSplitSettlement.t),
      updateColumns: updateColumns?.call(CostSplitSettlement.t),
      updateWhere: updateWhere?.call(CostSplitSettlement.t),
      transaction: transaction,
    );
  }

  /// Updates all [CostSplitSettlement]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CostSplitSettlement>> update(
    _is.DatabaseSession session,
    List<CostSplitSettlement> rows, {
    _is.ColumnSelections<CostSplitSettlementTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CostSplitSettlement>(
      rows,
      columns: columns?.call(CostSplitSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CostSplitSettlement]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CostSplitSettlement> updateRow(
    _is.DatabaseSession session,
    CostSplitSettlement row, {
    _is.ColumnSelections<CostSplitSettlementTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CostSplitSettlement>(
      row,
      columns: columns?.call(CostSplitSettlement.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CostSplitSettlement] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CostSplitSettlement?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CostSplitSettlementUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CostSplitSettlement>(
      id,
      columnValues: columnValues(CostSplitSettlement.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CostSplitSettlement]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CostSplitSettlement>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CostSplitSettlementUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CostSplitSettlementTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CostSplitSettlement>(
      columnValues: columnValues(CostSplitSettlement.t.updateTable),
      where: where(CostSplitSettlement.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CostSplitSettlement]s in the list and returns the deleted rows.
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
  Future<List<CostSplitSettlement>> delete(
    _is.DatabaseSession session,
    List<CostSplitSettlement> rows, {
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CostSplitSettlement>(
      rows,
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CostSplitSettlement].
  Future<CostSplitSettlement> deleteRow(
    _is.DatabaseSession session,
    CostSplitSettlement row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CostSplitSettlement>(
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
  Future<List<CostSplitSettlement>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CostSplitSettlementTable> where,
    _is.OrderByBuilder<CostSplitSettlementTable>? orderBy,
    _is.OrderByListBuilder<CostSplitSettlementTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CostSplitSettlement>(
      where: where(CostSplitSettlement.t),
      orderBy: orderBy?.call(CostSplitSettlement.t),
      orderByList: orderByList?.call(CostSplitSettlement.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CostSplitSettlementTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CostSplitSettlement>(
      where: where?.call(CostSplitSettlement.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CostSplitSettlement] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CostSplitSettlementTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CostSplitSettlement>(
      where: where(CostSplitSettlement.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
