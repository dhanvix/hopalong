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
import 'package:hopalong_client/src/protocol/protocol.dart' as _i2mgi976;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../rides/route_stop.dart' as _i8zd7cw7;
import '../trips/safety_alert.dart' as _ig53f8ga;
import '../users/document_badge_item.dart' as _ihxjd2eb;

/// Client-safe view of a TripSession (never exposes raw pickupQrSecret).
abstract class TripSessionView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TripSessionView._({
    required this.tripId,
    required this.requestId,
    required this.batchId,
    required this.routeId,
    required this.driverUserId,
    required this.riderUserId,
    required this.driverName,
    required this.driverInitials,
    required this.driverOrgName,
    required this.driverReliabilityScore,
    required this.driverDocuments,
    required this.riderName,
    required this.riderInitials,
    required this.riderOrgName,
    required this.riderReliabilityScore,
    required this.riderDocuments,
    required this.pickupStop,
    required this.dropStop,
    required this.vehicleLabel,
    this.vehiclePlateMasked,
    required this.tripStatus,
    required this.currentStopIndex,
    required this.driverLat,
    required this.driverLng,
    required this.riderLat,
    required this.riderLng,
    required this.corridorStops,
    required this.estimatedEtaMinutes,
    required this.distanceMeters,
    required this.isWithinPickupRange,
    required this.maskedLineDisplay,
    required this.maskedLineActive,
    required this.chatActive,
    required this.gpsCheckPassed,
    required this.chatMessageCount,
    this.activeAlert,
    required this.counterpartMaskedLineNote,
    required this.qrRevoked,
    this.pickupVerifiedAt,
    this.completedAt,
  });

  factory TripSessionView({
    required int tripId,
    required int requestId,
    required int batchId,
    required int routeId,
    required int driverUserId,
    required int riderUserId,
    required String driverName,
    required String driverInitials,
    required String driverOrgName,
    required int driverReliabilityScore,
    required List<_ihxjd2eb.DocumentBadgeItem> driverDocuments,
    required String riderName,
    required String riderInitials,
    required String riderOrgName,
    required int riderReliabilityScore,
    required List<_ihxjd2eb.DocumentBadgeItem> riderDocuments,
    required String pickupStop,
    required String dropStop,
    required String vehicleLabel,
    String? vehiclePlateMasked,
    required String tripStatus,
    required int currentStopIndex,
    required double driverLat,
    required double driverLng,
    required double riderLat,
    required double riderLng,
    required List<_i8zd7cw7.RouteStop> corridorStops,
    required int estimatedEtaMinutes,
    required int distanceMeters,
    required bool isWithinPickupRange,
    required String maskedLineDisplay,
    required bool maskedLineActive,
    required bool chatActive,
    required bool gpsCheckPassed,
    required int chatMessageCount,
    _ig53f8ga.SafetyAlert? activeAlert,
    required String counterpartMaskedLineNote,
    required bool qrRevoked,
    DateTime? pickupVerifiedAt,
    DateTime? completedAt,
  }) = _TripSessionViewImpl;

  factory TripSessionView.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripSessionView(
      tripId: jsonSerialization['tripId'] as int,
      requestId: jsonSerialization['requestId'] as int,
      batchId: jsonSerialization['batchId'] as int,
      routeId: jsonSerialization['routeId'] as int,
      driverUserId: jsonSerialization['driverUserId'] as int,
      riderUserId: jsonSerialization['riderUserId'] as int,
      driverName: jsonSerialization['driverName'] as String,
      driverInitials: jsonSerialization['driverInitials'] as String,
      driverOrgName: jsonSerialization['driverOrgName'] as String,
      driverReliabilityScore:
          jsonSerialization['driverReliabilityScore'] as int,
      driverDocuments: _i2mgi976.Protocol()
          .deserialize<List<_ihxjd2eb.DocumentBadgeItem>>(
            jsonSerialization['driverDocuments'],
          ),
      riderName: jsonSerialization['riderName'] as String,
      riderInitials: jsonSerialization['riderInitials'] as String,
      riderOrgName: jsonSerialization['riderOrgName'] as String,
      riderReliabilityScore: jsonSerialization['riderReliabilityScore'] as int,
      riderDocuments: _i2mgi976.Protocol()
          .deserialize<List<_ihxjd2eb.DocumentBadgeItem>>(
            jsonSerialization['riderDocuments'],
          ),
      pickupStop: jsonSerialization['pickupStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      vehicleLabel: jsonSerialization['vehicleLabel'] as String,
      vehiclePlateMasked: jsonSerialization['vehiclePlateMasked'] as String?,
      tripStatus: jsonSerialization['tripStatus'] as String,
      currentStopIndex: jsonSerialization['currentStopIndex'] as int,
      driverLat: (jsonSerialization['driverLat'] as num).toDouble(),
      driverLng: (jsonSerialization['driverLng'] as num).toDouble(),
      riderLat: (jsonSerialization['riderLat'] as num).toDouble(),
      riderLng: (jsonSerialization['riderLng'] as num).toDouble(),
      corridorStops: _i2mgi976.Protocol()
          .deserialize<List<_i8zd7cw7.RouteStop>>(
            jsonSerialization['corridorStops'],
          ),
      estimatedEtaMinutes: jsonSerialization['estimatedEtaMinutes'] as int,
      distanceMeters: jsonSerialization['distanceMeters'] as int,
      isWithinPickupRange: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isWithinPickupRange'],
      ),
      maskedLineDisplay: jsonSerialization['maskedLineDisplay'] as String,
      maskedLineActive: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['maskedLineActive'],
      ),
      chatActive: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['chatActive'],
      ),
      gpsCheckPassed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['gpsCheckPassed'],
      ),
      chatMessageCount: jsonSerialization['chatMessageCount'] as int,
      activeAlert: jsonSerialization['activeAlert'] == null
          ? null
          : _i2mgi976.Protocol().deserialize<_ig53f8ga.SafetyAlert>(
              jsonSerialization['activeAlert'],
            ),
      counterpartMaskedLineNote:
          jsonSerialization['counterpartMaskedLineNote'] as String,
      qrRevoked: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['qrRevoked'],
      ),
      pickupVerifiedAt: jsonSerialization['pickupVerifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['pickupVerifiedAt'],
            ),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// TripSession id.
  int tripId;

  /// Linked RideRequest id.
  int requestId;

  /// Linked RideRequestBatch id.
  int batchId;

  /// Linked OfferedRoute id.
  int routeId;

  /// Driver user id.
  int driverUserId;

  /// Rider user id.
  int riderUserId;

  /// Driver display name.
  String driverName;

  /// Driver avatar initials.
  String driverInitials;

  /// Driver organization label.
  String driverOrgName;

  /// Driver ride attendance reliability score.
  int driverReliabilityScore;

  /// Exact verified/submitted document badges for the driver (Phase 2 helper).
  List<_ihxjd2eb.DocumentBadgeItem> driverDocuments;

  /// Rider display name.
  String riderName;

  /// Rider avatar initials.
  String riderInitials;

  /// Rider organization label.
  String riderOrgName;

  /// Rider ride attendance reliability score.
  int riderReliabilityScore;

  /// Exact verified/submitted document badges for the rider (Phase 2 helper).
  List<_ihxjd2eb.DocumentBadgeItem> riderDocuments;

  /// Pickup stop name.
  String pickupStop;

  /// Drop stop name.
  String dropStop;

  /// Vehicle label ('Car' or 'Bike').
  String vehicleLabel;

  /// Masked vehicle plate reference (e.g. 'TS 09 •• 4821').
  String? vehiclePlateMasked;

  /// Trip status: 'awaiting_pickup', 'in_ride', 'completed', or 'cancelled'.
  String tripStatus;

  /// Current stop index along corridorStops.
  int currentStopIndex;

  /// Live driver latitude.
  double driverLat;

  /// Live driver longitude.
  double driverLng;

  /// Rider pickup latitude.
  double riderLat;

  /// Rider pickup longitude.
  double riderLng;

  /// Ordered corridor stops (pickupStop .. dropStop) with coordinates.
  List<_i8zd7cw7.RouteStop> corridorStops;

  /// Estimated minutes remaining to drop-off.
  int estimatedEtaMinutes;

  /// Pure straight-line distance in meters between driver and rider/pickup.
  int distanceMeters;

  /// True when distanceMeters <= 150.
  bool isWithinPickupRange;

  /// Demo masked proxy line display.
  String maskedLineDisplay;

  /// Whether masked calling is active.
  bool maskedLineActive;

  /// Whether temporary trip chat is active.
  bool chatActive;

  /// Whether pickup GPS proximity check passed.
  bool gpsCheckPassed;

  /// Current count of stored chat messages (0 after completion purge).
  int chatMessageCount;

  /// Latest active SafetyAlert on this trip, if any.
  _ig53f8ga.SafetyAlert? activeAlert;

  /// Short note explaining masked calling privacy.
  String counterpartMaskedLineNote;

  /// True once pickup QR secret has been revoked/emptied.
  bool qrRevoked;

  /// Pickup verification timestamp.
  DateTime? pickupVerifiedAt;

  /// Trip completion timestamp.
  DateTime? completedAt;

  /// Returns a shallow copy of this [TripSessionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TripSessionView copyWith({
    int? tripId,
    int? requestId,
    int? batchId,
    int? routeId,
    int? driverUserId,
    int? riderUserId,
    String? driverName,
    String? driverInitials,
    String? driverOrgName,
    int? driverReliabilityScore,
    List<_ihxjd2eb.DocumentBadgeItem>? driverDocuments,
    String? riderName,
    String? riderInitials,
    String? riderOrgName,
    int? riderReliabilityScore,
    List<_ihxjd2eb.DocumentBadgeItem>? riderDocuments,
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
    List<_i8zd7cw7.RouteStop>? corridorStops,
    int? estimatedEtaMinutes,
    int? distanceMeters,
    bool? isWithinPickupRange,
    String? maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    int? chatMessageCount,
    _ig53f8ga.SafetyAlert? activeAlert =
        const _UndefinedTripSessionView$activeAlert(),
    String? counterpartMaskedLineNote,
    bool? qrRevoked,
    DateTime? pickupVerifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripSessionView',
      'tripId': tripId,
      'requestId': requestId,
      'batchId': batchId,
      'routeId': routeId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'driverName': driverName,
      'driverInitials': driverInitials,
      'driverOrgName': driverOrgName,
      'driverReliabilityScore': driverReliabilityScore,
      'driverDocuments': driverDocuments.toJson(valueToJson: (v) => v.toJson()),
      'riderName': riderName,
      'riderInitials': riderInitials,
      'riderOrgName': riderOrgName,
      'riderReliabilityScore': riderReliabilityScore,
      'riderDocuments': riderDocuments.toJson(valueToJson: (v) => v.toJson()),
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
      'corridorStops': corridorStops.toJson(valueToJson: (v) => v.toJson()),
      'estimatedEtaMinutes': estimatedEtaMinutes,
      'distanceMeters': distanceMeters,
      'isWithinPickupRange': isWithinPickupRange,
      'maskedLineDisplay': maskedLineDisplay,
      'maskedLineActive': maskedLineActive,
      'chatActive': chatActive,
      'gpsCheckPassed': gpsCheckPassed,
      'chatMessageCount': chatMessageCount,
      if (activeAlert != null) 'activeAlert': activeAlert?.toJson(),
      'counterpartMaskedLineNote': counterpartMaskedLineNote,
      'qrRevoked': qrRevoked,
      if (pickupVerifiedAt != null)
        'pickupVerifiedAt': pickupVerifiedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripSessionView',
      'tripId': tripId,
      'requestId': requestId,
      'batchId': batchId,
      'routeId': routeId,
      'driverUserId': driverUserId,
      'riderUserId': riderUserId,
      'driverName': driverName,
      'driverInitials': driverInitials,
      'driverOrgName': driverOrgName,
      'driverReliabilityScore': driverReliabilityScore,
      'driverDocuments': driverDocuments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'riderName': riderName,
      'riderInitials': riderInitials,
      'riderOrgName': riderOrgName,
      'riderReliabilityScore': riderReliabilityScore,
      'riderDocuments': riderDocuments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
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
      'corridorStops': corridorStops.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'estimatedEtaMinutes': estimatedEtaMinutes,
      'distanceMeters': distanceMeters,
      'isWithinPickupRange': isWithinPickupRange,
      'maskedLineDisplay': maskedLineDisplay,
      'maskedLineActive': maskedLineActive,
      'chatActive': chatActive,
      'gpsCheckPassed': gpsCheckPassed,
      'chatMessageCount': chatMessageCount,
      if (activeAlert != null) 'activeAlert': activeAlert?.toJsonForProtocol(),
      'counterpartMaskedLineNote': counterpartMaskedLineNote,
      'qrRevoked': qrRevoked,
      if (pickupVerifiedAt != null)
        'pickupVerifiedAt': pickupVerifiedAt?.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedTripSessionView$activeAlert extends _isc.UndefinedSentinel
    implements _ig53f8ga.SafetyAlert {
  const _UndefinedTripSessionView$activeAlert();
}

