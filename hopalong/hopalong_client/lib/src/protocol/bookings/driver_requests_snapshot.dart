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
import '../bookings/driver_incoming_request_view.dart' as _ix1pyg1c;

/// Wrapper returned by watchDriverRequests stream updates.
abstract class DriverRequestsSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DriverRequestsSnapshot._({
    required this.driverUserId,
    required this.requests,
  });

  factory DriverRequestsSnapshot({
    required int driverUserId,
    required List<_ix1pyg1c.DriverIncomingRequestView> requests,
  }) = _DriverRequestsSnapshotImpl;

  factory DriverRequestsSnapshot.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return DriverRequestsSnapshot(
      driverUserId: jsonSerialization['driverUserId'] as int,
      requests: _i2mgi976.Protocol()
          .deserialize<List<_ix1pyg1c.DriverIncomingRequestView>>(
            jsonSerialization['requests'],
          ),
    );
  }

  /// Driver user id.
  int driverUserId;

  /// Current incoming requests ordered newest first.
  List<_ix1pyg1c.DriverIncomingRequestView> requests;

  /// Returns a shallow copy of this [DriverRequestsSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DriverRequestsSnapshot copyWith({
    int? driverUserId,
    List<_ix1pyg1c.DriverIncomingRequestView>? requests,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DriverRequestsSnapshot',
      'driverUserId': driverUserId,
      'requests': requests.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DriverRequestsSnapshot',
      'driverUserId': driverUserId,
      'requests': requests.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DriverRequestsSnapshotImpl extends DriverRequestsSnapshot {
  _DriverRequestsSnapshotImpl({
    required int driverUserId,
    required List<_ix1pyg1c.DriverIncomingRequestView> requests,
  }) : super._(
         driverUserId: driverUserId,
         requests: requests,
       );

  /// Returns a shallow copy of this [DriverRequestsSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DriverRequestsSnapshot copyWith({
    int? driverUserId,
    List<_ix1pyg1c.DriverIncomingRequestView>? requests,
  }) {
    return DriverRequestsSnapshot(
      driverUserId: driverUserId ?? this.driverUserId,
      requests: requests ?? this.requests.map((e0) => e0.copyWith()).toList(),
    );
  }
}
