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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Post-trip cost-split settlement and P2P UPI payment tracking.
abstract class CostSplitSettlement
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['markedPaidAt'],
            ),
      confirmedAt: jsonSerialization['confirmedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['confirmedAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [CostSplitSettlement]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? markedPaidAt = const _isc.$UndefinedDateTime(),
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? markedPaidAt = const _isc.$UndefinedDateTime(),
    DateTime? confirmedAt = const _isc.$UndefinedDateTime(),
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
      markedPaidAt: markedPaidAt is _isc.UndefinedSentinel
          ? this.markedPaidAt
          : markedPaidAt,
      confirmedAt: confirmedAt is _isc.UndefinedSentinel
          ? this.confirmedAt
          : confirmedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
