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

/// Rider's recurring Mon-Fri commute schedule for Morning Autopilot.
abstract class RecurringRidePlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecurringRidePlan._({
    this.id,
    required this.riderUserId,
    required this.fromStop,
    required this.toStop,
    required this.preferredMinutes,
    int? flexMinutes,
    required this.repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    this.lastActionDate,
    bool? isActive,
  }) : flexMinutes = flexMinutes ?? 15,
       vehiclePref = vehiclePref ?? 'any',
       womenOnlyOnly = womenOnlyOnly ?? false,
       lastActionStatus = lastActionStatus ?? 'pending',
       isActive = isActive ?? true;

  factory RecurringRidePlan({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    int? flexMinutes,
    required String repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    String? lastActionDate,
    bool? isActive,
  }) = _RecurringRidePlanImpl;

  factory RecurringRidePlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecurringRidePlan(
      id: jsonSerialization['id'] as int?,
      riderUserId: jsonSerialization['riderUserId'] as int,
      fromStop: jsonSerialization['fromStop'] as String,
      toStop: jsonSerialization['toStop'] as String,
      preferredMinutes: jsonSerialization['preferredMinutes'] as int,
      flexMinutes: jsonSerialization['flexMinutes'] as int?,
      repeatDays: jsonSerialization['repeatDays'] as String,
      vehiclePref: jsonSerialization['vehiclePref'] as String?,
      womenOnlyOnly: jsonSerialization['womenOnlyOnly'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['womenOnlyOnly']),
      lastActionStatus: jsonSerialization['lastActionStatus'] as String?,
      lastActionDate: jsonSerialization['lastActionDate'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Rider user id.
  int riderUserId;

  /// Pickup stop name.
  String fromStop;

  /// Drop stop name.
  String toStop;

  /// Preferred pickup time in minutes from midnight.
  int preferredMinutes;

  /// Flexible window (+/- minutes).
  int flexMinutes;

  /// Comma-separated repeat days (e.g. 'Mon,Tue,Wed,Thu,Fri').
  String repeatDays;

  /// Preferred vehicle: 'any', 'car', or 'bike'.
  String vehiclePref;

  /// Whether to match women drivers only.
  bool womenOnlyOnly;

  /// Daily autopilot response: 'pending', 'in', or 'skipped'.
  String lastActionStatus;

  /// ISO date string (YYYY-MM-DD) for last action.
  String? lastActionDate;

  /// Whether the recurring plan is active.
  bool isActive;

  /// Returns a shallow copy of this [RecurringRidePlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecurringRidePlan copyWith({
    int? id,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    int? flexMinutes,
    String? repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    String? lastActionDate,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecurringRidePlan',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'flexMinutes': flexMinutes,
      'repeatDays': repeatDays,
      'vehiclePref': vehiclePref,
      'womenOnlyOnly': womenOnlyOnly,
      'lastActionStatus': lastActionStatus,
      if (lastActionDate != null) 'lastActionDate': lastActionDate,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecurringRidePlan',
      if (id != null) 'id': id,
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'flexMinutes': flexMinutes,
      'repeatDays': repeatDays,
      'vehiclePref': vehiclePref,
      'womenOnlyOnly': womenOnlyOnly,
      'lastActionStatus': lastActionStatus,
      if (lastActionDate != null) 'lastActionDate': lastActionDate,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecurringRidePlanImpl extends RecurringRidePlan {
  _RecurringRidePlanImpl({
    int? id,
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    int? flexMinutes,
    required String repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    String? lastActionDate,
    bool? isActive,
  }) : super._(
         id: id,
         riderUserId: riderUserId,
         fromStop: fromStop,
         toStop: toStop,
         preferredMinutes: preferredMinutes,
         flexMinutes: flexMinutes,
         repeatDays: repeatDays,
         vehiclePref: vehiclePref,
         womenOnlyOnly: womenOnlyOnly,
         lastActionStatus: lastActionStatus,
         lastActionDate: lastActionDate,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [RecurringRidePlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecurringRidePlan copyWith({
    Object? id = _Undefined,
    int? riderUserId,
    String? fromStop,
    String? toStop,
    int? preferredMinutes,
    int? flexMinutes,
    String? repeatDays,
    String? vehiclePref,
    bool? womenOnlyOnly,
    String? lastActionStatus,
    Object? lastActionDate = _Undefined,
    bool? isActive,
  }) {
    return RecurringRidePlan(
      id: id is int? ? id : this.id,
      riderUserId: riderUserId ?? this.riderUserId,
      fromStop: fromStop ?? this.fromStop,
      toStop: toStop ?? this.toStop,
      preferredMinutes: preferredMinutes ?? this.preferredMinutes,
      flexMinutes: flexMinutes ?? this.flexMinutes,
      repeatDays: repeatDays ?? this.repeatDays,
      vehiclePref: vehiclePref ?? this.vehiclePref,
      womenOnlyOnly: womenOnlyOnly ?? this.womenOnlyOnly,
      lastActionStatus: lastActionStatus ?? this.lastActionStatus,
      lastActionDate: lastActionDate is String?
          ? lastActionDate
          : this.lastActionDate,
      isActive: isActive ?? this.isActive,
    );
  }
}
