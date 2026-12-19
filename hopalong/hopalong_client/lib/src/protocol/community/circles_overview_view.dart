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
import '../community/community_circle.dart' as _i8fiycq2;
import '../community/leaderboard_row.dart' as _iyqkvmx3;
import '../community/user_habit_profile.dart' as _ijwr7dvm;

/// Overview payload powering the upgraded Circles tab.
abstract class CirclesOverviewView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CirclesOverviewView._({
    required this.activeCircle,
    required this.allCircles,
    required this.habitProfile,
    required this.badges,
    required this.referralCode,
    required this.referralCount,
    required this.hasRedeemedReferral,
    required this.leaderboard,
  });

  factory CirclesOverviewView({
    required _i8fiycq2.CommunityCircle activeCircle,
    required List<_i8fiycq2.CommunityCircle> allCircles,
    required _ijwr7dvm.UserHabitProfile habitProfile,
    required List<String> badges,
    required String referralCode,
    required int referralCount,
    required bool hasRedeemedReferral,
    required List<_iyqkvmx3.LeaderboardRow> leaderboard,
  }) = _CirclesOverviewViewImpl;

  factory CirclesOverviewView.fromJson(Map<String, dynamic> jsonSerialization) {
    return CirclesOverviewView(
      activeCircle: _i2mgi976.Protocol().deserialize<_i8fiycq2.CommunityCircle>(
        jsonSerialization['activeCircle'],
      ),
      allCircles: _i2mgi976.Protocol()
          .deserialize<List<_i8fiycq2.CommunityCircle>>(
            jsonSerialization['allCircles'],
          ),
      habitProfile: _i2mgi976.Protocol()
          .deserialize<_ijwr7dvm.UserHabitProfile>(
            jsonSerialization['habitProfile'],
          ),
      badges: _i2mgi976.Protocol().deserialize<List<String>>(
        jsonSerialization['badges'],
      ),
      referralCode: jsonSerialization['referralCode'] as String,
      referralCount: jsonSerialization['referralCount'] as int,
      hasRedeemedReferral: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hasRedeemedReferral'],
      ),
      leaderboard: _i2mgi976.Protocol()
          .deserialize<List<_iyqkvmx3.LeaderboardRow>>(
            jsonSerialization['leaderboard'],
          ),
    );
  }

  /// User's active CommunityCircle.
  _i8fiycq2.CommunityCircle activeCircle;

  /// All available verified circles preview.
  List<_i8fiycq2.CommunityCircle> allCircles;

  /// User's habit, streak, points, and CO2 profile.
  _ijwr7dvm.UserHabitProfile habitProfile;

  /// Parsed badge labels from habitProfile.badgesCsv.
  List<String> badges;

  /// User's unique referral code.
  String referralCode;

  /// Number of referrals redeemed using this user's code.
  int referralCount;

  /// True if the user already redeemed a referral code.
  bool hasRedeemedReferral;

  /// Privacy-safe circle leaderboard rows.
  List<_iyqkvmx3.LeaderboardRow> leaderboard;

  /// Returns a shallow copy of this [CirclesOverviewView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CirclesOverviewView copyWith({
    _i8fiycq2.CommunityCircle? activeCircle,
    List<_i8fiycq2.CommunityCircle>? allCircles,
    _ijwr7dvm.UserHabitProfile? habitProfile,
    List<String>? badges,
    String? referralCode,
    int? referralCount,
    bool? hasRedeemedReferral,
    List<_iyqkvmx3.LeaderboardRow>? leaderboard,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CirclesOverviewView',
      'activeCircle': activeCircle.toJson(),
      'allCircles': allCircles.toJson(valueToJson: (v) => v.toJson()),
      'habitProfile': habitProfile.toJson(),
      'badges': badges.toJson(),
      'referralCode': referralCode,
      'referralCount': referralCount,
      'hasRedeemedReferral': hasRedeemedReferral,
      'leaderboard': leaderboard.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CirclesOverviewView',
      'activeCircle': activeCircle.toJsonForProtocol(),
      'allCircles': allCircles.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'habitProfile': habitProfile.toJsonForProtocol(),
      'badges': badges.toJson(),
      'referralCode': referralCode,
      'referralCount': referralCount,
      'hasRedeemedReferral': hasRedeemedReferral,
      'leaderboard': leaderboard.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CirclesOverviewViewImpl extends CirclesOverviewView {
  _CirclesOverviewViewImpl({
    required _i8fiycq2.CommunityCircle activeCircle,
    required List<_i8fiycq2.CommunityCircle> allCircles,
    required _ijwr7dvm.UserHabitProfile habitProfile,
    required List<String> badges,
    required String referralCode,
    required int referralCount,
    required bool hasRedeemedReferral,
    required List<_iyqkvmx3.LeaderboardRow> leaderboard,
  }) : super._(
         activeCircle: activeCircle,
         allCircles: allCircles,
         habitProfile: habitProfile,
         badges: badges,
         referralCode: referralCode,
         referralCount: referralCount,
         hasRedeemedReferral: hasRedeemedReferral,
         leaderboard: leaderboard,
       );

  /// Returns a shallow copy of this [CirclesOverviewView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CirclesOverviewView copyWith({
    _i8fiycq2.CommunityCircle? activeCircle,
    List<_i8fiycq2.CommunityCircle>? allCircles,
    _ijwr7dvm.UserHabitProfile? habitProfile,
    List<String>? badges,
    String? referralCode,
    int? referralCount,
    bool? hasRedeemedReferral,
    List<_iyqkvmx3.LeaderboardRow>? leaderboard,
  }) {
    return CirclesOverviewView(
      activeCircle: activeCircle ?? this.activeCircle.copyWith(),
      allCircles:
          allCircles ?? this.allCircles.map((e0) => e0.copyWith()).toList(),
      habitProfile: habitProfile ?? this.habitProfile.copyWith(),
      badges: badges ?? this.badges.map((e0) => e0).toList(),
      referralCode: referralCode ?? this.referralCode,
      referralCount: referralCount ?? this.referralCount,
      hasRedeemedReferral: hasRedeemedReferral ?? this.hasRedeemedReferral,
      leaderboard:
          leaderboard ?? this.leaderboard.map((e0) => e0.copyWith()).toList(),
    );
  }
}
