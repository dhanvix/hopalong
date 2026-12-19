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

/// Active trip session created when a booking is confirmed.
/// Holds live corridor position, rotating QR secret (server-side only),
/// masked proxy state, and completion privacy timestamps.
abstract class TripSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      currentStopIndex: jsonSerialization['currentStopIndex'] as int?,
      driverLat: (jsonSerialization['driverLat'] as num).toDouble(),
      driverLng: (jsonSerialization['driverLng'] as num).toDouble(),
      riderLat: (jsonSerialization['riderLat'] as num).toDouble(),
      riderLng: (jsonSerialization['riderLng'] as num).toDouble(),
      estimatedEtaMinutes: jsonSerialization['estimatedEtaMinutes'] as int?,
      maskedLineDisplay: jsonSerialization['maskedLineDisplay'] as String,
      maskedLineActive: jsonSerialization['maskedLineActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['maskedLineActive'],
            ),
      chatActive: jsonSerialization['chatActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['chatActive']),
      gpsCheckPassed: jsonSerialization['gpsCheckPassed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['gpsCheckPassed'],
            ),
      pickupVerifiedAt: jsonSerialization['pickupVerifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['pickupVerifiedAt'],
            ),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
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

  /// Returns a shallow copy of this [TripSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? pickupVerifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? pickupVerifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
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
      pickupVerifiedAt: pickupVerifiedAt is _isc.UndefinedSentinel
          ? this.pickupVerifiedAt
          : pickupVerifiedAt,
      startedAt: startedAt is _isc.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
