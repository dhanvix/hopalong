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
import '../trips/trip_chat_message.dart' as _ikr7gsay;

/// Wrapper pushed by watchTripChat stream updates.
abstract class TripChatSnapshot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TripChatSnapshot._({
    required this.tripId,
    required this.chatActive,
    required this.messages,
  });

  factory TripChatSnapshot({
    required int tripId,
    required bool chatActive,
    required List<_ikr7gsay.TripChatMessage> messages,
  }) = _TripChatSnapshotImpl;

  factory TripChatSnapshot.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripChatSnapshot(
      tripId: jsonSerialization['tripId'] as int,
      chatActive: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['chatActive'],
      ),
      messages: _i2mgi976.Protocol()
          .deserialize<List<_ikr7gsay.TripChatMessage>>(
            jsonSerialization['messages'],
          ),
    );
  }

  /// TripSession id.
  int tripId;

  /// True when messaging is open.
  bool chatActive;

  /// Ordered messages (cleared to empty once trip completes).
  List<_ikr7gsay.TripChatMessage> messages;

  /// Returns a shallow copy of this [TripChatSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TripChatSnapshot copyWith({
    int? tripId,
    bool? chatActive,
    List<_ikr7gsay.TripChatMessage>? messages,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripChatSnapshot',
      'tripId': tripId,
      'chatActive': chatActive,
      'messages': messages.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripChatSnapshot',
      'tripId': tripId,
      'chatActive': chatActive,
      'messages': messages.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TripChatSnapshotImpl extends TripChatSnapshot {
  _TripChatSnapshotImpl({
    required int tripId,
    required bool chatActive,
    required List<_ikr7gsay.TripChatMessage> messages,
  }) : super._(
         tripId: tripId,
         chatActive: chatActive,
         messages: messages,
       );

  /// Returns a shallow copy of this [TripChatSnapshot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TripChatSnapshot copyWith({
    int? tripId,
    bool? chatActive,
    List<_ikr7gsay.TripChatMessage>? messages,
  }) {
    return TripChatSnapshot(
      tripId: tripId ?? this.tripId,
      chatActive: chatActive ?? this.chatActive,
      messages: messages ?? this.messages.map((e0) => e0.copyWith()).toList(),
    );
  }
}
