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

/// Two-way verification statuses and masked document references for an AppUser.
/// Never stores raw Aadhaar numbers or raw ID image bytes.
abstract class VerificationRecord
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VerificationRecord._({
    this.id,
    required this.userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    this.maskedAadhaarLast4,
    String? dlStatus,
    this.dlNumberMasked,
    String? rcStatus,
    this.rcNumberMasked,
    this.orgDomain,
    DateTime? updatedAt,
  }) : verificationMethod = verificationMethod ?? 'none',
       phoneVerified = phoneVerified ?? false,
       emailVerified = emailVerified ?? false,
       selfieVerified = selfieVerified ?? false,
       aadhaarStatus = aadhaarStatus ?? 'none',
       dlStatus = dlStatus ?? 'none',
       rcStatus = rcStatus ?? 'none',
       updatedAt = updatedAt ?? DateTime.now();

  factory VerificationRecord({
    int? id,
    required int userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    String? maskedAadhaarLast4,
    String? dlStatus,
    String? dlNumberMasked,
    String? rcStatus,
    String? rcNumberMasked,
    String? orgDomain,
    DateTime? updatedAt,
  }) = _VerificationRecordImpl;

  factory VerificationRecord.fromJson(Map<String, dynamic> jsonSerialization) {
    return VerificationRecord(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      verificationMethod: jsonSerialization['verificationMethod'] as String?,
      phoneVerified: jsonSerialization['phoneVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['phoneVerified']),
      emailVerified: jsonSerialization['emailVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['emailVerified']),
      selfieVerified: jsonSerialization['selfieVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['selfieVerified'],
            ),
      aadhaarStatus: jsonSerialization['aadhaarStatus'] as String?,
      maskedAadhaarLast4: jsonSerialization['maskedAadhaarLast4'] as String?,
      dlStatus: jsonSerialization['dlStatus'] as String?,
      dlNumberMasked: jsonSerialization['dlNumberMasked'] as String?,
      rcStatus: jsonSerialization['rcStatus'] as String?,
      rcNumberMasked: jsonSerialization['rcNumberMasked'] as String?,
      orgDomain: jsonSerialization['orgDomain'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked user id.
  int userId;

  /// Primary method used ('none', 'digilocker_demo', 'manual').
  String verificationMethod;

  /// Whether the phone number was verified via OTP.
  bool phoneVerified;

  /// Whether the email address was verified via OTP.
  bool emailVerified;

  /// Whether the live selfie check was completed.
  bool selfieVerified;

  /// Aadhaar status ('none', 'verified_digilocker', 'verified_offline_ekyc', 'pending_manual').
  String aadhaarStatus;

  /// Strictly the last 4 digits of Aadhaar (masked reference only).
  String? maskedAadhaarLast4;

  /// Driving license status ('none', 'verified_digilocker', 'pending_review').
  String dlStatus;

  /// Masked driving license reference.
  String? dlNumberMasked;

  /// Vehicle RC status ('none', 'verified_digilocker', 'pending_review').
  String rcStatus;

  /// Masked vehicle registration reference.
  String? rcNumberMasked;

  /// Extracted email organization domain (e.g. mrcet.ac.in).
  String? orgDomain;

  /// Last update timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [VerificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VerificationRecord copyWith({
    int? id,
    int? userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    String? maskedAadhaarLast4,
    String? dlStatus,
    String? dlNumberMasked,
    String? rcStatus,
    String? rcNumberMasked,
    String? orgDomain,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VerificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'verificationMethod': verificationMethod,
      'phoneVerified': phoneVerified,
      'emailVerified': emailVerified,
      'selfieVerified': selfieVerified,
      'aadhaarStatus': aadhaarStatus,
      if (maskedAadhaarLast4 != null) 'maskedAadhaarLast4': maskedAadhaarLast4,
      'dlStatus': dlStatus,
      if (dlNumberMasked != null) 'dlNumberMasked': dlNumberMasked,
      'rcStatus': rcStatus,
      if (rcNumberMasked != null) 'rcNumberMasked': rcNumberMasked,
      if (orgDomain != null) 'orgDomain': orgDomain,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VerificationRecord',
      if (id != null) 'id': id,
      'userId': userId,
      'verificationMethod': verificationMethod,
      'phoneVerified': phoneVerified,
      'emailVerified': emailVerified,
      'selfieVerified': selfieVerified,
      'aadhaarStatus': aadhaarStatus,
      if (maskedAadhaarLast4 != null) 'maskedAadhaarLast4': maskedAadhaarLast4,
      'dlStatus': dlStatus,
      if (dlNumberMasked != null) 'dlNumberMasked': dlNumberMasked,
      'rcStatus': rcStatus,
      if (rcNumberMasked != null) 'rcNumberMasked': rcNumberMasked,
      if (orgDomain != null) 'orgDomain': orgDomain,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VerificationRecordImpl extends VerificationRecord {
  _VerificationRecordImpl({
    int? id,
    required int userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    String? maskedAadhaarLast4,
    String? dlStatus,
    String? dlNumberMasked,
    String? rcStatus,
    String? rcNumberMasked,
    String? orgDomain,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         verificationMethod: verificationMethod,
         phoneVerified: phoneVerified,
         emailVerified: emailVerified,
         selfieVerified: selfieVerified,
         aadhaarStatus: aadhaarStatus,
         maskedAadhaarLast4: maskedAadhaarLast4,
         dlStatus: dlStatus,
         dlNumberMasked: dlNumberMasked,
         rcStatus: rcStatus,
         rcNumberMasked: rcNumberMasked,
         orgDomain: orgDomain,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VerificationRecord]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VerificationRecord copyWith({
    Object? id = _Undefined,
    int? userId,
    String? verificationMethod,
    bool? phoneVerified,
    bool? emailVerified,
    bool? selfieVerified,
    String? aadhaarStatus,
    Object? maskedAadhaarLast4 = _Undefined,
    String? dlStatus,
    Object? dlNumberMasked = _Undefined,
    String? rcStatus,
    Object? rcNumberMasked = _Undefined,
    Object? orgDomain = _Undefined,
    DateTime? updatedAt,
  }) {
    return VerificationRecord(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      verificationMethod: verificationMethod ?? this.verificationMethod,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      emailVerified: emailVerified ?? this.emailVerified,
      selfieVerified: selfieVerified ?? this.selfieVerified,
      aadhaarStatus: aadhaarStatus ?? this.aadhaarStatus,
      maskedAadhaarLast4: maskedAadhaarLast4 is String?
          ? maskedAadhaarLast4
          : this.maskedAadhaarLast4,
      dlStatus: dlStatus ?? this.dlStatus,
      dlNumberMasked: dlNumberMasked is String?
          ? dlNumberMasked
          : this.dlNumberMasked,
      rcStatus: rcStatus ?? this.rcStatus,
      rcNumberMasked: rcNumberMasked is String?
          ? rcNumberMasked
          : this.rcNumberMasked,
      orgDomain: orgDomain is String? ? orgDomain : this.orgDomain,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
