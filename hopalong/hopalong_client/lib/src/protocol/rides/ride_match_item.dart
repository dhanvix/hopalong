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
import '../rides/offered_route.dart' as _i1udew7w;
import '../users/app_user.dart' as _ispn7qta;
import '../users/document_badge_item.dart' as _ihxjd2eb;

/// A single matched route for Tier 1 direct overlap or Tier 2 smart meet-point.
abstract class RideMatchItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideMatchItem._({
    required this.matchTier,
    required this.route,
    required this.driver,
    required this.documents,
    required this.boardingStop,
    required this.dropStop,
    required this.pickupTimeLabel,
    required this.pickupMinutes,
    required this.distanceKm,
    required this.estimatedFareInr,
    bool? isRelaySeat,
    this.relayNote,
    this.meetPointWalkKm,
    this.meetPointMinutes,
    required this.availableSeats,
    bool? driverIsWomen,
    int? startSegmentIndex,
    int? endSegmentIndex,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
  }) : isRelaySeat = isRelaySeat ?? false,
       driverIsWomen = driverIsWomen ?? false,
       startSegmentIndex = startSegmentIndex ?? 0,
       endSegmentIndex = endSegmentIndex ?? 0,
       acceptanceProbability = acceptanceProbability ?? 70,
       acceptanceLabel = acceptanceLabel ?? 'Good',
       acceptanceReason = acceptanceReason ?? 'Verified route match';

  factory RideMatchItem({
    required String matchTier,
    required _i1udew7w.OfferedRoute route,
    required _ispn7qta.AppUser driver,
    required List<_ihxjd2eb.DocumentBadgeItem> documents,
    required String boardingStop,
    required String dropStop,
    required String pickupTimeLabel,
    required int pickupMinutes,
    required double distanceKm,
    required double estimatedFareInr,
    bool? isRelaySeat,
    String? relayNote,
    double? meetPointWalkKm,
    int? meetPointMinutes,
    required int availableSeats,
    bool? driverIsWomen,
    int? startSegmentIndex,
    int? endSegmentIndex,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
  }) = _RideMatchItemImpl;

  factory RideMatchItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return RideMatchItem(
      matchTier: jsonSerialization['matchTier'] as String,
      route: _i2mgi976.Protocol().deserialize<_i1udew7w.OfferedRoute>(
        jsonSerialization['route'],
      ),
      driver: _i2mgi976.Protocol().deserialize<_ispn7qta.AppUser>(
        jsonSerialization['driver'],
      ),
      documents: _i2mgi976.Protocol()
          .deserialize<List<_ihxjd2eb.DocumentBadgeItem>>(
            jsonSerialization['documents'],
          ),
      boardingStop: jsonSerialization['boardingStop'] as String,
      dropStop: jsonSerialization['dropStop'] as String,
      pickupTimeLabel: jsonSerialization['pickupTimeLabel'] as String,
      pickupMinutes: jsonSerialization['pickupMinutes'] as int,
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      estimatedFareInr: (jsonSerialization['estimatedFareInr'] as num)
          .toDouble(),
      isRelaySeat: jsonSerialization['isRelaySeat'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRelaySeat']),
      relayNote: jsonSerialization['relayNote'] as String?,
      meetPointWalkKm: (jsonSerialization['meetPointWalkKm'] as num?)
          ?.toDouble(),
      meetPointMinutes: jsonSerialization['meetPointMinutes'] as int?,
      availableSeats: jsonSerialization['availableSeats'] as int,
      driverIsWomen: jsonSerialization['driverIsWomen'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['driverIsWomen']),
      startSegmentIndex: jsonSerialization['startSegmentIndex'] as int?,
      endSegmentIndex: jsonSerialization['endSegmentIndex'] as int?,
      acceptanceProbability: jsonSerialization['acceptanceProbability'] as int?,
      acceptanceLabel: jsonSerialization['acceptanceLabel'] as String?,
      acceptanceReason: jsonSerialization['acceptanceReason'] as String?,
    );
  }

  /// Tier key: 'direct_overlap' or 'smart_meet_point'.
  String matchTier;

  /// Matched OfferedRoute.
  _i1udew7w.OfferedRoute route;

  /// Driver AppUser record.
  _ispn7qta.AppUser driver;

  /// Exact verified/submitted document badges from Phase 2.
  List<_ihxjd2eb.DocumentBadgeItem> documents;

  /// Boarding stop name (differs from rider origin for Tier 2).
  String boardingStop;

  /// Drop stop name.
  String dropStop;

  /// Formatted ETA at boarding stop (e.g. '08:38').
  String pickupTimeLabel;

  /// Pickup time in minutes from midnight.
  int pickupMinutes;

  /// Matched ride distance in km.
  double distanceKm;

  /// Non-commercial fuel cost share estimate in INR.
  double estimatedFareInr;

  /// Whether this match uses a relay seat handoff along the same route.
  bool isRelaySeat;

  /// Optional short relay note (e.g. 'Freed at Bowenpally').
  String? relayNote;

  /// Approximate distance to reach meet-point (Tier 2 only).
  double? meetPointWalkKm;

  /// Approximate travel minutes to reach meet-point (Tier 2 only).
  int? meetPointMinutes;

  /// Minimum open seats across the matched slice.
  int availableSeats;

  /// Whether the driver is eligible for Women-Only filtering.
  bool driverIsWomen;

  /// First matched segment index (inclusive).
  int startSegmentIndex;

  /// Last matched segment index (inclusive).
  int endSegmentIndex;

  /// Rule-based acceptance probability estimate (25-95).
  int acceptanceProbability;

  /// Acceptance label: 'High', 'Good', or 'Low'.
  String acceptanceLabel;

  /// Short plain-English reason for the estimate.
  String acceptanceReason;

  /// Returns a shallow copy of this [RideMatchItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideMatchItem copyWith({
    String? matchTier,
    _i1udew7w.OfferedRoute? route,
    _ispn7qta.AppUser? driver,
    List<_ihxjd2eb.DocumentBadgeItem>? documents,
    String? boardingStop,
    String? dropStop,
    String? pickupTimeLabel,
    int? pickupMinutes,
    double? distanceKm,
    double? estimatedFareInr,
    bool? isRelaySeat,
    String? relayNote,
    double? meetPointWalkKm,
    int? meetPointMinutes,
    int? availableSeats,
    bool? driverIsWomen,
    int? startSegmentIndex,
    int? endSegmentIndex,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideMatchItem',
      'matchTier': matchTier,
      'route': route.toJson(),
      'driver': driver.toJson(),
      'documents': documents.toJson(valueToJson: (v) => v.toJson()),
      'boardingStop': boardingStop,
      'dropStop': dropStop,
      'pickupTimeLabel': pickupTimeLabel,
      'pickupMinutes': pickupMinutes,
      'distanceKm': distanceKm,
      'estimatedFareInr': estimatedFareInr,
      'isRelaySeat': isRelaySeat,
      if (relayNote != null) 'relayNote': relayNote,
      if (meetPointWalkKm != null) 'meetPointWalkKm': meetPointWalkKm,
      if (meetPointMinutes != null) 'meetPointMinutes': meetPointMinutes,
      'availableSeats': availableSeats,
      'driverIsWomen': driverIsWomen,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'acceptanceProbability': acceptanceProbability,
      'acceptanceLabel': acceptanceLabel,
      'acceptanceReason': acceptanceReason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideMatchItem',
      'matchTier': matchTier,
      'route': route.toJsonForProtocol(),
      'driver': driver.toJsonForProtocol(),
      'documents': documents.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'boardingStop': boardingStop,
      'dropStop': dropStop,
      'pickupTimeLabel': pickupTimeLabel,
      'pickupMinutes': pickupMinutes,
      'distanceKm': distanceKm,
      'estimatedFareInr': estimatedFareInr,
      'isRelaySeat': isRelaySeat,
      if (relayNote != null) 'relayNote': relayNote,
      if (meetPointWalkKm != null) 'meetPointWalkKm': meetPointWalkKm,
      if (meetPointMinutes != null) 'meetPointMinutes': meetPointMinutes,
      'availableSeats': availableSeats,
      'driverIsWomen': driverIsWomen,
      'startSegmentIndex': startSegmentIndex,
      'endSegmentIndex': endSegmentIndex,
      'acceptanceProbability': acceptanceProbability,
      'acceptanceLabel': acceptanceLabel,
      'acceptanceReason': acceptanceReason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideMatchItemImpl extends RideMatchItem {
  _RideMatchItemImpl({
    required String matchTier,
    required _i1udew7w.OfferedRoute route,
    required _ispn7qta.AppUser driver,
    required List<_ihxjd2eb.DocumentBadgeItem> documents,
    required String boardingStop,
    required String dropStop,
    required String pickupTimeLabel,
    required int pickupMinutes,
    required double distanceKm,
    required double estimatedFareInr,
    bool? isRelaySeat,
    String? relayNote,
    double? meetPointWalkKm,
    int? meetPointMinutes,
    required int availableSeats,
    bool? driverIsWomen,
    int? startSegmentIndex,
    int? endSegmentIndex,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
  }) : super._(
         matchTier: matchTier,
         route: route,
         driver: driver,
         documents: documents,
         boardingStop: boardingStop,
         dropStop: dropStop,
         pickupTimeLabel: pickupTimeLabel,
         pickupMinutes: pickupMinutes,
         distanceKm: distanceKm,
         estimatedFareInr: estimatedFareInr,
         isRelaySeat: isRelaySeat,
         relayNote: relayNote,
         meetPointWalkKm: meetPointWalkKm,
         meetPointMinutes: meetPointMinutes,
         availableSeats: availableSeats,
         driverIsWomen: driverIsWomen,
         startSegmentIndex: startSegmentIndex,
         endSegmentIndex: endSegmentIndex,
         acceptanceProbability: acceptanceProbability,
         acceptanceLabel: acceptanceLabel,
         acceptanceReason: acceptanceReason,
       );

  /// Returns a shallow copy of this [RideMatchItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideMatchItem copyWith({
    String? matchTier,
    _i1udew7w.OfferedRoute? route,
    _ispn7qta.AppUser? driver,
    List<_ihxjd2eb.DocumentBadgeItem>? documents,
    String? boardingStop,
    String? dropStop,
    String? pickupTimeLabel,
    int? pickupMinutes,
    double? distanceKm,
    double? estimatedFareInr,
    bool? isRelaySeat,
    Object? relayNote = _Undefined,
    Object? meetPointWalkKm = _Undefined,
    Object? meetPointMinutes = _Undefined,
    int? availableSeats,
    bool? driverIsWomen,
    int? startSegmentIndex,
    int? endSegmentIndex,
    int? acceptanceProbability,
    String? acceptanceLabel,
    String? acceptanceReason,
  }) {
    return RideMatchItem(
      matchTier: matchTier ?? this.matchTier,
      route: route ?? this.route.copyWith(),
      driver: driver ?? this.driver.copyWith(),
      documents:
          documents ?? this.documents.map((e0) => e0.copyWith()).toList(),
      boardingStop: boardingStop ?? this.boardingStop,
      dropStop: dropStop ?? this.dropStop,
      pickupTimeLabel: pickupTimeLabel ?? this.pickupTimeLabel,
      pickupMinutes: pickupMinutes ?? this.pickupMinutes,
      distanceKm: distanceKm ?? this.distanceKm,
      estimatedFareInr: estimatedFareInr ?? this.estimatedFareInr,
      isRelaySeat: isRelaySeat ?? this.isRelaySeat,
      relayNote: relayNote is String? ? relayNote : this.relayNote,
      meetPointWalkKm: meetPointWalkKm is double?
          ? meetPointWalkKm
          : this.meetPointWalkKm,
      meetPointMinutes: meetPointMinutes is int?
          ? meetPointMinutes
          : this.meetPointMinutes,
      availableSeats: availableSeats ?? this.availableSeats,
      driverIsWomen: driverIsWomen ?? this.driverIsWomen,
      startSegmentIndex: startSegmentIndex ?? this.startSegmentIndex,
      endSegmentIndex: endSegmentIndex ?? this.endSegmentIndex,
      acceptanceProbability:
          acceptanceProbability ?? this.acceptanceProbability,
      acceptanceLabel: acceptanceLabel ?? this.acceptanceLabel,
      acceptanceReason: acceptanceReason ?? this.acceptanceReason,
    );
  }
}
