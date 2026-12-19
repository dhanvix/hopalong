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

/// Habit streaks, eco-savings, points, badges, and repeat reminders per user.
abstract class UserHabitProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserHabitProfile._({
    this.id,
    required this.userId,
    int? currentWeekdayStreak,
    int? longestWeekdayStreak,
    int? totalCompletedRides,
    int? totalPoints,
    double? estimatedCo2SavedKg,
    String? badgesCsv,
    this.lastCompletedTripId,
    this.lastRideDateKey,
    bool? repeatReminderEnabled,
    this.repeatRouteLabel,
    this.repeatTimeLabel,
    DateTime? updatedAt,
  }) : currentWeekdayStreak = currentWeekdayStreak ?? 0,
       longestWeekdayStreak = longestWeekdayStreak ?? 0,
       totalCompletedRides = totalCompletedRides ?? 0,
       totalPoints = totalPoints ?? 0,
       estimatedCo2SavedKg = estimatedCo2SavedKg ?? 0.0,
       badgesCsv = badgesCsv ?? '',
       repeatReminderEnabled = repeatReminderEnabled ?? true,
       updatedAt = updatedAt ?? DateTime.now();

  factory UserHabitProfile({
    int? id,
    required int userId,
    int? currentWeekdayStreak,
    int? longestWeekdayStreak,
    int? totalCompletedRides,
    int? totalPoints,
    double? estimatedCo2SavedKg,
    String? badgesCsv,
    int? lastCompletedTripId,
    String? lastRideDateKey,
    bool? repeatReminderEnabled,
    String? repeatRouteLabel,
    String? repeatTimeLabel,
    DateTime? updatedAt,
  }) = _UserHabitProfileImpl;

  factory UserHabitProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserHabitProfile(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      currentWeekdayStreak: jsonSerialization['currentWeekdayStreak'] as int?,
      longestWeekdayStreak: jsonSerialization['longestWeekdayStreak'] as int?,
      totalCompletedRides: jsonSerialization['totalCompletedRides'] as int?,
      totalPoints: jsonSerialization['totalPoints'] as int?,
      estimatedCo2SavedKg: (jsonSerialization['estimatedCo2SavedKg'] as num?)
          ?.toDouble(),
      badgesCsv: jsonSerialization['badgesCsv'] as String?,
      lastCompletedTripId: jsonSerialization['lastCompletedTripId'] as int?,
      lastRideDateKey: jsonSerialization['lastRideDateKey'] as String?,
      repeatReminderEnabled: jsonSerialization['repeatReminderEnabled'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['repeatReminderEnabled'],
            ),
      repeatRouteLabel: jsonSerialization['repeatRouteLabel'] as String?,
      repeatTimeLabel: jsonSerialization['repeatTimeLabel'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Linked AppUser id (unique).
  int userId;

  /// Active consecutive weekday ride streak.
  int currentWeekdayStreak;

  /// All-time longest weekday streak.
  int longestWeekdayStreak;

  /// Total completed shared rides.
  int totalCompletedRides;

  /// Total reward points (rides + streaks + referrals).
  int totalPoints;

  /// Approximate CO2 saved in kg (~0.12 kg/km per solo seat replaced).
  double estimatedCo2SavedKg;

  /// Comma-separated unlocked badge labels.
  String badgesCsv;

  /// Last completed TripSession id (guards idempotency).
  int? lastCompletedTripId;

  /// Last ride date key in IST (YYYY-MM-DD).
  String? lastRideDateKey;

  /// Whether tomorrow's repeat commute reminder is enabled.
  bool repeatReminderEnabled;

  /// Saved repeat route summary (e.g. Bowenpally -> MRCET).
  String? repeatRouteLabel;

  /// Saved repeat pickup time label (e.g. 08:30).
  String? repeatTimeLabel;

  /// Last updated timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [UserHabitProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserHabitProfile copyWith({
    int? id,
    int? userId,
    int? currentWeekdayStreak,
    int? longestWeekdayStreak,
    int? totalCompletedRides,
    int? totalPoints,
    double? estimatedCo2SavedKg,
    String? badgesCsv,
    int? lastCompletedTripId,
    String? lastRideDateKey,
    bool? repeatReminderEnabled,
    String? repeatRouteLabel,
    String? repeatTimeLabel,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserHabitProfile',
      if (id != null) 'id': id,
      'userId': userId,
      'currentWeekdayStreak': currentWeekdayStreak,
      'longestWeekdayStreak': longestWeekdayStreak,
      'totalCompletedRides': totalCompletedRides,
      'totalPoints': totalPoints,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'badgesCsv': badgesCsv,
      if (lastCompletedTripId != null)
        'lastCompletedTripId': lastCompletedTripId,
      if (lastRideDateKey != null) 'lastRideDateKey': lastRideDateKey,
      'repeatReminderEnabled': repeatReminderEnabled,
      if (repeatRouteLabel != null) 'repeatRouteLabel': repeatRouteLabel,
      if (repeatTimeLabel != null) 'repeatTimeLabel': repeatTimeLabel,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserHabitProfile',
      if (id != null) 'id': id,
      'userId': userId,
      'currentWeekdayStreak': currentWeekdayStreak,
      'longestWeekdayStreak': longestWeekdayStreak,
      'totalCompletedRides': totalCompletedRides,
      'totalPoints': totalPoints,
      'estimatedCo2SavedKg': estimatedCo2SavedKg,
      'badgesCsv': badgesCsv,
      if (lastCompletedTripId != null)
        'lastCompletedTripId': lastCompletedTripId,
      if (lastRideDateKey != null) 'lastRideDateKey': lastRideDateKey,
      'repeatReminderEnabled': repeatReminderEnabled,
      if (repeatRouteLabel != null) 'repeatRouteLabel': repeatRouteLabel,
      if (repeatTimeLabel != null) 'repeatTimeLabel': repeatTimeLabel,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserHabitProfileImpl extends UserHabitProfile {
  _UserHabitProfileImpl({
    int? id,
    required int userId,
    int? currentWeekdayStreak,
    int? longestWeekdayStreak,
    int? totalCompletedRides,
    int? totalPoints,
    double? estimatedCo2SavedKg,
    String? badgesCsv,
    int? lastCompletedTripId,
    String? lastRideDateKey,
    bool? repeatReminderEnabled,
    String? repeatRouteLabel,
    String? repeatTimeLabel,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userId: userId,
         currentWeekdayStreak: currentWeekdayStreak,
         longestWeekdayStreak: longestWeekdayStreak,
         totalCompletedRides: totalCompletedRides,
         totalPoints: totalPoints,
         estimatedCo2SavedKg: estimatedCo2SavedKg,
         badgesCsv: badgesCsv,
         lastCompletedTripId: lastCompletedTripId,
         lastRideDateKey: lastRideDateKey,
         repeatReminderEnabled: repeatReminderEnabled,
         repeatRouteLabel: repeatRouteLabel,
         repeatTimeLabel: repeatTimeLabel,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserHabitProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserHabitProfile copyWith({
    Object? id = _Undefined,
    int? userId,
    int? currentWeekdayStreak,
    int? longestWeekdayStreak,
    int? totalCompletedRides,
    int? totalPoints,
    double? estimatedCo2SavedKg,
    String? badgesCsv,
    Object? lastCompletedTripId = _Undefined,
    Object? lastRideDateKey = _Undefined,
    bool? repeatReminderEnabled,
    Object? repeatRouteLabel = _Undefined,
    Object? repeatTimeLabel = _Undefined,
    DateTime? updatedAt,
  }) {
    return UserHabitProfile(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      currentWeekdayStreak: currentWeekdayStreak ?? this.currentWeekdayStreak,
      longestWeekdayStreak: longestWeekdayStreak ?? this.longestWeekdayStreak,
      totalCompletedRides: totalCompletedRides ?? this.totalCompletedRides,
      totalPoints: totalPoints ?? this.totalPoints,
      estimatedCo2SavedKg: estimatedCo2SavedKg ?? this.estimatedCo2SavedKg,
      badgesCsv: badgesCsv ?? this.badgesCsv,
      lastCompletedTripId: lastCompletedTripId is int?
          ? lastCompletedTripId
          : this.lastCompletedTripId,
      lastRideDateKey: lastRideDateKey is String?
          ? lastRideDateKey
          : this.lastRideDateKey,
      repeatReminderEnabled:
          repeatReminderEnabled ?? this.repeatReminderEnabled,
      repeatRouteLabel: repeatRouteLabel is String?
          ? repeatRouteLabel
          : this.repeatRouteLabel,
      repeatTimeLabel: repeatTimeLabel is String?
          ? repeatTimeLabel
          : this.repeatTimeLabel,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
