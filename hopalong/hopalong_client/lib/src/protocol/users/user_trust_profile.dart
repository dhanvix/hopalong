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
import '../users/app_user.dart' as _ispn7qta;
import '../users/document_badge_item.dart' as _ihxjd2eb;
import '../users/verification_record.dart' as _ijk2ltl6;

/// Combined user profile, verification record, and exact document badge list.
abstract class UserTrustProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserTrustProfile._({
    required this.user,
    required this.verification,
    required this.documents,
  });

  factory UserTrustProfile({
    required _ispn7qta.AppUser user,
    required _ijk2ltl6.VerificationRecord verification,
    required List<_ihxjd2eb.DocumentBadgeItem> documents,
  }) = _UserTrustProfileImpl;

  factory UserTrustProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserTrustProfile(
      user: _i2mgi976.Protocol().deserialize<_ispn7qta.AppUser>(
        jsonSerialization['user'],
      ),
      verification: _i2mgi976.Protocol()
          .deserialize<_ijk2ltl6.VerificationRecord>(
            jsonSerialization['verification'],
          ),
      documents: _i2mgi976.Protocol()
          .deserialize<List<_ihxjd2eb.DocumentBadgeItem>>(
            jsonSerialization['documents'],
          ),
    );
  }

  /// User profile.
  _ispn7qta.AppUser user;

  /// Verification statuses and masked references.
  _ijk2ltl6.VerificationRecord verification;

  /// Ordered list of verified or submitted documents and checks.
  List<_ihxjd2eb.DocumentBadgeItem> documents;

  /// Returns a shallow copy of this [UserTrustProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserTrustProfile copyWith({
    _ispn7qta.AppUser? user,
    _ijk2ltl6.VerificationRecord? verification,
    List<_ihxjd2eb.DocumentBadgeItem>? documents,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserTrustProfile',
      'user': user.toJson(),
      'verification': verification.toJson(),
      'documents': documents.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserTrustProfile',
      'user': user.toJsonForProtocol(),
      'verification': verification.toJsonForProtocol(),
      'documents': documents.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UserTrustProfileImpl extends UserTrustProfile {
  _UserTrustProfileImpl({
    required _ispn7qta.AppUser user,
    required _ijk2ltl6.VerificationRecord verification,
    required List<_ihxjd2eb.DocumentBadgeItem> documents,
  }) : super._(
         user: user,
         verification: verification,
         documents: documents,
       );

  /// Returns a shallow copy of this [UserTrustProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserTrustProfile copyWith({
    _ispn7qta.AppUser? user,
    _ijk2ltl6.VerificationRecord? verification,
    List<_ihxjd2eb.DocumentBadgeItem>? documents,
  }) {
    return UserTrustProfile(
      user: user ?? this.user.copyWith(),
      verification: verification ?? this.verification.copyWith(),
      documents:
          documents ?? this.documents.map((e0) => e0.copyWith()).toList(),
    );
  }
}
