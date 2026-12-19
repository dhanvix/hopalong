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
import '../settlements/cost_split_settlement.dart' as _ipvl9rmp;
import '../settlements/fare_dispute.dart' as _iwy1dl34;

/// Enriched cost-split settlement view for the Cost Split & UPI sheet.
abstract class CostSplitView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CostSplitView._({
    required this.settlement,
    required this.driverName,
    required this.riderName,
    required this.routeLabel,
    required this.formulaExplanation,
    this.latestDispute,
  });

  factory CostSplitView({
    required _ipvl9rmp.CostSplitSettlement settlement,
    required String driverName,
    required String riderName,
    required String routeLabel,
    required String formulaExplanation,
    _iwy1dl34.FareDispute? latestDispute,
  }) = _CostSplitViewImpl;

  factory CostSplitView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CostSplitView(
      settlement: _i2mgi976.Protocol()
          .deserialize<_ipvl9rmp.CostSplitSettlement>(
            jsonSerialization['settlement'],
          ),
      driverName: jsonSerialization['driverName'] as String,
      riderName: jsonSerialization['riderName'] as String,
      routeLabel: jsonSerialization['routeLabel'] as String,
      formulaExplanation: jsonSerialization['formulaExplanation'] as String,
      latestDispute: jsonSerialization['latestDispute'] == null
          ? null
          : _i2mgi976.Protocol().deserialize<_iwy1dl34.FareDispute>(
              jsonSerialization['latestDispute'],
            ),
    );
  }

  /// Underlying CostSplitSettlement row.
  _ipvl9rmp.CostSplitSettlement settlement;

  /// Driver display name.
  String driverName;

  /// Rider display name.
  String riderName;

  /// Route label (e.g. Bowenpally -> MRCET).
  String routeLabel;

  /// Short pricing formula explanation.
  String formulaExplanation;

  /// Latest FareDispute attached to this settlement, if any.
  _iwy1dl34.FareDispute? latestDispute;

  /// Returns a shallow copy of this [CostSplitView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CostSplitView copyWith({
    _ipvl9rmp.CostSplitSettlement? settlement,
    String? driverName,
    String? riderName,
    String? routeLabel,
    String? formulaExplanation,
    _iwy1dl34.FareDispute? latestDispute =
        const _UndefinedCostSplitView$latestDispute(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CostSplitView',
      'settlement': settlement.toJson(),
      'driverName': driverName,
      'riderName': riderName,
      'routeLabel': routeLabel,
      'formulaExplanation': formulaExplanation,
      if (latestDispute != null) 'latestDispute': latestDispute?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CostSplitView',
      'settlement': settlement.toJsonForProtocol(),
      'driverName': driverName,
      'riderName': riderName,
      'routeLabel': routeLabel,
      'formulaExplanation': formulaExplanation,
      if (latestDispute != null)
        'latestDispute': latestDispute?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCostSplitView$latestDispute extends _isc.UndefinedSentinel
    implements _iwy1dl34.FareDispute {
  const _UndefinedCostSplitView$latestDispute();
}

class _CostSplitViewImpl extends CostSplitView {
  _CostSplitViewImpl({
    required _ipvl9rmp.CostSplitSettlement settlement,
    required String driverName,
    required String riderName,
    required String routeLabel,
    required String formulaExplanation,
    _iwy1dl34.FareDispute? latestDispute,
  }) : super._(
         settlement: settlement,
         driverName: driverName,
         riderName: riderName,
         routeLabel: routeLabel,
         formulaExplanation: formulaExplanation,
         latestDispute: latestDispute,
       );

  /// Returns a shallow copy of this [CostSplitView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CostSplitView copyWith({
    _ipvl9rmp.CostSplitSettlement? settlement,
    String? driverName,
    String? riderName,
    String? routeLabel,
    String? formulaExplanation,
    _iwy1dl34.FareDispute? latestDispute =
        const _UndefinedCostSplitView$latestDispute(),
  }) {
    return CostSplitView(
      settlement: settlement ?? this.settlement.copyWith(),
      driverName: driverName ?? this.driverName,
      riderName: riderName ?? this.riderName,
      routeLabel: routeLabel ?? this.routeLabel,
      formulaExplanation: formulaExplanation ?? this.formulaExplanation,
      latestDispute: latestDispute is _isc.UndefinedSentinel
          ? this.latestDispute?.copyWith()
          : latestDispute,
    );
  }
}
