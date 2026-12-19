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

/// A daily recurring or one-off route offered by a driver.
abstract class OfferedRoute
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OfferedRoute._({
    this.id,
    required this.driverUserId,
    required this.title,
    required this.vehicleType,
    required this.departureTimeLabel,
    required this.departureMinutes,
    required this.repeatDays,
    required this.totalSeats,
    required this.estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) : womenOnlyOnly = womenOnlyOnly ?? false,
       isActive = isActive ?? true;

  factory OfferedRoute({
    int? id,
    required int driverUserId,
    required String title,
    required String vehicleType,
    required String departureTimeLabel,
    required int departureMinutes,
    required String repeatDays,
    required int totalSeats,
    required double estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) = _OfferedRouteImpl;

  factory OfferedRoute.fromJson(Map<String, dynamic> jsonSerialization) {
    return OfferedRoute(
      id: jsonSerialization['id'] as int?,
      driverUserId: jsonSerialization['driverUserId'] as int,
      title: jsonSerialization['title'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String,
      departureTimeLabel: jsonSerialization['departureTimeLabel'] as String,
      departureMinutes: jsonSerialization['departureMinutes'] as int,
      repeatDays: jsonSerialization['repeatDays'] as String,
      totalSeats: jsonSerialization['totalSeats'] as int,
      estimatedBaseFarePerKm:
          (jsonSerialization['estimatedBaseFarePerKm'] as num).toDouble(),
      womenOnlyOnly: jsonSerialization['womenOnlyOnly'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['womenOnlyOnly']),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Driver user id.
  int driverUserId;

  /// Short human-readable title (e.g. Secunderabad to MRCET).
  String title;

  /// Vehicle type: 'car' or 'bike'.
  String vehicleType;

  /// Formatted departure label (e.g. '08:30').
  String departureTimeLabel;

  /// Departure time expressed as minutes from midnight.
  int departureMinutes;

  /// Comma-separated repeat days (e.g. 'Mon,Tue,Wed,Thu,Fri').
  String repeatDays;

  /// Total passenger seats offered per segment.
  int totalSeats;

  /// Non-commercial fuel cost share per km (e.g. 4.0 car, 2.0 bike).
  double estimatedBaseFarePerKm;

  /// Whether this route is restricted to women riders only.
  bool womenOnlyOnly;

  /// Whether this route is currently active for matching.
  bool isActive;

  /// Returns a shallow copy of this [OfferedRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OfferedRoute copyWith({
    int? id,
    int? driverUserId,
    String? title,
    String? vehicleType,
    String? departureTimeLabel,
    int? departureMinutes,
    String? repeatDays,
    int? totalSeats,
    double? estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OfferedRoute',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'title': title,
      'vehicleType': vehicleType,
      'departureTimeLabel': departureTimeLabel,
      'departureMinutes': departureMinutes,
      'repeatDays': repeatDays,
      'totalSeats': totalSeats,
      'estimatedBaseFarePerKm': estimatedBaseFarePerKm,
      'womenOnlyOnly': womenOnlyOnly,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OfferedRoute',
      if (id != null) 'id': id,
      'driverUserId': driverUserId,
      'title': title,
      'vehicleType': vehicleType,
      'departureTimeLabel': departureTimeLabel,
      'departureMinutes': departureMinutes,
      'repeatDays': repeatDays,
      'totalSeats': totalSeats,
      'estimatedBaseFarePerKm': estimatedBaseFarePerKm,
      'womenOnlyOnly': womenOnlyOnly,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _OfferedRouteImpl extends OfferedRoute {
  _OfferedRouteImpl({
    int? id,
    required int driverUserId,
    required String title,
    required String vehicleType,
    required String departureTimeLabel,
    required int departureMinutes,
    required String repeatDays,
    required int totalSeats,
    required double estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) : super._(
         id: id,
         driverUserId: driverUserId,
         title: title,
         vehicleType: vehicleType,
         departureTimeLabel: departureTimeLabel,
         departureMinutes: departureMinutes,
         repeatDays: repeatDays,
         totalSeats: totalSeats,
         estimatedBaseFarePerKm: estimatedBaseFarePerKm,
         womenOnlyOnly: womenOnlyOnly,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [OfferedRoute]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OfferedRoute copyWith({
    Object? id = _Undefined,
    int? driverUserId,
    String? title,
    String? vehicleType,
    String? departureTimeLabel,
    int? departureMinutes,
    String? repeatDays,
    int? totalSeats,
    double? estimatedBaseFarePerKm,
    bool? womenOnlyOnly,
    bool? isActive,
  }) {
    return OfferedRoute(
      id: id is int? ? id : this.id,
      driverUserId: driverUserId ?? this.driverUserId,
      title: title ?? this.title,
      vehicleType: vehicleType ?? this.vehicleType,
      departureTimeLabel: departureTimeLabel ?? this.departureTimeLabel,
      departureMinutes: departureMinutes ?? this.departureMinutes,
      repeatDays: repeatDays ?? this.repeatDays,
      totalSeats: totalSeats ?? this.totalSeats,
      estimatedBaseFarePerKm:
          estimatedBaseFarePerKm ?? this.estimatedBaseFarePerKm,
      womenOnlyOnly: womenOnlyOnly ?? this.womenOnlyOnly,
      isActive: isActive ?? this.isActive,
    );
  }
}
