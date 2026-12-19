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
import '../rides/recurring_ride_plan.dart' as _i67s7bfj;
import '../rides/ride_match_item.dart' as _irjb50mc;

/// Morning Autopilot card payload combining the active recurring plan and top live match.
abstract class MorningAutopilotView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MorningAutopilotView._({
    required this.plan,
    this.topMatch,
  });

  factory MorningAutopilotView({
    required _i67s7bfj.RecurringRidePlan plan,
    _irjb50mc.RideMatchItem? topMatch,
  }) = _MorningAutopilotViewImpl;

  factory MorningAutopilotView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return MorningAutopilotView(
      plan: _i2mgi976.Protocol().deserialize<_i67s7bfj.RecurringRidePlan>(
        jsonSerialization['plan'],
      ),
      topMatch: jsonSerialization['topMatch'] == null
          ? null
          : _i2mgi976.Protocol().deserialize<_irjb50mc.RideMatchItem>(
              jsonSerialization['topMatch'],
            ),
    );
  }

  /// Rider's active recurring schedule.
  _i67s7bfj.RecurringRidePlan plan;

  /// Best matching live route, or null if none available yet.
  _irjb50mc.RideMatchItem? topMatch;

  /// Returns a shallow copy of this [MorningAutopilotView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MorningAutopilotView copyWith({
    _i67s7bfj.RecurringRidePlan? plan,
    _irjb50mc.RideMatchItem? topMatch =
        const _UndefinedMorningAutopilotView$topMatch(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MorningAutopilotView',
      'plan': plan.toJson(),
      if (topMatch != null) 'topMatch': topMatch?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MorningAutopilotView',
      'plan': plan.toJsonForProtocol(),
      if (topMatch != null) 'topMatch': topMatch?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedMorningAutopilotView$topMatch extends _isc.UndefinedSentinel
    implements _irjb50mc.RideMatchItem {
  const _UndefinedMorningAutopilotView$topMatch();
}

class _MorningAutopilotViewImpl extends MorningAutopilotView {
  _MorningAutopilotViewImpl({
    required _i67s7bfj.RecurringRidePlan plan,
    _irjb50mc.RideMatchItem? topMatch,
  }) : super._(
         plan: plan,
         topMatch: topMatch,
       );

  /// Returns a shallow copy of this [MorningAutopilotView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MorningAutopilotView copyWith({
    _i67s7bfj.RecurringRidePlan? plan,
    _irjb50mc.RideMatchItem? topMatch =
        const _UndefinedMorningAutopilotView$topMatch(),
  }) {
    return MorningAutopilotView(
      plan: plan ?? this.plan.copyWith(),
      topMatch: topMatch is _isc.UndefinedSentinel
          ? this.topMatch?.copyWith()
          : topMatch,
    );
  }
}
