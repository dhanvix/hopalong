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

/// Privacy-safe leaderboard row (ZERO emails or phone numbers).
abstract class LeaderboardRow
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LeaderboardRow._({
    required this.rank,
    required this.userId,
    required this.name,
    required this.initials,
    required this.orgName,
    required this.sharedRides,
    required this.estimatedCo2SavedKg,
    required this.streakDays,
    required this.isCurrentUser,
  });

  factory LeaderboardRow({
    required int rank,
    required int userId,
    required String name,
    required String initials,
    required String orgName,
    required int sharedRides,
    required double estimatedCo2SavedKg,
    required int streakDays,
    required bool isCurrentUser,
  }) = _LeaderboardRowImpl;

  factory LeaderboardRow.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardRow(
      rank: jsonSerialization['rank'] as int,
      userId: jsonSerialization['userId'] as int,
      name: jsonSerialization['name'] as String,
      initials: jsonSerialization['initials'] as String,
      orgName: jsonSerialization['orgName'] as String,
      sharedRides: jsonSerialization['sharedRides'] as int,
      estimatedCo2SavedKg: (jsonSerialization['estimatedCo2SavedKg'] as num)
          .toDouble(),
      streakDays: jsonSerialization['streakDays'] as int,
      isCurrentUser: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCurrentUser'],
      ),
    );
  }

  /// Rank starting at 1.
  int rank;

  /// User id.
  int userId;

  /// Display name.
  String name;

  /// Avatar initials.
  String initials;

  /// Organization / circle label.
  String orgName;

  /// Completed shared rides.
  int sharedRides;

  /// Approximate CO2 saved in kg.
  double estimatedCo2SavedKg;

  /// Active weekday streak count.
  int streakDays;

  /// True when this row belongs to the requesting user.
  bool isCurrentUser;

  /// Returns a shallow copy of this [LeaderboardRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LeaderboardRow copyWith({
    int? rank,
    int? userId,
    String? name,
    String? initials,
    String? orgName,
    int? sharedRides,
    double? estimatedCo2SavedKg,
    int? streakDays,
    bool? isCurrentUser,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardRow',
      'rank': rank,
      'userId': userId,
      'name': name,
      'initials': initials,
      'orgName': orgName,
      'sharedRides': sharedRides,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'streakDays': streakDays,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardRow',
      'rank': rank,
      'userId': userId,
      'name': name,
      'initials': initials,
      'orgName': orgName,
      'sharedRides': sharedRides,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'streakDays': streakDays,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LeaderboardRowImpl extends LeaderboardRow {
  _LeaderboardRowImpl({
    required int rank,
    required int userId,
    required String name,
    required String initials,
    required String orgName,
    required int sharedRides,
    required double estimatedCo2SavedKg,
    required int streakDays,
    required bool isCurrentUser,
  }) : super._(
         rank: rank,
         userId: userId,
         name: name,
         initials: initials,
         orgName: orgName,
         sharedRides: sharedRides,
         estimatedCo2SavedKg: estimatedCo2SavedKg,
         streakDays: streakDays,
         isCurrentUser: isCurrentUser,
       );

  /// Returns a shallow copy of this [LeaderboardRow]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LeaderboardRow copyWith({
    int? rank,
    int? userId,
    String? name,
    String? initials,
    String? orgName,
    int? sharedRides,
    double? estimatedCo2SavedKg,
    int? streakDays,
    bool? isCurrentUser,
  }) {
    return LeaderboardRow(
      rank: rank ?? this.rank,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      initials: initials ?? this.initials,
      orgName: orgName ?? this.orgName,
      sharedRides: sharedRides ?? this.sharedRides,
      estimatedCo2SavedKg: estimatedCo2SavedKg ?? this.estimatedCo2SavedKg,
      streakDays: streakDays ?? this.streakDays,
      isCurrentUser: isCurrentUser ?? this.isCurrentUser,
    );
  }
}
