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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// Habit streaks, eco-savings, points, badges, and repeat reminders per user.
abstract class UserHabitProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['repeatReminderEnabled'],
            ),
      repeatRouteLabel: jsonSerialization['repeatRouteLabel'] as String?,
      repeatTimeLabel: jsonSerialization['repeatTimeLabel'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = UserHabitProfileTable();

  static const db = UserHabitProfileRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserHabitProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static UserHabitProfileInclude include() {
    return UserHabitProfileInclude._();
  }

  static UserHabitProfileIncludeList includeList({
    _is.WhereExpressionBuilder<UserHabitProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    UserHabitProfileInclude? include,
  }) {
    return UserHabitProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class UserHabitProfileUpdateTable
    extends _is.UpdateTable<UserHabitProfileTable> {
  UserHabitProfileUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> currentWeekdayStreak(int value) => _is.ColumnValue(
    table.currentWeekdayStreak,
    value,
  );

  _is.ColumnValue<int, int> longestWeekdayStreak(int value) => _is.ColumnValue(
    table.longestWeekdayStreak,
    value,
  );

  _is.ColumnValue<int, int> totalCompletedRides(int value) => _is.ColumnValue(
    table.totalCompletedRides,
    value,
  );

  _is.ColumnValue<int, int> totalPoints(int value) => _is.ColumnValue(
    table.totalPoints,
    value,
  );

  _is.ColumnValue<double, double> estimatedCo2SavedKg(double value) =>
      _is.ColumnValue(
        table.estimatedCo2SavedKg,
        value,
      );

  _is.ColumnValue<String, String> badgesCsv(String value) => _is.ColumnValue(
    table.badgesCsv,
    value,
  );

  _is.ColumnValue<int, int> lastCompletedTripId(int? value) => _is.ColumnValue(
    table.lastCompletedTripId,
    value,
  );

  _is.ColumnValue<String, String> lastRideDateKey(String? value) =>
      _is.ColumnValue(
        table.lastRideDateKey,
        value,
      );

  _is.ColumnValue<bool, bool> repeatReminderEnabled(bool value) =>
      _is.ColumnValue(
        table.repeatReminderEnabled,
        value,
      );

  _is.ColumnValue<String, String> repeatRouteLabel(String? value) =>
      _is.ColumnValue(
        table.repeatRouteLabel,
        value,
      );

  _is.ColumnValue<String, String> repeatTimeLabel(String? value) =>
      _is.ColumnValue(
        table.repeatTimeLabel,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class UserHabitProfileTable extends _is.Table<int?> {
  UserHabitProfileTable({super.tableRelation})
    : super(tableName: 'user_habit_profile') {
    updateTable = UserHabitProfileUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    currentWeekdayStreak = _is.ColumnInt(
      'currentWeekdayStreak',
      this,
      hasDefault: true,
    );
    longestWeekdayStreak = _is.ColumnInt(
      'longestWeekdayStreak',
      this,
      hasDefault: true,
    );
    totalCompletedRides = _is.ColumnInt(
      'totalCompletedRides',
      this,
      hasDefault: true,
    );
    totalPoints = _is.ColumnInt(
      'totalPoints',
      this,
      hasDefault: true,
    );
    estimatedCo2SavedKg = _is.ColumnDouble(
      'estimatedCo2SavedKg',
      this,
      hasDefault: true,
    );
    badgesCsv = _is.ColumnString(
      'badgesCsv',
      this,
      hasDefault: true,
    );
    lastCompletedTripId = _is.ColumnInt(
      'lastCompletedTripId',
      this,
    );
    lastRideDateKey = _is.ColumnString(
      'lastRideDateKey',
      this,
    );
    repeatReminderEnabled = _is.ColumnBool(
      'repeatReminderEnabled',
      this,
      hasDefault: true,
    );
    repeatRouteLabel = _is.ColumnString(
      'repeatRouteLabel',
      this,
    );
    repeatTimeLabel = _is.ColumnString(
      'repeatTimeLabel',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserHabitProfileUpdateTable updateTable;

  /// Linked AppUser id (unique).
  late final _is.ColumnInt userId;

  /// Active consecutive weekday ride streak.
  late final _is.ColumnInt currentWeekdayStreak;

  /// All-time longest weekday streak.
  late final _is.ColumnInt longestWeekdayStreak;

  /// Total completed shared rides.
  late final _is.ColumnInt totalCompletedRides;

  /// Total reward points (rides + streaks + referrals).
  late final _is.ColumnInt totalPoints;

  /// Approximate CO2 saved in kg (~0.12 kg/km per solo seat replaced).
  late final _is.ColumnDouble estimatedCo2SavedKg;

  /// Comma-separated unlocked badge labels.
  late final _is.ColumnString badgesCsv;

  /// Last completed TripSession id (guards idempotency).
  late final _is.ColumnInt lastCompletedTripId;

  /// Last ride date key in IST (YYYY-MM-DD).
  late final _is.ColumnString lastRideDateKey;

  /// Whether tomorrow's repeat commute reminder is enabled.
  late final _is.ColumnBool repeatReminderEnabled;

  /// Saved repeat route summary (e.g. Bowenpally -> MRCET).
  late final _is.ColumnString repeatRouteLabel;

  /// Saved repeat pickup time label (e.g. 08:30).
  late final _is.ColumnString repeatTimeLabel;

  /// Last updated timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    currentWeekdayStreak,
    longestWeekdayStreak,
    totalCompletedRides,
    totalPoints,
    estimatedCo2SavedKg,
    badgesCsv,
    lastCompletedTripId,
    lastRideDateKey,
    repeatReminderEnabled,
    repeatRouteLabel,
    repeatTimeLabel,
    updatedAt,
  ];
}

class UserHabitProfileInclude extends _is.IncludeObject {
  UserHabitProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserHabitProfile.t;
}

class UserHabitProfileIncludeList extends _is.IncludeList {
  UserHabitProfileIncludeList._({
    _is.WhereExpressionBuilder<UserHabitProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserHabitProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserHabitProfile.t;
}

class UserHabitProfileRepository {
  const UserHabitProfileRepository._();

  /// Returns a list of [UserHabitProfile]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<UserHabitProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserHabitProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserHabitProfile>(
      where: where?.call(UserHabitProfile.t),
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserHabitProfile]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `UserHabitProfile.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<UserHabitProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserHabitProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserHabitProfile>(
      where: where?.call(UserHabitProfile.t),
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserHabitProfile] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<UserHabitProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserHabitProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserHabitProfile>(
      where: where?.call(UserHabitProfile.t),
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserHabitProfile] by its [id] or null if no such row exists.
  Future<UserHabitProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserHabitProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserHabitProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [UserHabitProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserHabitProfile>> insert(
    _is.DatabaseSession session,
    List<UserHabitProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserHabitProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserHabitProfile] and returns the inserted row.
  ///
  /// The returned [UserHabitProfile] will have its `id` field set.
  Future<UserHabitProfile> insertRow(
    _is.DatabaseSession session,
    UserHabitProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserHabitProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserHabitProfile]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [UserHabitProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserHabitProfile>> upsert(
    _is.DatabaseSession session,
    List<UserHabitProfile> rows, {
    required _is.ColumnSelections<UserHabitProfileTable> conflictColumns,
    _is.ColumnSelections<UserHabitProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserHabitProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserHabitProfile>(
      rows,
      conflictColumns: conflictColumns(UserHabitProfile.t),
      updateColumns: updateColumns?.call(UserHabitProfile.t),
      updateWhere: updateWhere?.call(UserHabitProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserHabitProfile] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [UserHabitProfile] will have its `id` field set.
  Future<UserHabitProfile?> upsertRow(
    _is.DatabaseSession session,
    UserHabitProfile row, {
    required _is.ColumnSelections<UserHabitProfileTable> conflictColumns,
    _is.ColumnSelections<UserHabitProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<UserHabitProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserHabitProfile>(
      row,
      conflictColumns: conflictColumns(UserHabitProfile.t),
      updateColumns: updateColumns?.call(UserHabitProfile.t),
      updateWhere: updateWhere?.call(UserHabitProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserHabitProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserHabitProfile>> update(
    _is.DatabaseSession session,
    List<UserHabitProfile> rows, {
    _is.ColumnSelections<UserHabitProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserHabitProfile>(
      rows,
      columns: columns?.call(UserHabitProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserHabitProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserHabitProfile> updateRow(
    _is.DatabaseSession session,
    UserHabitProfile row, {
    _is.ColumnSelections<UserHabitProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserHabitProfile>(
      row,
      columns: columns?.call(UserHabitProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserHabitProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserHabitProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserHabitProfileUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserHabitProfile>(
      id,
      columnValues: columnValues(UserHabitProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserHabitProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserHabitProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserHabitProfileUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<UserHabitProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserHabitProfile>(
      columnValues: columnValues(UserHabitProfile.t.updateTable),
      where: where(UserHabitProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserHabitProfile]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserHabitProfile>> delete(
    _is.DatabaseSession session,
    List<UserHabitProfile> rows, {
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserHabitProfile>(
      rows,
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserHabitProfile].
  Future<UserHabitProfile> deleteRow(
    _is.DatabaseSession session,
    UserHabitProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserHabitProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserHabitProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserHabitProfileTable> where,
    _is.OrderByBuilder<UserHabitProfileTable>? orderBy,
    _is.OrderByListBuilder<UserHabitProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserHabitProfile>(
      where: where(UserHabitProfile.t),
      orderBy: orderBy?.call(UserHabitProfile.t),
      orderByList: orderByList?.call(UserHabitProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserHabitProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserHabitProfile>(
      where: where?.call(UserHabitProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserHabitProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserHabitProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserHabitProfile>(
      where: where(UserHabitProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
