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
import '../rides/route_segment.dart' as _iwwen9e2;

/// Segment details enriched with relay occupant labels for the Drive timeline.
abstract class SegmentDisplayInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SegmentDisplayInfo._({
    required this.segment,
    required this.occupantLabels,
  });

  factory SegmentDisplayInfo({
    required _iwwen9e2.RouteSegment segment,
    required List<String> occupantLabels,
  }) = _SegmentDisplayInfoImpl;

  factory SegmentDisplayInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return SegmentDisplayInfo(
      segment: _i2mgi976.Protocol().deserialize<_iwwen9e2.RouteSegment>(
        jsonSerialization['segment'],
      ),
      occupantLabels: _i2mgi976.Protocol().deserialize<List<String>>(
        jsonSerialization['occupantLabels'],
      ),
    );
  }

  /// Underlying route segment.
  _iwwen9e2.RouteSegment segment;

  /// Human-readable occupant labels on this segment (e.g. 'Neha: Secunderabad → Bowenpally').
  List<String> occupantLabels;

  /// Returns a shallow copy of this [SegmentDisplayInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SegmentDisplayInfo copyWith({
    _iwwen9e2.RouteSegment? segment,
    List<String>? occupantLabels,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SegmentDisplayInfo',
      'segment': segment.toJson(),
      'occupantLabels': occupantLabels.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SegmentDisplayInfo',
      'segment': segment.toJsonForProtocol(),
      'occupantLabels': occupantLabels.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SegmentDisplayInfoImpl extends SegmentDisplayInfo {
  _SegmentDisplayInfoImpl({
    required _iwwen9e2.RouteSegment segment,
    required List<String> occupantLabels,
  }) : super._(
         segment: segment,
         occupantLabels: occupantLabels,
       );

  /// Returns a shallow copy of this [SegmentDisplayInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SegmentDisplayInfo copyWith({
    _iwwen9e2.RouteSegment? segment,
    List<String>? occupantLabels,
  }) {
    return SegmentDisplayInfo(
      segment: segment ?? this.segment.copyWith(),
      occupantLabels:
          occupantLabels ?? this.occupantLabels.map((e0) => e0).toList(),
    );
  }
}
