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

/// A single consecutive stop-to-stop segment along an OfferedRoute.
/// Enables Relay Seat handoffs (A->B occupied, B->C->D open).
abstract class RouteSegment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RouteSegment._({
    this.id,
    required this.routeId,
    required this.sequenceIndex,
    required this.fromStop,
    required this.toStop,
    required this.distanceKm,
    required this.estimatedMinutes,
    required this.availableSeats,
    required this.totalSeats,
    required this.segmentFareEstimate,
  });

  factory RouteSegment({
    int? id,
    required int routeId,
    required int sequenceIndex,
    required String fromStop,
    required String toStop,
    required double distanceKm,
    required int estimatedMinutes,
    required int availableSeats,
    required int totalSeats,
    required double segmentFareEstimate,
  }) = _RouteSegmentImpl;

  factory RouteSegment.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteSegment(
      id: jsonSerialization['id'] as int?,
      routeId: jsonSerialization['routeId'] as int,
      sequenceIndex: jsonSerialization['sequenceIndex'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      availableSeats: jsonSerialization['availableSeats'] as int,
      totalSeats: jsonSerialization['totalSeats'] as int,
      segmentFareEstimate: (jsonSerialization['segmentFareEstimate'] as num)
          .toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked OfferedRoute id.
  int routeId;

  /// Zero-based segment position along the route.
  int sequenceIndex;

  /// Segment boarding stop name.
  String fromStop;

  /// Segment drop stop name.
  String toStop;

  /// Estimated road distance in km.
  double distanceKm;

  /// Estimated travel duration in minutes.
  int estimatedMinutes;

  /// Remaining open seats on this specific segment.
  int availableSeats;

  /// Total seats originally offered on this segment.
  int totalSeats;

  /// Non-commercial fuel-share estimate for this segment (INR).
  double segmentFareEstimate;

  /// Returns a shallow copy of this [RouteSegment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RouteSegment copyWith({
    int? id,
    int? routeId,
    int? sequenceIndex,
    String? fromStop,
    String? toStop,
    double? distanceKm,
    int? estimatedMinutes,
    int? availableSeats,
    int? totalSeats,
    double? segmentFareEstimate,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteSegment',
      if (id != null) 'id': id,
      'routeId': routeId,
      'sequenceIndex': sequenceIndex,
      'fromStop': fromStop,
      'toStop': toStop,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'availableSeats': availableSeats,
      'totalSeats': totalSeats,
      'segmentFareEstimate': segmentFareEstimate,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteSegment',
      if (id != null) 'id': id,
      'routeId': routeId,
      'sequenceIndex': sequenceIndex,
      'fromStop': fromStop,
      'toStop': toStop,
      'distanceKm': distanceKm,
      'estimatedMinutes': estimatedMinutes,
      'availableSeats': availableSeats,
      'totalSeats': totalSeats,
      'segmentFareEstimate': segmentFareEstimate,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RouteSegmentImpl extends RouteSegment {
  _RouteSegmentImpl({
    int? id,
    required int routeId,
    required int sequenceIndex,
    required String fromStop,
    required String toStop,
    required double distanceKm,
    required int estimatedMinutes,
    required int availableSeats,
    required int totalSeats,
    required double segmentFareEstimate,
  }) : super._(
         id: id,
         routeId: routeId,
         sequenceIndex: sequenceIndex,
         fromStop: fromStop,
         toStop: toStop,
         distanceKm: distanceKm,
         estimatedMinutes: estimatedMinutes,
         availableSeats: availableSeats,
         totalSeats: totalSeats,
         segmentFareEstimate: segmentFareEstimate,
       );

  /// Returns a shallow copy of this [RouteSegment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RouteSegment copyWith({
    Object? id = _Undefined,
    int? routeId,
    int? sequenceIndex,
    String? fromStop,
    String? toStop,
    double? distanceKm,
    int? estimatedMinutes,
    int? availableSeats,
    int? totalSeats,
    double? segmentFareEstimate,
  }) {
    return RouteSegment(
      id: id is int? ? id : this.id,
      routeId: routeId ?? this.routeId,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      availableSeats: availableSeats ?? this.availableSeats,
      totalSeats: totalSeats ?? this.totalSeats,
      segmentFareEstimate: segmentFareEstimate ?? this.segmentFareEstimate,
    );
  }
}
