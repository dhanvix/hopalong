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

/// Temporary in-trip chat message cleared permanently upon drop-off.
abstract class TripChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TripChatMessage._({
    this.id,
    required this.tripId,
    required this.senderUserId,
    required this.senderRole,
    required this.body,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory TripChatMessage({
    int? id,
    required int tripId,
    required int senderUserId,
    required String senderRole,
    required String body,
    DateTime? createdAt,
  }) = _TripChatMessageImpl;

  factory TripChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return TripChatMessage(
      id: jsonSerialization['id'] as int?,
      tripId: jsonSerialization['tripId'] as int,
      senderUserId: jsonSerialization['senderUserId'] as int,
      senderRole: jsonSerialization['senderRole'] as String,
      body: jsonSerialization['body'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked TripSession id.
  int tripId;

  /// Sender user id.
  int senderUserId;

  /// Sender role: 'rider' or 'driver'.
  String senderRole;

  /// Short message text (max 400 chars).
  String body;

  /// Sent timestamp.
  DateTime createdAt;

  /// Returns a shallow copy of this [TripChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TripChatMessage copyWith({
    int? id,
    int? tripId,
    int? senderUserId,
    String? senderRole,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TripChatMessage',
      if (id != null) 'id': id,
      'tripId': tripId,
      'senderUserId': senderUserId,
      'senderRole': senderRole,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TripChatMessage',
      if (id != null) 'id': id,
      'tripId': tripId,
      'senderUserId': senderUserId,
      'senderRole': senderRole,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TripChatMessageImpl extends TripChatMessage {
  _TripChatMessageImpl({
    int? id,
    required int tripId,
    required int senderUserId,
    required String senderRole,
    required String body,
    DateTime? createdAt,
  }) : super._(
         id: id,
         tripId: tripId,
         senderUserId: senderUserId,
         senderRole: senderRole,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TripChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TripChatMessage copyWith({
    Object? id = _Undefined,
    int? tripId,
    int? senderUserId,
    String? senderRole,
    String? body,
    DateTime? createdAt,
  }) {
    return TripChatMessage(
      id: id is int? ? id : this.id,
      tripId: tripId ?? this.tripId,
      senderUserId: senderUserId ?? this.senderUserId,
      senderRole: senderRole ?? this.senderRole,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
