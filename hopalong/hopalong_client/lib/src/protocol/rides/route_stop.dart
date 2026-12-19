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

/// A curated Hyderabad stop with coordinates for local distance math.
abstract class RouteStop
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RouteStop._({
    required this.name,
    required this.latitude,
    required this.longitude,
    int? sequenceIndex,
  }) : sequenceIndex = sequenceIndex ?? 0;

  factory RouteStop({
    required String name,
    required double latitude,
    required double longitude,
    int? sequenceIndex,
  }) = _RouteStopImpl;

  factory RouteStop.fromJson(Map<String, dynamic> jsonSerialization) {
    return RouteStop(
      name: jsonSerialization['name'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      sequenceIndex: jsonSerialization['sequenceIndex'] as int?,
    );
  }

  /// Display name of the stop.
  String name;

  /// Latitude coordinate.
  double latitude;

  /// Longitude coordinate.
  double longitude;

  /// Optional sequence index along a route.
  int sequenceIndex;

  /// Returns a shallow copy of this [RouteStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RouteStop copyWith({
    String? name,
    double? latitude,
    double? longitude,
    int? sequenceIndex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RouteStop',
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'sequenceIndex': sequenceIndex,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RouteStop',
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'sequenceIndex': sequenceIndex,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RouteStopImpl extends RouteStop {
  _RouteStopImpl({
    required String name,
    required double latitude,
    required double longitude,
    int? sequenceIndex,
  }) : super._(
         name: name,
         latitude: latitude,
         longitude: longitude,
         sequenceIndex: sequenceIndex,
       );

  /// Returns a shallow copy of this [RouteStop]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RouteStop copyWith({
    String? name,
    double? latitude,
    double? longitude,
    int? sequenceIndex,
  }) {
    return RouteStop(
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      sequenceIndex: sequenceIndex ?? this.sequenceIndex,
    );
  }
}
