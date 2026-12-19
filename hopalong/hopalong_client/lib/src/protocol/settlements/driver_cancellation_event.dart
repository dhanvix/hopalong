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

/// Audit record of a late driver cancellation and backup swap offer.
abstract class DriverCancellationEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isLateCancel']),
      reliabilityDelta: jsonSerialization['reliabilityDelta'] as int?,
      backupRouteId: jsonSerialization['backupRouteId'] as int?,
      backupDriverName: jsonSerialization['backupDriverName'] as String?,
      backupStatus: jsonSerialization['backupStatus'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [DriverCancellationEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
