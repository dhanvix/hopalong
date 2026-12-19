import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Endpoint for Phase 6: Verified Community Circles, Referrals, Leaderboard
/// (privacy-safe: zero emails or phone numbers), and Weekday Ride Streaks.
class CommunityEndpoint extends Endpoint {
  /// Returns the full Circles overview for [userId].
  Future<CirclesOverviewView> getCirclesOverview(
    Session session,
    int userId,
  ) async {
    final user = await AppUser.db.findById(session, userId);
    if (user == null) {
      throw VerificationException(
        message: 'User not found.',
        code: 'user_not_found',
      );
    }

    final allCircles = await CommunityCircle.db.find(
      session,
      orderBy: (t) => t.id,
    );
    if (allCircles.isEmpty) {
      throw VerificationException(
        message: 'Demo circles not seeded yet.',
        code: 'circles_missing',
      );
    }

    final membership = await CircleMembership.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    final activeCircle = membership != null
        ? allCircles.firstWhere(
            (c) => c.id == membership.circleId,
            orElse: () => allCircles.first,
          )
        : allCircles.first;

    var habit = await UserHabitProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    habit ??= await UserHabitProfile.db.insertRow(
      session,
      UserHabitProfile(
        userId: userId,
        currentWeekdayStreak: 0,
        longestWeekdayStreak: 0,
        totalCompletedRides: 0,
        totalPoints: 0,
        estimatedCo2SavedKg: 0.0,
        badgesCsv: '',
        repeatReminderEnabled: true,
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    final badges = habit.badgesCsv
        .split(',')
        .map((b) => b.trim())
        .where((b) => b.isNotEmpty)
        .toList();

    final referralCount = await ReferralRedemption.db.count(
      session,
      where: (t) => t.referrerUserId.equals(userId),
    );
    final hasRedeemed =
        await ReferralRedemption.db.findFirstRow(
          session,
          where: (t) => t.referredUserId.equals(userId),
        ) !=
        null;

    // Build privacy-safe leaderboard (NO emails, NO phones).
    final allHabits = await UserHabitProfile.db.find(
      session,
      orderBy: (t) => t.totalCompletedRides.desc(),
    );
    final userIds = allHabits.map((h) => h.userId).toSet();
    final users = userIds.isEmpty
        ? const <AppUser>[]
        : await AppUser.db.find(
            session,
            where: (t) => t.id.inSet(userIds),
          );
    final userById = {for (final u in users) u.id!: u};

    final leaderboard = <LeaderboardRow>[];
    var rank = 1;
    for (final h in allHabits) {
      final member = userById[h.userId];
      if (member == null) continue;
      leaderboard.add(
        LeaderboardRow(
          rank: rank++,
          userId: member.id!,
          name: member.name,
          initials: member.avatarInitials,
          orgName: member.orgName.toLowerCase().contains('mrcet')
              ? 'MRCET'
              : member.orgName,
          sharedRides: h.totalCompletedRides,
          estimatedCo2SavedKg: h.estimatedCo2SavedKg,
          streakDays: h.currentWeekdayStreak,
          isCurrentUser: member.id == userId,
        ),
      );
    }

    final code = membership?.referralCode ?? user.referralCode;

    return CirclesOverviewView(
      activeCircle: activeCircle,
      allCircles: allCircles,
      habitProfile: habit,
      badges: badges,
      referralCode: code,
      referralCount: referralCount,
      hasRedeemedReferral: hasRedeemed,
      leaderboard: leaderboard,
    );
  }

  /// Redeems a peer referral code, awarding +50 bonus points to BOTH users.
  /// Blocks invalid codes, self-referrals, and duplicate redemptions.
  Future<CirclesOverviewView> redeemReferralCode(
    Session session,
    int userId,
    String code,
  ) async {
    final normalized = code.trim().toUpperCase();
    if (normalized.isEmpty) {
      throw VerificationException(
        message: 'Enter a referral code.',
        code: 'empty_code',
      );
    }

    await session.db.transaction((tx) async {
      final membership = await CircleMembership.db.findFirstRow(
        session,
        where: (t) => t.referralCode.equals(normalized),
        transaction: tx,
      );
      if (membership == null) {
        throw VerificationException(
          message: 'Referral code not found.',
          code: 'invalid_code',
        );
      }
      if (membership.userId == userId) {
        throw VerificationException(
          message: 'You cannot redeem your own referral code.',
          code: 'self_referral',
        );
      }

      final existing = await ReferralRedemption.db.findFirstRow(
        session,
        where: (t) => t.referredUserId.equals(userId),
        transaction: tx,
      );
      if (existing != null) {
        throw VerificationException(
          message: 'You have already redeemed a referral code.',
          code: 'already_redeemed',
        );
      }

      final now = DateTime.now().toUtc();
      await ReferralRedemption.db.insertRow(
        session,
        ReferralRedemption(
          referrerUserId: membership.userId,
          referredUserId: userId,
          circleId: membership.circleId,
          codeUsed: normalized,
          bonusPoints: 50,
          createdAt: now,
        ),
        transaction: tx,
      );

      for (final targetUserId in {membership.userId, userId}) {
        var habit = await UserHabitProfile.db.findFirstRow(
          session,
          where: (t) => t.userId.equals(targetUserId),
          transaction: tx,
        );
        if (habit == null) {
          habit = await UserHabitProfile.db.insertRow(
            session,
            UserHabitProfile(
              userId: targetUserId,
              currentWeekdayStreak: 0,
              longestWeekdayStreak: 0,
              totalCompletedRides: 0,
              totalPoints: 50,
              estimatedCo2SavedKg: 0.0,
              badgesCsv: '',
              repeatReminderEnabled: true,
              updatedAt: now,
            ),
            transaction: tx,
          );
        } else {
          await UserHabitProfile.db.updateRow(
            session,
            habit.copyWith(
              totalPoints: habit.totalPoints + 50,
              updatedAt: now,
            ),
            transaction: tx,
          );
        }
      }
    });

    return getCirclesOverview(session, userId);
  }

  /// Persists tomorrow's repeat commute reminder preference.
  Future<UserHabitProfile> updateRepeatReminder(
    Session session,
    int userId,
    bool enabled,
  ) async {
    final now = DateTime.now().toUtc();
    var habit = await UserHabitProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (habit == null) {
      return UserHabitProfile.db.insertRow(
        session,
        UserHabitProfile(
          userId: userId,
          currentWeekdayStreak: 0,
          longestWeekdayStreak: 0,
          totalCompletedRides: 0,
          totalPoints: 0,
          estimatedCo2SavedKg: 0.0,
          badgesCsv: '',
          repeatReminderEnabled: enabled,
          updatedAt: now,
        ),
      );
    }
    return UserHabitProfile.db.updateRow(
      session,
      habit.copyWith(
        repeatReminderEnabled: enabled,
        updatedAt: now,
      ),
    );
  }
}
