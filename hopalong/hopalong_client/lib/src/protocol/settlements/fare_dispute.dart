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

/// GPS distance fare dispute attached to a CostSplitSettlement.
abstract class FareDispute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FareDispute._({
    this.id,
    required this.settlementId,
    required this.tripId,
    required this.raisedByUserId,
    required this.reason,
    required this.plannedDistanceKm,
    required this.actualDistanceKm,
    required this.gpsCheckPassed,
    String? status,
    this.adjustedFare,
    this.resolutionNote,
    DateTime? createdAt,
    this.resolvedAt,
  }) : status = status ?? 'open',
       createdAt = createdAt ?? DateTime.now();

  factory FareDispute({
    int? id,
    required int settlementId,
    required int tripId,
    required int raisedByUserId,
    required String reason,
    required double plannedDistanceKm,
    required double actualDistanceKm,
    required bool gpsCheckPassed,
    String? status,
    double? adjustedFare,
    String? resolutionNote,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _FareDisputeImpl;

  factory FareDispute.fromJson(Map<String, dynamic> jsonSerialization) {
    return FareDispute(
      id: jsonSerialization['id'] as int?,
      settlementId: jsonSerialization['settlementId'] as int,
      tripId: jsonSerialization['tripId'] as int,
      raisedByUserId: jsonSerialization['raisedByUserId'] as int,
      reason: jsonSerialization['reason'] as String,
      plannedDistanceKm: (jsonSerialization['plannedDistanceKm'] as num)
          .toDouble(),
      actualDistanceKm: (jsonSerialization['actualDistanceKm'] as num)
          .toDouble(),
      gpsCheckPassed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['gpsCheckPassed'],
      ),
      status: jsonSerialization['status'] as String?,
      adjustedFare: (jsonSerialization['adjustedFare'] as num?)?.toDouble(),
      resolutionNote: jsonSerialization['resolutionNote'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked CostSplitSettlement id.
  int settlementId;

  /// Linked TripSession id.
  int tripId;

  /// User who raised the dispute.
  int raisedByUserId;

  /// Short reason label.
  String reason;

  /// Planned distance in km.
  double plannedDistanceKm;

  /// GPS/claimed actual distance in km.
  double actualDistanceKm;

  /// Whether pickup GPS proximity check passed.
  bool gpsCheckPassed;

  /// Status: 'open', 'resolved_adjusted', or 'resolved_no_change'.
  String status;

  /// Optional adjusted total fare per passenger (INR).
  double? adjustedFare;

  /// Short resolution note.
  String? resolutionNote;

  /// Created timestamp.
  DateTime createdAt;

  /// Resolved timestamp.
  DateTime? resolvedAt;

  /// Returns a shallow copy of this [FareDispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FareDispute copyWith({
    int? id,
    int? settlementId,
    int? tripId,
    int? raisedByUserId,
    String? reason,
    double? plannedDistanceKm,
    double? actualDistanceKm,
    bool? gpsCheckPassed,
    String? status,
    double? adjustedFare,
    String? resolutionNote,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FareDispute',
      if (id != null) 'id': id,
      'settlementId': settlementId,
      'tripId': tripId,
      'raisedByUserId': raisedByUserId,
      'reason': reason,
      'plannedDistanceKm': plannedDistanceKm,
      'actualDistanceKm': actualDistanceKm,
      'gpsCheckPassed': gpsCheckPassed,
      'status': status,
      if (adjustedFare != null) 'adjustedFare': adjustedFare,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FareDispute',
      if (id != null) 'id': id,
      'settlementId': settlementId,
      'tripId': tripId,
      'raisedByUserId': raisedByUserId,
      'reason': reason,
      'plannedDistanceKm': plannedDistanceKm,
      'actualDistanceKm': actualDistanceKm,
      'gpsCheckPassed': gpsCheckPassed,
      'status': status,
      if (adjustedFare != null) 'adjustedFare': adjustedFare,
      if (resolutionNote != null) 'resolutionNote': resolutionNote,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FareDisputeImpl extends FareDispute {
  _FareDisputeImpl({
    int? id,
    required int settlementId,
    required int tripId,
    required int raisedByUserId,
    required String reason,
    required double plannedDistanceKm,
    required double actualDistanceKm,
    required bool gpsCheckPassed,
    String? status,
    double? adjustedFare,
    String? resolutionNote,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         settlementId: settlementId,
         tripId: tripId,
         raisedByUserId: raisedByUserId,
         reason: reason,
         plannedDistanceKm: plannedDistanceKm,
         actualDistanceKm: actualDistanceKm,
         gpsCheckPassed: gpsCheckPassed,
         status: status,
         adjustedFare: adjustedFare,
         resolutionNote: resolutionNote,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [FareDispute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FareDispute copyWith({
    Object? id = _Undefined,
    int? settlementId,
    int? tripId,
    int? raisedByUserId,
    String? reason,
    double? plannedDistanceKm,
    double? actualDistanceKm,
    bool? gpsCheckPassed,
    String? status,
    Object? adjustedFare = _Undefined,
    Object? resolutionNote = _Undefined,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return FareDispute(
      id: id is int? ? id : this.id,
      settlementId: settlementId ?? this.settlementId,
      tripId: tripId ?? this.tripId,
      raisedByUserId: raisedByUserId ?? this.raisedByUserId,
      reason: reason ?? this.reason,
      plannedDistanceKm: plannedDistanceKm ?? this.plannedDistanceKm,
      actualDistanceKm: actualDistanceKm ?? this.actualDistanceKm,
      gpsCheckPassed: gpsCheckPassed ?? this.gpsCheckPassed,
      status: status ?? this.status,
      adjustedFare: adjustedFare is double? ? adjustedFare : this.adjustedFare,
      resolutionNote: resolutionNote is String?
          ? resolutionNote
          : this.resolutionNote,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
