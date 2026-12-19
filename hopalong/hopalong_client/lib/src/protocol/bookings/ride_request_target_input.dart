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

/// Target match input when creating one or more ride requests.
abstract class RideRequestTargetInput
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RideRequestTargetInput._({
    required this.routeId,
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
  });

  factory RideRequestTargetInput({
    required int routeId,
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
  }) = _RideRequestTargetInputImpl;

  factory RideRequestTargetInput.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return RideRequestTargetInput(
      routeId: jsonSerialization['routeId'] as int,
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
    );
  }

  /// Target OfferedRoute id.
  int routeId;

  /// Match tier: 'direct_overlap' or 'smart_meet_point'.
  String matchTier;

  /// Boarding stop name.
  String pickupStop;

  /// Drop stop name.
  String dropStop;

  /// First segment index (inclusive).
  int startSegmentIndex;

  /// Last segment index (inclusive).
  int endSegmentIndex;

  /// Formatted pickup ETA label.
  String pickupTimeLabel;

  /// Estimated fuel-share fare (INR).
  double estimatedFare;

  /// Optional meet-point note for Tier 2 suggestions.
  String? meetPointNote;

  /// Pre-computed acceptance probability estimate.
  int acceptanceProbability;

  /// Pre-computed acceptance label ('High', 'Good', 'Low').
  String acceptanceLabel;

  /// Pre-computed short plain-English reason.
  String acceptanceReason;

  /// Returns a shallow copy of this [RideRequestTargetInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RideRequestTargetInput copyWith({
    int? routeId,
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
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RideRequestTargetInput',
      'routeId': routeId,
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
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RideRequestTargetInput',
      'routeId': routeId,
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
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RideRequestTargetInputImpl extends RideRequestTargetInput {
  _RideRequestTargetInputImpl({
    required int routeId,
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
  }) : super._(
         routeId: routeId,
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
       );

  /// Returns a shallow copy of this [RideRequestTargetInput]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RideRequestTargetInput copyWith({
    int? routeId,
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
  }) {
    return RideRequestTargetInput(
      routeId: routeId ?? this.routeId,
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
    );
  }
}
