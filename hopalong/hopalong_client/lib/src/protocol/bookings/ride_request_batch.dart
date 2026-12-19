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

/// Groups a rider's simultaneous ride requests to one or more drivers.
abstract class RideRequestBatch
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRequestBatch._({
    this.id,
    required this.riderUserId,
    required this.fromStop,
    required this.toStop,
    required this.preferredMinutes,
    String? status,
    this.confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? 'open',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory RideRequestBatch({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    String? status,
    int? confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _RideRequestBatchImpl;

  factory RideRequestBatch.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideRequestBatch(
      id: jsonSerialization['id'] as int?,
      riderUserId: jsonSerialization['riderUserId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      preferredMinutes: jsonSerialization['preferredMinutes'] as int,
      status: jsonSerialization['status'] as String?,
      confirmedRequestId: jsonSerialization['confirmedRequestId'] as int?,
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

  /// Rider user id.
  int riderUserId;

  /// Requested pickup stop.
  String fromStop;

  /// Requested drop stop.
  String toStop;

  /// Preferred pickup time in minutes from midnight.
  int preferredMinutes;

  /// Batch status: 'open', 'confirmed', or 'cancelled'.
  String status;

  /// Winning RideRequest id once confirmed.
  int? confirmedRequestId;

  /// Created timestamp.
  DateTime createdAt;

  /// Last updated timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [RideRequestBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideRequestBatch copyWith({
    int? id,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    String? status,
    int? confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequestBatch',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'status': status,
      if (confirmedRequestId != null) 'confirmedRequestId': confirmedRequestId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequestBatch',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'status': status,
      if (confirmedRequestId != null) 'confirmedRequestId': confirmedRequestId,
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

class _RideRequestBatchImpl extends RideRequestBatch {
  _RideRequestBatchImpl({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    String? status,
    int? confirmedRequestId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         riderUserId: riderUserId,
         fromStop: fromStop,
         toStop: toStop,
         preferredMinutes: preferredMinutes,
         status: status,
         confirmedRequestId: confirmedRequestId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [RideRequestBatch]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRequestBatch copyWith({
    Object? id = _Undefined,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    String? status,
    Object? confirmedRequestId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RideRequestBatch(
      id: id is int? ? id : this.id,
      riderUserId: riderUserId ?? this.riderUserId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      preferredMinutes: preferredMinutes ?? this.preferredMinutes,
      status: status ?? this.status,
      confirmedRequestId: confirmedRequestId is int?
          ? confirmedRequestId
          : this.confirmedRequestId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
