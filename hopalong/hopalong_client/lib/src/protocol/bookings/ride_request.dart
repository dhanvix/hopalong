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

/// An individual ride request sent to a driver within a RideRequestBatch.
abstract class RideRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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

  /// Returns a shallow copy of this [RideRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
