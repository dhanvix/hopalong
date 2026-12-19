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

/// Safety alert persisted for SOS audit (retained even after chat is cleared).
abstract class SafetyAlert
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SafetyAlert._({
    this.id,
    required this.tripId,
    required this.triggeredByUserId,
    String? alertType,
    required this.lat,
    required this.lng,
    required this.nearestStop,
    this.trustedContactName,
    this.trustedContactMasked,
    this.note,
    String? status,
    DateTime? createdAt,
    this.resolvedAt,
  }) : alertType = alertType ?? 'sos',
       status = status ?? 'active',
       createdAt = createdAt ?? DateTime.now();

  factory SafetyAlert({
    int? id,
    required int tripId,
    required int triggeredByUserId,
    String? alertType,
    required double lat,
    required double lng,
    required String nearestStop,
    String? trustedContactName,
    String? trustedContactMasked,
    String? note,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _SafetyAlertImpl;

  factory SafetyAlert.fromJson(Map<String, dynamic> jsonSerialization) {
    return SafetyAlert(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int,
      triggeredByUserId: jsonSerialization['triggeredByUserId'] as int,
      alertType: jsonSerialization['alertType'] as String?,
      lat: (jsonSerialization['lat'] as num).toDouble(),
      lng: (jsonSerialization['lng'] as num).toDouble(),
      nearestStop: jsonSerialization['nearestStop'] as String,
      trustedContactName: jsonSerialization['trustedContactName'] as String?,
      trustedContactMasked:
          jsonSerialization['trustedContactMasked'] as String?,
      note: jsonSerialization['note'] as String?,
      status: jsonSerialization['status'] as String?,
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

  /// Linked TripSession id.
  int tripId;

  /// User who triggered the alert.
  int triggeredByUserId;

  /// Alert type: 'sos' or 'route_deviation_demo'.
  String alertType;

  /// Snapshot latitude when triggered.
  double lat;

  /// Snapshot longitude when triggered.
  double lng;

  /// Nearest corridor stop name.
  String nearestStop;

  /// Trusted contact name snapshot (if saved).
  String? trustedContactName;

  /// Masked trusted contact phone snapshot (if saved).
  String? trustedContactMasked;

  /// Optional short user note.
  String? note;

  /// Status: 'active' or 'resolved'.
  String status;

  /// Created timestamp.
  DateTime createdAt;

  /// Resolved timestamp.
  DateTime? resolvedAt;

  /// Returns a shallow copy of this [SafetyAlert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SafetyAlert copyWith({
    int? id,
    int? tripId,
    int? triggeredByUserId,
    String? alertType,
    double? lat,
    double? lng,
    String? nearestStop,
    String? trustedContactName,
    String? trustedContactMasked,
    String? note,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SafetyAlert',
      if (id != null) 'id': id,
      'tripId': tripId,
      'triggeredByUserId': triggeredByUserId,
      'alertType': alertType,
      'lat': lat,
      'lng': lng,
      'nearestStop': nearestStop,
      if (trustedContactName != null) 'trustedContactName': trustedContactName,
      if (trustedContactMasked != null)
        'trustedContactMasked': trustedContactMasked,
      if (note != null) 'note': note,
      'status': status,
      'createdAt': createdAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SafetyAlert',
      if (id != null) 'id': id,
      'tripId': tripId,
      'triggeredByUserId': triggeredByUserId,
      'alertType': alertType,
      'lat': lat,
      'lng': lng,
      'nearestStop': nearestStop,
      if (trustedContactName != null) 'trustedContactName': trustedContactName,
      if (trustedContactMasked != null)
        'trustedContactMasked': trustedContactMasked,
      if (note != null) 'note': note,
      'status': status,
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

class _SafetyAlertImpl extends SafetyAlert {
  _SafetyAlertImpl({
    int? id,
    required int tripId,
    required int triggeredByUserId,
    String? alertType,
    required double lat,
    required double lng,
    required String nearestStop,
    String? trustedContactName,
    String? trustedContactMasked,
    String? note,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         tripId: tripId,
         triggeredByUserId: triggeredByUserId,
         alertType: alertType,
         lat: lat,
         lng: lng,
         nearestStop: nearestStop,
         trustedContactName: trustedContactName,
         trustedContactMasked: trustedContactMasked,
         note: note,
         status: status,
         createdAt: createdAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [SafetyAlert]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SafetyAlert copyWith({
    Object? id = _Undefined,
    int? tripId,
    int? triggeredByUserId,
    String? alertType,
    double? lat,
    double? lng,
    String? nearestStop,
    Object? trustedContactName = _Undefined,
    Object? trustedContactMasked = _Undefined,
    Object? note = _Undefined,
    String? status,
    DateTime? createdAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
  }) {
    return SafetyAlert(
      id: id is int? ? id : this.id,
      tripId: tripId ?? this.tripId,
      triggeredByUserId: triggeredByUserId ?? this.triggeredByUserId,
      alertType: alertType ?? this.alertType,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      nearestStop: nearestStop ?? this.nearestStop,
      trustedContactName: trustedContactName is String?
          ? trustedContactName
          : this.trustedContactName,
      trustedContactMasked: trustedContactMasked is String?
          ? trustedContactMasked
          : this.trustedContactMasked,
      note: note is String? ? note : this.note,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
    );
  }
}
