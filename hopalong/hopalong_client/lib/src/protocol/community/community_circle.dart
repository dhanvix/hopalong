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

/// Verified campus or office community circle.
abstract class CommunityCircle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CommunityCircle._({
    this.id,
    required this.name,
    required this.domainSuffix,
    required this.circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) : totalRides = totalRides ?? 0,
       estimatedCo2SavedKg = estimatedCo2SavedKg ?? 0.0,
       verifiedMemberCount = verifiedMemberCount ?? 0,
       createdAt = createdAt ?? DateTime.now();

  factory CommunityCircle({
    int? id,
    required String name,
    required String domainSuffix,
    required String circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) = _CommunityCircleImpl;

  factory CommunityCircle.fromJson(Map<String, dynamic> jsonSerialization) {
    return CommunityCircle(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      domainSuffix: jsonSerialization['domainSuffix'] as String,
      circleType: jsonSerialization['circleType'] as String,
      totalRides: jsonSerialization['totalRides'] as int?,
      estimatedCo2SavedKg: (jsonSerialization['estimatedCo2SavedKg'] as num?)
          ?.toDouble(),
      verifiedMemberCount: jsonSerialization['verifiedMemberCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Display name (e.g. MRCET Campus).
  String name;

  /// Verified domain suffix (e.g. @mrcet.ac.in).
  String domainSuffix;

  /// Circle type: 'campus' or 'office'.
  String circleType;

  /// Total completed shared rides inside the circle.
  int totalRides;

  /// Approximate total CO2 saved in kg (~0.12 kg/km per solo seat replaced).
  double estimatedCo2SavedKg;

  /// Verified member count.
  int verifiedMemberCount;

  /// Created timestamp.
  DateTime createdAt;

  /// Returns a shallow copy of this [CommunityCircle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CommunityCircle copyWith({
    int? id,
    String? name,
    String? domainSuffix,
    String? circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CommunityCircle',
      if (id != null) 'id': id,
      'name': name,
      'domainSuffix': domainSuffix,
      'circleType': circleType,
      'totalRides': totalRides,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'verifiedMemberCount': verifiedMemberCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CommunityCircle',
      if (id != null) 'id': id,
      'name': name,
      'domainSuffix': domainSuffix,
      'circleType': circleType,
      'totalRides': totalRides,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'verifiedMemberCount': verifiedMemberCount,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommunityCircleImpl extends CommunityCircle {
  _CommunityCircleImpl({
    int? id,
    required String name,
    required String domainSuffix,
    required String circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) : super._(
         id: id,
         name: name,
         domainSuffix: domainSuffix,
         circleType: circleType,
         totalRides: totalRides,
         estimatedCo2SavedKg: estimatedCo2SavedKg,
         verifiedMemberCount: verifiedMemberCount,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CommunityCircle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CommunityCircle copyWith({
    Object? id = _Undefined,
    String? name,
    String? domainSuffix,
    String? circleType,
    int? totalRides,
    double? estimatedCo2SavedKg,
    int? verifiedMemberCount,
    DateTime? createdAt,
  }) {
    return CommunityCircle(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      domainSuffix: domainSuffix ?? this.domainSuffix,
      circleType: circleType ?? this.circleType,
      totalRides: totalRides ?? this.totalRides,
      estimatedCo2SavedKg: estimatedCo2SavedKg ?? this.estimatedCo2SavedKg,
      verifiedMemberCount: verifiedMemberCount ?? this.verifiedMemberCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
