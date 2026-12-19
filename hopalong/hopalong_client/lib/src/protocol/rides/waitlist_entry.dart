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

/// Corridor waitlist entry for Tier 3 rare-route demand pooling.
abstract class WaitlistEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WaitlistEntry._({
    this.id,
    required this.userId,
    required this.fromStop,
    required this.toStop,
    required this.corridorTag,
    required this.preferredMinutes,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory WaitlistEntry({
    int? id,
    required int userId,
    required String fromStop,
    required String toStop,
    required String corridorTag,
    required int preferredMinutes,
    DateTime? createdAt,
  }) = _WaitlistEntryImpl;

  factory WaitlistEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return WaitlistEntry(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      corridorTag: jsonSerialization['corridorTag'] as String,
      preferredMinutes: jsonSerialization['preferredMinutes'] as int,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Waiting user id.
  int userId;

  /// Requested origin stop name.
  String fromStop;

  /// Requested destination stop name.
  String toStop;

  /// Normalized corridor key (e.g. 'Sainikpuri -> Financial District').
  String corridorTag;

  /// Preferred departure time in minutes from midnight.
  int preferredMinutes;

  /// Timestamp when the user joined.
  DateTime createdAt;

  /// Returns a shallow copy of this [WaitlistEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WaitlistEntry copyWith({
    int? id,
    int? userId,
    String? fromStop,
    String? toStop,
    String? corridorTag,
    int? preferredMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WaitlistEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'fromStop': fromStop,
      'toStop': toStop,
      'corridorTag': corridorTag,
      'preferredMinutes': preferredMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WaitlistEntry',
      if (id != null) 'id': id,
      'userId': userId,
      'fromStop': fromStop,
      'toStop': toStop,
      'corridorTag': corridorTag,
      'preferredMinutes': preferredMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WaitlistEntryImpl extends WaitlistEntry {
  _WaitlistEntryImpl({
    int? id,
    required int userId,
    required String fromStop,
    required String toStop,
    required String corridorTag,
    required int preferredMinutes,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         fromStop: fromStop,
         toStop: toStop,
         corridorTag: corridorTag,
         preferredMinutes: preferredMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [WaitlistEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WaitlistEntry copyWith({
    Object? id = _Undefined,
    int? userId,
    String? fromStop,
    String? toStop,
    String? corridorTag,
    int? preferredMinutes,
    DateTime? createdAt,
  }) {
    return WaitlistEntry(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      corridorTag: corridorTag ?? this.corridorTag,
      preferredMinutes: preferredMinutes ?? this.preferredMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
