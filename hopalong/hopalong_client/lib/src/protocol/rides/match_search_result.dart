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
import '../rides/ride_match_item.dart' as _irjb50mc;

/// Response returned by findSmartMatches implementing 3-Tier Rare-Route Rescue.
abstract class MatchSearchResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MatchSearchResult._({
    required this.tier,
    required this.fromStop,
    required this.toStop,
    required this.directMatches,
    required this.meetPointMatches,
    required this.waitlistCount,
    required this.hasWaitlistSuggestion,
    bool? alreadyWaitlisted,
    required this.corridorTag,
  }) : alreadyWaitlisted = alreadyWaitlisted ?? false;

  factory MatchSearchResult({
    required String tier,
    required String fromStop,
    required String toStop,
    required List<_irjb50mc.RideMatchItem> directMatches,
    required List<_irjb50mc.RideMatchItem> meetPointMatches,
    required int waitlistCount,
    required bool hasWaitlistSuggestion,
    bool? alreadyWaitlisted,
    required String corridorTag,
  }) = _MatchSearchResultImpl;

  factory MatchSearchResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return MatchSearchResult(
      tier: jsonSerialization['tier'] as String,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      directMatches: _i2mgi976.Protocol()
          .deserialize<List<_irjb50mc.RideMatchItem>>(
            jsonSerialization['directMatches'],
          ),
      meetPointMatches: _i2mgi976.Protocol()
          .deserialize<List<_irjb50mc.RideMatchItem>>(
            jsonSerialization['meetPointMatches'],
          ),
      waitlistCount: jsonSerialization['waitlistCount'] as int,
      hasWaitlistSuggestion: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasWaitlistSuggestion'],
      ),
      alreadyWaitlisted: jsonSerialization['alreadyWaitlisted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['alreadyWaitlisted'],
            ),
      corridorTag: jsonSerialization['corridorTag'] as String,
    );
  }

  /// Winning tier: 'direct_overlap', 'smart_meet_point', or 'corridor_waitlist'.
  String tier;

  /// Requested origin stop.
  String fromStop;

  /// Requested destination stop.
  String toStop;

  /// Tier 1 direct route matches.
  List<_irjb50mc.RideMatchItem> directMatches;

  /// Tier 2 smart meet-point suggestions (populated when Tier 1 is empty).
  List<_irjb50mc.RideMatchItem> meetPointMatches;

  /// Current number of waiting commuters on this corridor.
  int waitlistCount;

  /// True when neither Tier 1 nor Tier 2 returned matches.
  bool hasWaitlistSuggestion;

  /// Whether the requesting user is already on this corridor's waitlist.
  bool alreadyWaitlisted;

  /// Normalized corridor label (e.g. 'Sainikpuri -> Financial District').
  String corridorTag;

  /// Returns a shallow copy of this [MatchSearchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MatchSearchResult copyWith({
    String? tier,
    String? fromStop,
    String? toStop,
    List<_irjb50mc.RideMatchItem>? directMatches,
    List<_irjb50mc.RideMatchItem>? meetPointMatches,
    int? waitlistCount,
    bool? hasWaitlistSuggestion,
    bool? alreadyWaitlisted,
    String? corridorTag,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MatchSearchResult',
      'tier': tier,
      'fromStop': fromStop,
      'toStop': toStop,
      'directMatches': directMatches.toJson(valueToJson: (v) => v.toJson()),
      'meetPointMatches': meetPointMatches.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'waitlistCount': waitlistCount,
      'hasWaitlistSuggestion': hasWaitlistSuggestion,
      'alreadyWaitlisted': alreadyWaitlisted,
      'corridorTag': corridorTag,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MatchSearchResult',
      'tier': tier,
      'fromStop': fromStop,
      'toStop': toStop,
      'directMatches': directMatches.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'meetPointMatches': meetPointMatches.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'waitlistCount': waitlistCount,
      'hasWaitlistSuggestion': hasWaitlistSuggestion,
      'alreadyWaitlisted': alreadyWaitlisted,
      'corridorTag': corridorTag,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MatchSearchResultImpl extends MatchSearchResult {
  _MatchSearchResultImpl({
    required String tier,
    required String fromStop,
    required String toStop,
    required List<_irjb50mc.RideMatchItem> directMatches,
    required List<_irjb50mc.RideMatchItem> meetPointMatches,
    required int waitlistCount,
    required bool hasWaitlistSuggestion,
    bool? alreadyWaitlisted,
    required String corridorTag,
  }) : super._(
         tier: tier,
         fromStop: fromStop,
         toStop: toStop,
         directMatches: directMatches,
         meetPointMatches: meetPointMatches,
         waitlistCount: waitlistCount,
         hasWaitlistSuggestion: hasWaitlistSuggestion,
         alreadyWaitlisted: alreadyWaitlisted,
         corridorTag: corridorTag,
       );

  /// Returns a shallow copy of this [MatchSearchResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MatchSearchResult copyWith({
    String? tier,
    String? fromStop,
    String? toStop,
    List<_irjb50mc.RideMatchItem>? directMatches,
    List<_irjb50mc.RideMatchItem>? meetPointMatches,
    int? waitlistCount,
    bool? hasWaitlistSuggestion,
    bool? alreadyWaitlisted,
    String? corridorTag,
  }) {
    return MatchSearchResult(
      tier: tier ?? this.tier,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      directMatches:
          directMatches ??
          this.directMatches.map((e0) => e0.copyWith()).toList(),
      meetPointMatches:
          meetPointMatches ??
          this.meetPointMatches.map((e0) => e0.copyWith()).toList(),
      waitlistCount: waitlistCount ?? this.waitlistCount,
      hasWaitlistSuggestion:
          hasWaitlistSuggestion ?? this.hasWaitlistSuggestion,
      alreadyWaitlisted: alreadyWaitlisted ?? this.alreadyWaitlisted,
      corridorTag: corridorTag ?? this.corridorTag,
    );
  }
}
