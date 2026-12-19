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

/// Tracks redeemed referral codes so bonus points are awarded once per user.
abstract class ReferralRedemption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReferralRedemption._({
    this.id,
    required this.referrerUserId,
    required this.referredUserId,
    required this.circleId,
    required this.codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) : bonusPoints = bonusPoints ?? 50,
       createdAt = createdAt ?? DateTime.now();

  factory ReferralRedemption({
    int? id,
    required int referrerUserId,
    required int referredUserId,
    required int circleId,
    required String codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) = _ReferralRedemptionImpl;

  factory ReferralRedemption.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReferralRedemption(
      id: jsonSerialization['id'] as int?,
      referrerUserId: jsonSerialization['referrerUserId'] as int,
      referredUserId: jsonSerialization['referredUserId'] as int,
      circleId: jsonSerialization['circleId'] as int,
      codeUsed: jsonSerialization['codeUsed'] as String,
      bonusPoints: jsonSerialization['bonusPoints'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// User who owns the referral code.
  int referrerUserId;

  /// User who redeemed the code.
  int referredUserId;

  /// Linked circle id.
  int circleId;

  /// Code redeemed.
  String codeUsed;

  /// Points awarded to each user.
  int bonusPoints;

  /// Created timestamp.
  DateTime createdAt;

  /// Returns a shallow copy of this [ReferralRedemption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReferralRedemption copyWith({
    int? id,
    int? referrerUserId,
    int? referredUserId,
    int? circleId,
    String? codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReferralRedemption',
      if (id != null) 'id': id,
      'referrerUserId': referrerUserId,
      'referredUserId': referredUserId,
      'circleId': circleId,
      'codeUsed': codeUsed,
      'bonusPoints': bonusPoints,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReferralRedemption',
      if (id != null) 'id': id,
      'referrerUserId': referrerUserId,
      'referredUserId': referredUserId,
      'circleId': circleId,
      'codeUsed': codeUsed,
      'bonusPoints': bonusPoints,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReferralRedemptionImpl extends ReferralRedemption {
  _ReferralRedemptionImpl({
    int? id,
    required int referrerUserId,
    required int referredUserId,
    required int circleId,
    required String codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) : super._(
         id: id,
         referrerUserId: referrerUserId,
         referredUserId: referredUserId,
         circleId: circleId,
         codeUsed: codeUsed,
         bonusPoints: bonusPoints,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ReferralRedemption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReferralRedemption copyWith({
    Object? id = _Undefined,
    int? referrerUserId,
    int? referredUserId,
    int? circleId,
    String? codeUsed,
    int? bonusPoints,
    DateTime? createdAt,
  }) {
    return ReferralRedemption(
      id: id is int? ? id : this.id,
      referrerUserId: referrerUserId ?? this.referrerUserId,
      referredUserId: referredUserId ?? this.referredUserId,
      circleId: circleId ?? this.circleId,
      codeUsed: codeUsed ?? this.codeUsed,
      bonusPoints: bonusPoints ?? this.bonusPoints,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
