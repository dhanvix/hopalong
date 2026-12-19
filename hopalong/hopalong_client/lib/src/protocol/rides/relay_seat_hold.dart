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

/// Tracks a rider holding a seat over a slice of segments on an OfferedRoute.
abstract class RelaySeatHold
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RelaySeatHold._({
    this.id,
    required this.routeId,
    required this.riderUserId,
    required this.fromStop,
    required this.toStop,
    required this.startSegmentIndex,
    required this.endSegmentIndex,
    String? status,
    this.labelNote,
  }) : status = status ?? 'active';

  factory RelaySeatHold({
    int? id,
    required int routeId,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int startSegmentIndex,
    required int endSegmentIndex,
    String? status,
    String? labelNote,
  }) = _RelaySeatHoldImpl;

  factory RelaySeatHold.fromJson(Map<String, dynamic> jsonSerialization) {
    return RelaySeatHold(
      id: jsonSerialization['id'] as int?,
      routeId: jsonSerialization['routeId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      startSegmentIndex: jsonSerialization['startSegmentIndex'] as int,
      endSegmentIndex: jsonSerialization['endSegmentIndex'] as int,
      status: jsonSerialization['status'] as String?,
      labelNote: jsonSerialization['labelNote'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked OfferedRoute id.
  int routeId;

  /// Rider holding the seat slice.
  int riderUserId;

  /// Boarding stop name.
  String fromStop;

  /// Drop stop name.
  String toStop;

  /// First held segment index (inclusive).
  int startSegmentIndex;

  /// Last held segment index (inclusive).
  int endSegmentIndex;

  /// Status: 'confirmed_seed', 'active', or 'cancelled'.
  String status;

  /// Optional short note for UI timelines.
  String? labelNote;

  /// Returns a shallow copy of this [RelaySeatHold]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RelaySeatHold copyWith({
    int? id,
    int? routeId,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? startSegmentIndex,
    int? endSegmentIndex,
    String? status,
    String? labelNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RelaySeatHold',
      if (id != null) 'id': id,
      'routeId': routeId,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'status': status,
      if (labelNote != null) 'labelNote': labelNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RelaySeatHold',
      if (id != null) 'id': id,
      'routeId': routeId,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'status': status,
      if (labelNote != null) 'labelNote': labelNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RelaySeatHoldImpl extends RelaySeatHold {
  _RelaySeatHoldImpl({
    int? id,
    required int routeId,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int startSegmentIndex,
    required int endSegmentIndex,
    String? status,
    String? labelNote,
  }) : super._(
         id: id,
         routeId: routeId,
         riderUserId: riderUserId,
         fromStop: fromStop,
         toStop: toStop,
         startSegmentIndex: startSegmentIndex,
         endSegmentIndex: endSegmentIndex,
         status: status,
         labelNote: labelNote,
       );

  /// Returns a shallow copy of this [RelaySeatHold]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RelaySeatHold copyWith({
    Object? id = _Undefined,
    int? routeId,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? startSegmentIndex,
    int? endSegmentIndex,
    String? status,
    Object? labelNote = _Undefined,
  }) {
    return RelaySeatHold(
      id: id is int? ? id : this.id,
      routeId: routeId ?? this.routeId,
      riderUserId: riderUserId ?? this.riderUserId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      startSegmentIndex: startSegmentIndex ?? this.startSegmentIndex,
      endSegmentIndex: endSegmentIndex ?? this.endSegmentIndex,
      status: status ?? this.status,
      labelNote: labelNote is String? ? labelNote : this.labelNote,
    );
  }
}
