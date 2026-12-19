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

/// A Milkar user profile stored in the database.
abstract class AppUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AppUser._({
    this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.orgName,
    required this.rolePreference,
    required this.avatarInitials,
    int? genuinityScore,
    int? reliabilityScore,
    bool? womenOnlyPreference,
    int? streakCount,
    int? points,
    required this.referralCode,
    required this.emergencyContactName,
    required this.emergencyContactPhone,
  }) : genuinityScore = genuinityScore ?? 15,
       reliabilityScore = reliabilityScore ?? 100,
       womenOnlyPreference = womenOnlyPreference ?? false,
       streakCount = streakCount ?? 0,
       points = points ?? 0;

  factory AppUser({
    int? id,
    required String name,
    required String phone,
    required String email,
    required String orgName,
    required String rolePreference,
    required String avatarInitials,
    int? genuinityScore,
    int? reliabilityScore,
    bool? womenOnlyPreference,
    int? streakCount,
    int? points,
    required String referralCode,
    required String emergencyContactName,
    required String emergencyContactPhone,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String,
      orgName: jsonSerialization['orgName'] as String,
      rolePreference: jsonSerialization['rolePreference'] as String,
      avatarInitials: jsonSerialization['avatarInitials'] as String,
      genuinityScore: jsonSerialization['genuinityScore'] as int?,
      reliabilityScore: jsonSerialization['reliabilityScore'] as int?,
      womenOnlyPreference: jsonSerialization['womenOnlyPreference'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['womenOnlyPreference'],
            ),
      streakCount: jsonSerialization['streakCount'] as int?,
      points: jsonSerialization['points'] as int?,
      referralCode: jsonSerialization['referralCode'] as String,
      emergencyContactName: jsonSerialization['emergencyContactName'] as String,
      emergencyContactPhone:
          jsonSerialization['emergencyContactPhone'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Full display name.
  String name;

  /// Mobile phone number.
  String phone;

  /// Unique email address.
  String email;

  /// Campus or organization name (e.g. MRCET).
  String orgName;

  /// Preferred commute role (rider, driver_car, driver_bike).
  String rolePreference;

  /// Short initials shown in the user avatar.
  String avatarInitials;

  /// Verification trust score out of 100.
  int genuinityScore;

  /// Trip reliability score out of 100.
  int reliabilityScore;

  /// Whether the user prefers women-only rides.
  bool womenOnlyPreference;

  /// Current consecutive commute streak count.
  int streakCount;

  /// Accumulated reward points.
  int points;

  /// Unique code for inviting peers.
  String referralCode;

  /// Name of emergency contact.
  String emergencyContactName;

  /// Phone number of emergency contact.
  String emergencyContactPhone;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AppUser copyWith({
    int? id,
    String? name,
    String? phone,
    String? email,
    String? orgName,
    String? rolePreference,
    String? avatarInitials,
    int? genuinityScore,
    int? reliabilityScore,
    bool? womenOnlyPreference,
    int? streakCount,
    int? points,
    String? referralCode,
    String? emergencyContactName,
    String? emergencyContactPhone,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'orgName': orgName,
      'rolePreference': rolePreference,
      'avatarInitials': avatarInitials,
      'genuinityScore': genuinityScore,
      'reliabilityScore': reliabilityScore,
      'womenOnlyPreference': womenOnlyPreference,
      'streakCount': streakCount,
      'points': points,
      'referralCode': referralCode,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'orgName': orgName,
      'rolePreference': rolePreference,
      'avatarInitials': avatarInitials,
      'genuinityScore': genuinityScore,
      'reliabilityScore': reliabilityScore,
      'womenOnlyPreference': womenOnlyPreference,
      'streakCount': streakCount,
      'points': points,
      'referralCode': referralCode,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    int? id,
    required String name,
    required String phone,
    required String email,
    required String orgName,
    required String rolePreference,
    required String avatarInitials,
    int? genuinityScore,
    int? reliabilityScore,
    bool? womenOnlyPreference,
    int? streakCount,
    int? points,
    required String referralCode,
    required String emergencyContactName,
    required String emergencyContactPhone,
  }) : super._(
         id: id,
         name: name,
         phone: phone,
         email: email,
         orgName: orgName,
         rolePreference: rolePreference,
         avatarInitials: avatarInitials,
         genuinityScore: genuinityScore,
         reliabilityScore: reliabilityScore,
         womenOnlyPreference: womenOnlyPreference,
         streakCount: streakCount,
         points: points,
         referralCode: referralCode,
         emergencyContactName: emergencyContactName,
         emergencyContactPhone: emergencyContactPhone,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AppUser copyWith({
    Object? id = _Undefined,
    String? name,
    String? phone,
    String? email,
    String? orgName,
    String? rolePreference,
    String? avatarInitials,
    int? genuinityScore,
    int? reliabilityScore,
    bool? womenOnlyPreference,
    int? streakCount,
    int? points,
    String? referralCode,
    String? emergencyContactName,
    String? emergencyContactPhone,
  }) {
    return AppUser(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      orgName: orgName ?? this.orgName,
      rolePreference: rolePreference ?? this.rolePreference,
      avatarInitials: avatarInitials ?? this.avatarInitials,
      genuinityScore: genuinityScore ?? this.genuinityScore,
      reliabilityScore: reliabilityScore ?? this.reliabilityScore,
      womenOnlyPreference: womenOnlyPreference ?? this.womenOnlyPreference,
      streakCount: streakCount ?? this.streakCount,
      points: points ?? this.points,
      referralCode: referralCode ?? this.referralCode,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone:
          emergencyContactPhone ?? this.emergencyContactPhone,
    );
  }
}
