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

/// A single enriched RideRequest item inside a rider's FunnelUpdateView.
abstract class FunnelRequestItemView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FunnelRequestItemView._({
    required this.request,
    required this.driver,
    required this.vehicleType,
    required this.documents,
    bool? isRelaySeat,
    this.relayNote,
  }) : isRelaySeat = isRelaySeat ?? false;

  factory FunnelRequestItemView({
    required _ip7dbdds.RideRequest request,
    required _ispn7qta.AppUser driver,
    required String vehicleType,
    required List<_ihxjd2eb.DocumentBadgeItem> documents,
    bool? isRelaySeat,
    String? relayNote,
  }) = _FunnelRequestItemViewImpl;

  factory FunnelRequestItemView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return FunnelRequestItemView(
      request: _i2mgi976.Protocol().deserialize<_ip7dbdds.RideRequest>(
        jsonSerialization['request'],
      ),
      driver: _i2mgi976.Protocol().deserialize<_ispn7qta.AppUser>(
        jsonSerialization['driver'],
      ),
      vehicleType: jsonSerialization['vehicleType'] as String,
      documents: _i2mgi976.Protocol()
          .deserialize<List<_ihxjd2eb.DocumentBadgeItem>>(
            jsonSerialization['documents'],
          ),
      isRelaySeat: jsonSerialization['isRelaySeat'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isRelaySeat']),
      relayNote: jsonSerialization['relayNote'] as String?,
    );
  }

  /// Underlying RideRequest row.
  _ip7dbdds.RideRequest request;

  /// Driver user info.
  _ispn7qta.AppUser driver;

  /// Vehicle type: 'car' or 'bike'.
  String vehicleType;

  /// Exact verified or submitted document badges from Phase 2.
  List<_ihxjd2eb.DocumentBadgeItem> documents;

  /// True when the slice involves a relay seat handoff.
  bool isRelaySeat;

  /// Optional relay note (e.g. 'Freed at Bowenpally').
  String? relayNote;

  /// Returns a shallow copy of this [FunnelRequestItemView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FunnelRequestItemView copyWith({
    _ip7dbdds.RideRequest? request,
    _ispn7qta.AppUser? driver,
    String? vehicleType,
    List<_ihxjd2eb.DocumentBadgeItem>? documents,
    bool? isRelaySeat,
    String? relayNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FunnelRequestItemView',
      'request': request.toJson(),
      'driver': driver.toJson(),
      'vehicleType': vehicleType,
      'documents': documents.toJson(valueToJson: (v) => v.toJson()),
      'isRelaySeat': isRelaySeat,
      if (relayNote != null) 'relayNote': relayNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FunnelRequestItemView',
      'request': request.toJsonForProtocol(),
      'driver': driver.toJsonForProtocol(),
      'vehicleType': vehicleType,
      'documents': documents.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'isRelaySeat': isRelaySeat,
      if (relayNote != null) 'relayNote': relayNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FunnelRequestItemViewImpl extends FunnelRequestItemView {
  _FunnelRequestItemViewImpl({
    required _ip7dbdds.RideRequest request,
    required _ispn7qta.AppUser driver,
    required String vehicleType,
    required List<_ihxjd2eb.DocumentBadgeItem> documents,
    bool? isRelaySeat,
    String? relayNote,
  }) : super._(
         request: request,
         driver: driver,
         vehicleType: vehicleType,
         documents: documents,
         isRelaySeat: isRelaySeat,
         relayNote: relayNote,
       );

  /// Returns a shallow copy of this [FunnelRequestItemView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FunnelRequestItemView copyWith({
    _ip7dbdds.RideRequest? request,
    _ispn7qta.AppUser? driver,
    String? vehicleType,
    List<_ihxjd2eb.DocumentBadgeItem>? documents,
    bool? isRelaySeat,
    Object? relayNote = _Undefined,
  }) {
    return FunnelRequestItemView(
      request: request ?? this.request.copyWith(),
      driver: driver ?? this.driver.copyWith(),
      vehicleType: vehicleType ?? this.vehicleType,
      documents:
          documents ?? this.documents.map((e0) => e0.copyWith()).toList(),
      isRelaySeat: isRelaySeat ?? this.isRelaySeat,
      relayNote: relayNote is String? ? relayNote : this.relayNote,
    );
  }
}