class _TripSessionViewImpl extends TripSessionView {
  _TripSessionViewImpl({
    required int tripId,
    required int requestId,
    required int batchId,
    required int routeId,
    required int driverUserId,
    required int riderUserId,
    required String driverName,
    required String driverInitials,
    required String driverOrgName,
    required int driverReliabilityScore,
    required List<_ihxjd2eb.DocumentBadgeItem> driverDocuments,
    required String riderName,
    required String riderInitials,
    required String riderOrgName,
    required int riderReliabilityScore,
    required List<_ihxjd2eb.DocumentBadgeItem> riderDocuments,
    required String pickupStop,
    required String dropStop,
    required String vehicleLabel,
    String? vehiclePlateMasked,
    required String tripStatus,
    required int currentStopIndex,
    required double driverLat,
    required double driverLng,
    required double riderLat,
    required double riderLng,
    required List<_i8zd7cw7.RouteStop> corridorStops,
    required int estimatedEtaMinutes,
    required int distanceMeters,
    required bool isWithinPickupRange,
    required String maskedLineDisplay,
    required bool maskedLineActive,
    required bool chatActive,
    required bool gpsCheckPassed,
    required int chatMessageCount,
    _ig53f8ga.SafetyAlert? activeAlert,
    required String counterpartMaskedLineNote,
    required bool qrRevoked,
    DateTime? pickupVerifiedAt,
    DateTime? completedAt,
  }) : super._(
         tripId: tripId,
         requestId: requestId,
         batchId: batchId,
         routeId: routeId,
         driverUserId: driverUserId,
         riderUserId: riderUserId,
         driverName: driverName,
         driverInitials: driverInitials,
         driverOrgName: driverOrgName,
         driverReliabilityScore: driverReliabilityScore,
         driverDocuments: driverDocuments,
         riderName: riderName,
         riderInitials: riderInitials,
         riderOrgName: riderOrgName,
         riderReliabilityScore: riderReliabilityScore,
         riderDocuments: riderDocuments,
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
         corridorStops: corridorStops,
         estimatedEtaMinutes: estimatedEtaMinutes,
         distanceMeters: distanceMeters,
         isWithinPickupRange: isWithinPickupRange,
         maskedLineDisplay: maskedLineDisplay,
         maskedLineActive: maskedLineActive,
         chatActive: chatActive,
         gpsCheckPassed: gpsCheckPassed,
         chatMessageCount: chatMessageCount,
         activeAlert: activeAlert,
         counterpartMaskedLineNote: counterpartMaskedLineNote,
         qrRevoked: qrRevoked,
         pickupVerifiedAt: pickupVerifiedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [TripSessionView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TripSessionView copyWith({
    int? tripId,
    int? requestId,
    int? batchId,
    int? routeId,
    int? driverUserId,
    int? riderUserId,
    String? driverName,
    String? driverInitials,
    String? driverOrgName,
    int? driverReliabilityScore,
    List<_ihxjd2eb.DocumentBadgeItem>? driverDocuments,
    String? riderName,
    String? riderInitials,
    String? riderOrgName,
    int? riderReliabilityScore,
    List<_ihxjd2eb.DocumentBadgeItem>? riderDocuments,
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
    List<_i8zd7cw7.RouteStop>? corridorStops,
    int? estimatedEtaMinutes,
    int? distanceMeters,
    bool? isWithinPickupRange,
    String? maskedLineDisplay,
    bool? maskedLineActive,
    bool? chatActive,
    bool? gpsCheckPassed,
    int? chatMessageCount,
    _ig53f8ga.SafetyAlert? activeAlert =
        const _UndefinedTripSessionView$activeAlert(),
    String? counterpartMaskedLineNote,
    bool? qrRevoked,
    DateTime? pickupVerifiedAt = const _isc.$UndefinedDateTime(),
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return TripSessionView(
      tripId: tripId ?? this.tripId,
      requestId: requestId ?? this.requestId,
      batchId: batchId ?? this.batchId,
      routeId: routeId ?? this.routeId,
      driverUserId: driverUserId ?? this.driverUserId,
      riderUserId: riderUserId ?? this.riderUserId,
      driverName: driverName ?? this.driverName,
      driverInitials: driverInitials ?? this.driverInitials,
      driverOrgName: driverOrgName ?? this.driverOrgName,
      driverReliabilityScore:
          driverReliabilityScore ?? this.driverReliabilityScore,
      driverDocuments:
          driverDocuments ??
          this.driverDocuments.map((e0) => e0.copyWith()).toList(),
      riderName: riderName ?? this.riderName,
      riderInitials: riderInitials ?? this.riderInitials,
      riderOrgName: riderOrgName ?? this.riderOrgName,
      riderReliabilityScore:
          riderReliabilityScore ?? this.riderReliabilityScore,
      riderDocuments:
          riderDocuments ??
          this.riderDocuments.map((e0) => e0.copyWith()).toList(),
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
      corridorStops:
          corridorStops ??
          this.corridorStops.map((e0) => e0.copyWith()).toList(),
      estimatedEtaMinutes: estimatedEtaMinutes ?? this.estimatedEtaMinutes,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      isWithinPickupRange: isWithinPickupRange ?? this.isWithinPickupRange,
      maskedLineDisplay: maskedLineDisplay ?? this.maskedLineDisplay,
      maskedLineActive: maskedLineActive ?? this.maskedLineActive,
      chatActive: chatActive ?? this.chatActive,
      gpsCheckPassed: gpsCheckPassed ?? this.gpsCheckPassed,
      chatMessageCount: chatMessageCount ?? this.chatMessageCount,
      activeAlert: activeAlert is _isc.UndefinedSentinel
          ? this.activeAlert?.copyWith()
          : activeAlert,
      counterpartMaskedLineNote:
          counterpartMaskedLineNote ?? this.counterpartMaskedLineNote,
      qrRevoked: qrRevoked ?? this.qrRevoked,
      pickupVerifiedAt: pickupVerifiedAt is _isc.UndefinedSentinel
          ? this.pickupVerifiedAt
          : pickupVerifiedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
