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
import '../bookings/funnel_request_item_view.dart' as _it25r4le;
import '../bookings/ride_request_batch.dart' as _iy99tdek;

/// Live view of a rider's request batch and all driver responses.
abstract class FunnelUpdateView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FunnelUpdateView._({
    required this.batch,
    required this.requests,
    required this.sentCount,
    required this.seenCount,
    required this.acceptedCount,
    required this.declinedCount,
  });

  factory FunnelUpdateView({
    required _iy99tdek.RideRequestBatch batch,
    required List<_it25r4le.FunnelRequestItemView> requests,
    required int sentCount,
    required int seenCount,
    required int acceptedCount,
    required int declinedCount,
  }) = _FunnelUpdateViewImpl;

  factory FunnelUpdateView.fromJson(Map<String, dynamic> jsonSerialization) {
    return FunnelUpdateView(
      batch: _i2mgi976.Protocol().deserialize<_iy99tdek.RideRequestBatch>(
        jsonSerialization['batch'],
      ),
      requests: _i2mgi976.Protocol()
          .deserialize<List<_it25r4le.FunnelRequestItemView>>(
            jsonSerialization['requests'],
          ),
      sentCount: jsonSerialization['sentCount'] as int,
      seenCount: jsonSerialization['seenCount'] as int,
      acceptedCount: jsonSerialization['acceptedCount'] as int,
      declinedCount: jsonSerialization['declinedCount'] as int,
    );
  }

  /// Request batch metadata.
  _iy99tdek.RideRequestBatch batch;

  /// Enriched request items with driver info and document badges.
  List<_it25r4le.FunnelRequestItemView> requests;

  /// Count of requests currently in 'sent' status.
  int sentCount;

  /// Count of requests currently in 'seen' status.
  int seenCount;

  /// Count of requests currently in 'accepted' or 'confirmed' status.
  int acceptedCount;

  /// Count of requests currently in 'declined' status.
  int declinedCount;

  /// Returns a shallow copy of this [FunnelUpdateView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FunnelUpdateView copyWith({
    _iy99tdek.RideRequestBatch? batch,
    List<_it25r4le.FunnelRequestItemView>? requests,
    int? sentCount,
    int? seenCount,
    int? acceptedCount,
    int? declinedCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FunnelUpdateView',
      'batch': batch.toJson(),
      'requests': requests.toJson(valueToJson: (v) => v.toJson()),
      'sentCount': sentCount,
      'seenCount': seenCount,
      'acceptedCount': acceptedCount,
      'declinedCount': declinedCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FunnelUpdateView',
      'batch': batch.toJsonForProtocol(),
      'requests': requests.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'sentCount': sentCount,
      'seenCount': seenCount,
      'acceptedCount': acceptedCount,
      'declinedCount': declinedCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _FunnelUpdateViewImpl extends FunnelUpdateView {
  _FunnelUpdateViewImpl({
    required _iy99tdek.RideRequestBatch batch,
    required List<_it25r4le.FunnelRequestItemView> requests,
    required int sentCount,
    required int seenCount,
    required int acceptedCount,
    required int declinedCount,
  }) : super._(
         batch: batch,
         requests: requests,
         sentCount: sentCount,
         seenCount: seenCount,
         acceptedCount: acceptedCount,
         declinedCount: declinedCount,
       );

  /// Returns a shallow copy of this [FunnelUpdateView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FunnelUpdateView copyWith({
    _iy99tdek.RideRequestBatch? batch,
    List<_it25r4le.FunnelRequestItemView>? requests,
    int? sentCount,
    int? seenCount,
    int? acceptedCount,
    int? declinedCount,
  }) {
    return FunnelUpdateView(
      batch: batch ?? this.batch.copyWith(),
      requests: requests ?? this.requests.map((e0) => e0.copyWith()).toList(),
      sentCount: sentCount ?? this.sentCount,
      seenCount: seenCount ?? this.seenCount,
      acceptedCount: acceptedCount ?? this.acceptedCount,
      declinedCount: declinedCount ?? this.declinedCount,
    );
  }
}
