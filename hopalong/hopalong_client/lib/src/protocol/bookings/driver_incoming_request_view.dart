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
import '../bookings/ride_request.dart' as _ip7dbdds;
import '../users/app_user.dart' as _ispn7qta;
import '../users/document_badge_item.dart' as _ihxjd2eb;

/// Incoming request card payload for the Drive tab.
abstract class DriverIncomingRequestView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverIncomingRequestView._({
    required this.request,
    required this.rider,
    required this.riderDocuments,
    this.relayNote,
    required this.routeTitle,
    required this.vehicleType,
  });

  factory DriverIncomingRequestView({
    required _ip7dbdds.RideRequest request,
    required _ispn7qta.AppUser rider,
    required List<_ihxjd2eb.DocumentBadgeItem> riderDocuments,
    String? relayNote,
    required String routeTitle,
    required String vehicleType,
  }) = _DriverIncomingRequestViewImpl;

  factory DriverIncomingRequestView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverIncomingRequestView(
      request: _i2mgi976.Protocol().deserialize<_ip7dbdds.RideRequest>(
        jsonSerialization['request'],
      ),
      rider: _i2mgi976.Protocol().deserialize<_ispn7qta.AppUser>(
        jsonSerialization['rider'],
      ),
      riderDocuments: _i2mgi976.Protocol()
          .deserialize<List<_ihxjd2eb.DocumentBadgeItem>>(
            jsonSerialization['riderDocuments'],
          ),
      relayNote: jsonSerialization['relayNote'] as String?,
      routeTitle: jsonSerialization['routeTitle'] as String,
      vehicleType: jsonSerialization['vehicleType'] as String,
    );
  }

  /// Underlying RideRequest row.
  _ip7dbdds.RideRequest request;

  /// Rider user info.
  _ispn7qta.AppUser rider;

  /// Exact verified or submitted document badges for the rider.
  List<_ihxjd2eb.DocumentBadgeItem> riderDocuments;

  /// Optional relay note if the seat was used before or after this slice.
  String? relayNote;

  /// Route title (e.g. Secunderabad -> MRCET).
  String routeTitle;

  /// Vehicle type: 'car' or 'bike'.
  String vehicleType;

  /// Returns a shallow copy of this [DriverIncomingRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverIncomingRequestView copyWith({
    _ip7dbdds.RideRequest? request,
    _ispn7qta.AppUser? rider,
    List<_ihxjd2eb.DocumentBadgeItem>? riderDocuments,
    String? relayNote,
    String? routeTitle,
    String? vehicleType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverIncomingRequestView',
      'request': request.toJson(),
      'rider': rider.toJson(),
      'riderDocuments': riderDocuments.toJson(valueToJson: (v) => v.toJson()),
      if (relayNote != null) 'relayNote': relayNote,
      'routeTitle': routeTitle,
      'vehicleType': vehicleType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverIncomingRequestView',
      'request': request.toJsonForProtocol(),
      'rider': rider.toJsonForProtocol(),
      'riderDocuments': riderDocuments.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      if (relayNote != null) 'relayNote': relayNote,
      'routeTitle': routeTitle,
      'vehicleType': vehicleType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DriverIncomingRequestViewImpl extends DriverIncomingRequestView {
  _DriverIncomingRequestViewImpl({
    required _ip7dbdds.RideRequest request,
    required _ispn7qta.AppUser rider,
    required List<_ihxjd2eb.DocumentBadgeItem> riderDocuments,
    String? relayNote,
    required String routeTitle,
    required String vehicleType,
  }) : super._(
         request: request,
         rider: rider,
         riderDocuments: riderDocuments,
         relayNote: relayNote,
         routeTitle: routeTitle,
         vehicleType: vehicleType,
       );

  /// Returns a shallow copy of this [DriverIncomingRequestView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverIncomingRequestView copyWith({
    _ip7dbdds.RideRequest? request,
    _ispn7qta.AppUser? rider,
    List<_ihxjd2eb.DocumentBadgeItem>? riderDocuments,
    Object? relayNote = _Undefined,
    String? routeTitle,
    String? vehicleType,
  }) {
    return DriverIncomingRequestView(
      request: request ?? this.request.copyWith(),
      rider: rider ?? this.rider.copyWith(),
      riderDocuments:
          riderDocuments ??
          this.riderDocuments.map((e0) => e0.copyWith()).toList(),
      relayNote: relayNote is String? ? relayNote : this.relayNote,
      routeTitle: routeTitle ?? this.routeTitle,
      vehicleType: vehicleType ?? this.vehicleType,
    );
  }
}
