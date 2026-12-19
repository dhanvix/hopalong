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
import 'package:hopalong_server/src/generated/protocol.dart' as _icphf9fi;
import 'package:serverpod/serverpod.dart' as _is;
import '../rides/offered_route.dart' as _i1udew7w;
import '../rides/segment_display_info.dart' as _ipfxt3nr;

/// Driver's offered route paired with its ordered relay segment timeline.
abstract class DriverRouteView
    implements _is.SerializableModel, _is.ProtocolSerialization {
  DriverRouteView._({
    required this.route,
    required this.driverName,
    required this.driverInitials,
    required this.segments,
  });

  factory DriverRouteView({
    required _i1udew7w.OfferedRoute route,
    required String driverName,
    required String driverInitials,
    required List<_ipfxt3nr.SegmentDisplayInfo> segments,
  }) = _DriverRouteViewImpl;

  factory DriverRouteView.fromJson(Map<String, dynamic> jsonSerialization) {
    return DriverRouteView(
      route: _icphf9fi.Protocol().deserialize<_i1udew7w.OfferedRoute>(
        jsonSerialization['route'],
      ),
      driverName: jsonSerialization['driverName'] as String,
      driverInitials: jsonSerialization['driverInitials'] as String,
      segments: _icphf9fi.Protocol()
          .deserialize<List<_ipfxt3nr.SegmentDisplayInfo>>(
            jsonSerialization['segments'],
          ),
    );
  }

  /// Underlying offered route.
  _i1udew7w.OfferedRoute route;

  /// Driver display name.
  String driverName;

  /// Driver avatar initials.
  String driverInitials;

  /// Ordered segments with occupant notes.
  List<_ipfxt3nr.SegmentDisplayInfo> segments;

  /// Returns a shallow copy of this [DriverRouteView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DriverRouteView copyWith({
    _i1udew7w.OfferedRoute? route,
    String? driverName,
    String? driverInitials,
    List<_ipfxt3nr.SegmentDisplayInfo>? segments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverRouteView',
      'route': route.toJson(),
      'driverName': driverName,
      'driverInitials': driverInitials,
      'segments': segments.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverRouteView',
      'route': route.toJsonForProtocol(),
      'driverName': driverName,
      'driverInitials': driverInitials,
      'segments': segments.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _DriverRouteViewImpl extends DriverRouteView {
  _DriverRouteViewImpl({
    required _i1udew7w.OfferedRoute route,
    required String driverName,
    required String driverInitials,
    required List<_ipfxt3nr.SegmentDisplayInfo> segments,
  }) : super._(
         route: route,
         driverName: driverName,
         driverInitials: driverInitials,
         segments: segments,
       );

  /// Returns a shallow copy of this [DriverRouteView]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  DriverRouteView copyWith({
    _i1udew7w.OfferedRoute? route,
    String? driverName,
    String? driverInitials,
    List<_ipfxt3nr.SegmentDisplayInfo>? segments,
  }) {
    return DriverRouteView(
      route: route ?? this.route.copyWith(),
      driverName: driverName ?? this.driverName,
      driverInitials: driverInitials ?? this.driverInitials,
      segments: segments ?? this.segments.map((e0) => e0.copyWith()).toList(),
    );
  }
}
