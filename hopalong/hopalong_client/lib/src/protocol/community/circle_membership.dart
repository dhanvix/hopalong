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

/// Links an AppUser to a verified CommunityCircle with a unique referral code.
abstract class CircleMembership
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CircleMembership._({
    this.id,
    required this.circleId,
    required this.userId,
    String? roleLabel,
    required this.referralCode,
    DateTime? createdAt,
  }) : roleLabel = roleLabel ?? 'member',
       createdAt = createdAt ?? DateTime.now();

  factory CircleMembership({
    int? id,
    required int circleId,
    required int userId,
    String? roleLabel,
    required String referralCode,
    DateTime? createdAt,
  }) = _CircleMembershipImpl;

  factory CircleMembership.fromJson(Map<String, dynamic> jsonSerialization) {
    return CircleMembership(
      id: jsonSerialization['id'] as int?,
      circleId: jsonSerialization['circleId'] as int,
      userId: jsonSerialization['userId'] as int,
      roleLabel: jsonSerialization['roleLabel'] as String?,
      referralCode: jsonSerialization['referralCode'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked CommunityCircle id.
  int circleId;

  /// Linked AppUser id.
  int userId;

  /// Role label: 'member' or 'ambassador'.
  String roleLabel;

  /// Unique referral code for inviting peers.
  String referralCode;

  /// Created timestamp.
  DateTime createdAt;

  /// Returns a shallow copy of this [CircleMembership]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CircleMembership copyWith({
    int? id,
    int? circleId,
    int? userId,
    String? roleLabel,
    String? referralCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CircleMembership',
      if (id != null) 'id': id,
      'circleId': circleId,
      'userId': userId,
      'roleLabel': roleLabel,
      'referralCode': referralCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CircleMembership',
      if (id != null) 'id': id,
      'circleId': circleId,
      'userId': userId,
      'roleLabel': roleLabel,
      'referralCode': referralCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CircleMembershipImpl extends CircleMembership {
  _CircleMembershipImpl({
    int? id,
    required int circleId,
    required int userId,
    String? roleLabel,
    required String referralCode,
    DateTime? createdAt,
  }) : super._(
         id: id,
         circleId: circleId,
         userId: userId,
         roleLabel: roleLabel,
         referralCode: referralCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CircleMembership]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CircleMembership copyWith({
    Object? id = _Undefined,
    int? circleId,
    int? userId,
    String? roleLabel,
    String? referralCode,
    DateTime? createdAt,
  }) {
    return CircleMembership(
      id: id is int? ? id : this.id,
      circleId: circleId ?? this.circleId,
      userId: userId ?? this.userId,
      roleLabel: roleLabel ?? this.roleLabel,
      referralCode: referralCode ?? this.referralCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
