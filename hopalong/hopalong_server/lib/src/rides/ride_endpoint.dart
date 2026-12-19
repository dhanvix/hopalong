import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../bookings/acceptance_probability.dart';
import '../generated/protocol.dart';
import '../users/trust_profile_helper.dart';
import 'ride_catalog.dart';

/// Endpoint for Smart Matching, Morning Autopilot, Relay Seats (A->B->C->D),
/// and 3-Tier Rare-Route Rescue.
class RideEndpoint extends Endpoint {
  /// Returns the curated Hyderabad stop catalog with coordinates.
  Future<List<RouteStop>> getAvailableStops(Session session) async {
    return RideCatalog.availableStops();
  }

  /// Returns a driver's active offered routes with ordered Relay Segment timelines.
  Future<List<DriverRouteView>> getDriverRoutes(
    Session session,
    int driverUserId,
  ) async {
    final driver = await AppUser.db.findById(session, driverUserId);
    if (driver == null) {
      throw VerificationException(
        message: 'Driver not found.',
        code: 'user_not_found',
      );
    }

    final routes = await OfferedRoute.db.find(
      session,
      where: (t) =>
          t.driverUserId.equals(driverUserId) & t.isActive.equals(true),
      orderBy: (t) => t.departureMinutes,
    );
    if (routes.isEmpty) return const [];

    final routeIds = routes.map((r) => r.id!).toSet();
    final allSegments = await RouteSegment.db.find(
      session,
      where: (t) => t.routeId.inSet(routeIds),
      orderBy: (t) => t.sequenceIndex,
    );
    final activeHolds = await RelaySeatHold.db.find(
      session,
      where: (t) =>
          t.routeId.inSet(routeIds) &
          t.status.notInSet(const {'cancelled', 'completed'}),
    );

    final riderIds = activeHolds.map((h) => h.riderUserId).toSet();
    final riders = riderIds.isEmpty
        ? const <AppUser>[]
        : await AppUser.db.find(
            session,
            where: (t) => t.id.inSet(riderIds),
          );
    final riderById = {for (final r in riders) r.id!: r};

    final views = <DriverRouteView>[];
    for (final route in routes) {
      final segs = allSegments.where((s) => s.routeId == route.id).toList();
      final holds = activeHolds.where((h) => h.routeId == route.id).toList();

      final displaySegments = segs.map((seg) {
        final labels = holds
            .where(
              (h) =>
                  seg.sequenceIndex >= h.startSegmentIndex &&
                  seg.sequenceIndex <= h.endSegmentIndex,
            )
            .map((h) {
              if (h.labelNote != null && h.labelNote!.isNotEmpty) {
                return h.labelNote!;
              }
              final riderName = riderById[h.riderUserId]?.name ?? 'Rider';
              return '$riderName: ${h.fromStop} → ${h.toStop}';
            })
            .toList();

        return SegmentDisplayInfo(
          segment: seg,
          occupantLabels: labels,
        );
      }).toList();

      views.add(
        DriverRouteView(
          route: route,
          driverName: driver.name,
          driverInitials: driver.avatarInitials,
          segments: displaySegments,
        ),
      );
    }

    return views;
  }

  /// Creates or updates a driver's multi-stop offered route and auto-computes
  /// consecutive `RouteSegment` distances, ETAs, and fuel-share estimates.
  Future<DriverRouteView> saveOfferedRoute(
    Session session, {
    int? routeId,
    required int driverUserId,
    required String vehicleType,
    required List<String> stopNames,
    required int departureMinutes,
    required String repeatDays,
    required int totalSeats,
    required bool womenOnlyOnly,
  }) async {
    final cleanedStops = stopNames
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (cleanedStops.length < 2) {
      throw VerificationException(
        message: 'Select at least 2 stops for your route.',
        code: 'invalid_stops',
      );
    }
    final deduped = <String>[];
    for (final stop in cleanedStops) {
      if (deduped.isEmpty || deduped.last != stop) {
        deduped.add(stop);
      }
    }
    if (deduped.length < 2) {
      throw VerificationException(
        message: 'Origin and destination must be different.',
        code: 'invalid_stops',
      );
    }

    final safeVehicle = vehicleType == 'bike' ? 'bike' : 'car';
    final safeSeats = max(1, min(safeVehicle == 'bike' ? 1 : 4, totalSeats));
    final title = '${deduped.first} → ${deduped.last}';
    final departureLabel = RideCatalog.formatMinutes(departureMinutes);
    final farePerKm = RideCatalog.baseFarePerKm(safeVehicle);

    final savedRoute = await session.db.transaction((tx) async {
      final driver = await AppUser.db.findById(
        session,
        driverUserId,
        transaction: tx,
      );
      if (driver == null) {
        throw VerificationException(
          message: 'Driver not found.',
          code: 'user_not_found',
        );
      }

      late OfferedRoute route;
      if (routeId != null) {
        final existing = await OfferedRoute.db.findById(
          session,
          routeId,
          transaction: tx,
        );
        if (existing == null) {
          throw VerificationException(
            message: 'Route not found.',
            code: 'route_not_found',
          );
        }
        route = await OfferedRoute.db.updateRow(
          session,
          existing.copyWith(
            title: title,
            vehicleType: safeVehicle,
            departureTimeLabel: departureLabel,
            departureMinutes: departureMinutes,
            repeatDays: repeatDays.trim().isEmpty
                ? 'Mon,Tue,Wed,Thu,Fri'
                : repeatDays.trim(),
            totalSeats: safeSeats,
            estimatedBaseFarePerKm: farePerKm,
            womenOnlyOnly: womenOnlyOnly,
            isActive: true,
          ),
          transaction: tx,
        );
        await RouteSegment.db.deleteWhere(
          session,
          where: (t) => t.routeId.equals(route.id!),
          transaction: tx,
        );
      } else {
        route = await OfferedRoute.db.insertRow(
          session,
          OfferedRoute(
            driverUserId: driverUserId,
            title: title,
            vehicleType: safeVehicle,
            departureTimeLabel: departureLabel,
            departureMinutes: departureMinutes,
            repeatDays: repeatDays.trim().isEmpty
                ? 'Mon,Tue,Wed,Thu,Fri'
                : repeatDays.trim(),
            totalSeats: safeSeats,
            estimatedBaseFarePerKm: farePerKm,
            womenOnlyOnly: womenOnlyOnly,
            isActive: true,
          ),
          transaction: tx,
        );
      }

      final segments = RideCatalog.buildSegments(
        routeId: route.id!,
        stopNames: deduped,
        totalSeats: safeSeats,
        vehicleType: safeVehicle,
      );
      await RouteSegment.db.insert(session, segments, transaction: tx);
      return route;
    });

    final views = await getDriverRoutes(session, driverUserId);
    return views.firstWhere((v) => v.route.id == savedRoute.id);
  }

  /// Returns the rider's active `RecurringRidePlan` plus the top live matching
  /// route (computed on load — zero background cron jobs).
  Future<MorningAutopilotView?> getMorningAutopilot(
    Session session,
    int riderUserId,
  ) async {
    final plan = await RecurringRidePlan.db.findFirstRow(
      session,
      where: (t) => t.riderUserId.equals(riderUserId) & t.isActive.equals(true),
      orderBy: (t) => t.id.desc(),
    );
    if (plan == null) return null;

    final matches = await findSmartMatches(
      session,
      riderUserId,
      plan.fromStop,
      plan.toStop,
      plan.preferredMinutes,
      plan.flexMinutes,
      plan.vehiclePref,
      plan.womenOnlyOnly,
    );

    final topMatch = matches.directMatches.isNotEmpty
        ? matches.directMatches.first
        : (matches.meetPointMatches.isNotEmpty
              ? matches.meetPointMatches.first
              : null);

    return MorningAutopilotView(
      plan: plan,
      topMatch: topMatch,
    );
  }

  /// Records the rider's daily autopilot action (`'in'` or `'skipped'`).
  Future<RecurringRidePlan> respondMorningAutopilot(
    Session session,
    int planId,
    String action,
  ) async {
    final normalized = action.trim().toLowerCase();
    if (normalized != 'in' && normalized != 'skipped') {
      throw VerificationException(
        message: 'Action must be "in" or "skipped".',
        code: 'invalid_action',
      );
    }

    final existing = await RecurringRidePlan.db.findById(session, planId);
    if (existing == null) {
      throw VerificationException(
        message: 'Recurring plan not found.',
        code: 'plan_not_found',
      );
    }

    return RecurringRidePlan.db.updateRow(
      session,
      existing.copyWith(
        lastActionStatus: normalized,
        lastActionDate: RideCatalog.todayIsoDate(),
      ),
    );
  }

  /// Creates or updates the rider's Mon-Fri Morning Autopilot schedule.
  Future<RecurringRidePlan> saveRecurringPlan(
    Session session, {
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    required int flexMinutes,
    required String repeatDays,
    required String vehiclePref,
    required bool womenOnlyOnly,
  }) async {
    final from = fromStop.trim();
    final to = toStop.trim();
    if (from.isEmpty || to.isEmpty || from == to) {
      throw VerificationException(
        message: 'Choose different pickup and drop stops.',
        code: 'invalid_stops',
      );
    }

    final safeVehicle = const {'any', 'car', 'bike'}.contains(vehiclePref)
        ? vehiclePref
        : 'any';

    return session.db.transaction((tx) async {
      final existing = await RecurringRidePlan.db.findFirstRow(
        session,
        where: (t) =>
            t.riderUserId.equals(riderUserId) & t.isActive.equals(true),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );

      if (existing != null) {
        return RecurringRidePlan.db.updateRow(
          session,
          existing.copyWith(
            fromStop: from,
            toStop: to,
            preferredMinutes: preferredMinutes,
            flexMinutes: max(5, min(60, flexMinutes)),
            repeatDays: repeatDays.trim().isEmpty
                ? 'Mon,Tue,Wed,Thu,Fri'
                : repeatDays.trim(),
            vehiclePref: safeVehicle,
            womenOnlyOnly: womenOnlyOnly,
            lastActionStatus: 'pending',
            isActive: true,
          ),
          transaction: tx,
        );
      }

      return RecurringRidePlan.db.insertRow(
        session,
        RecurringRidePlan(
          riderUserId: riderUserId,
          fromStop: from,
          toStop: to,
          preferredMinutes: preferredMinutes,
          flexMinutes: max(5, min(60, flexMinutes)),
          repeatDays: repeatDays.trim().isEmpty
              ? 'Mon,Tue,Wed,Thu,Fri'
              : repeatDays.trim(),
          vehiclePref: safeVehicle,
          womenOnlyOnly: womenOnlyOnly,
          lastActionStatus: 'pending',
          isActive: true,
        ),
        transaction: tx,
      );
    });
  }

  /// 3-Tier Rare-Route Rescue search:
  /// - Tier 1 (`direct_overlap`): exact stop slice with open seats & time window
  /// - Tier 2 (`smart_meet_point`): closest stop within ~4.5 km heading to `toStop`
  /// - Tier 3 (`corridor_waitlist`): live waitlist count + suggestion when rare
  Future<MatchSearchResult> findSmartMatches(
    Session session,
    int riderUserId,
    String fromStop,
    String toStop,
    int preferredMinutes,
    int flexMinutes,
    String vehiclePref,
    bool womenOnly,
  ) async {
    final from = fromStop.trim();
    final to = toStop.trim();
    final corridor = RideCatalog.corridorTag(from, to);

    final rider = await AppUser.db.findById(session, riderUserId);
    final allWaitlist = await WaitlistEntry.db.find(
      session,
      where: (t) => t.corridorTag.equals(corridor),
    );
    final waitlistCount = allWaitlist.length;
    final alreadyWaitlisted = allWaitlist.any((w) => w.userId == riderUserId);

    final routes = await OfferedRoute.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );

    if (routes.isEmpty) {
      return MatchSearchResult(
        tier: 'corridor_waitlist',
        fromStop: from,
        toStop: to,
        directMatches: const [],
        meetPointMatches: const [],
        waitlistCount: waitlistCount,
        hasWaitlistSuggestion: true,
        alreadyWaitlisted: alreadyWaitlisted,
        corridorTag: corridor,
      );
    }

    final routeIds = routes.map((r) => r.id!).toSet();
    final driverIds = routes.map((r) => r.driverUserId).toSet();

    final allSegments = await RouteSegment.db.find(
      session,
      where: (t) => t.routeId.inSet(routeIds),
      orderBy: (t) => t.sequenceIndex,
    );
    final activeHolds = await RelaySeatHold.db.find(
      session,
      where: (t) =>
          t.routeId.inSet(routeIds) &
          t.status.notInSet(const {'cancelled', 'completed'}),
    );
    final drivers = await AppUser.db.find(
      session,
      where: (t) => t.id.inSet(driverIds),
    );
    final verifications = await VerificationRecord.db.find(
      session,
      where: (t) => t.userId.inSet(driverIds),
    );

    final driverById = {for (final d in drivers) d.id!: d};
    final verificationByUserId = {for (final v in verifications) v.userId: v};

    final safeVehiclePref = vehiclePref.trim().toLowerCase();
    final effectiveFlex = max(5, flexMinutes);

    final directMatches = <RideMatchItem>[];
    final meetPointMatches = <RideMatchItem>[];

    for (final route in routes) {
      // Never match a user to their own offered route.
      if (route.driverUserId == riderUserId) continue;

      final driver = driverById[route.driverUserId];
      if (driver == null) continue;

      // Vehicle preference check
      if (safeVehiclePref != 'any' &&
          safeVehiclePref.isNotEmpty &&
          route.vehicleType != safeVehiclePref) {
        continue;
      }

      // Women-Only filtering (both rider preference and route restriction)
      final driverIsWoman = RideCatalog.isWomanDriver(driver);
      if (womenOnly && !driverIsWoman) {
        continue;
      }
      if (route.womenOnlyOnly &&
          rider != null &&
          !RideCatalog.canAccessWomenOnlyRoute(rider)) {
        continue;
      }

      final segs = allSegments.where((s) => s.routeId == route.id).toList();
      if (segs.isEmpty) continue;

      final holds = activeHolds.where((h) => h.routeId == route.id).toList();

      // Build ordered stop names and cumulative ETAs from route departure.
      final stopNames = <String>[
        segs.first.fromStop,
        ...segs.map((s) => s.toStop),
      ];
      final stopMinutes = <int>[route.departureMinutes];
      var runningMinutes = route.departureMinutes;
      for (final seg in segs) {
        runningMinutes += seg.estimatedMinutes;
        stopMinutes.add(runningMinutes);
      }

      final dropIndex = stopNames.indexOf(to);
      if (dropIndex <= 0) continue;

      final record =
          verificationByUserId[driver.id!] ??
          VerificationRecord(
            userId: driver.id!,
            verificationMethod: 'none',
            phoneVerified: false,
            emailVerified: false,
            selfieVerified: false,
            aadhaarStatus: 'none',
            dlStatus: 'none',
            rcStatus: 'none',
            updatedAt: DateTime.now().toUtc(),
          );
      final docs = TrustProfileHelper.buildDocumentBadges(driver, record);

      // Check Tier 1: exact origin and destination in order.
      final boardIndex = stopNames.indexOf(from);
      if (boardIndex >= 0 && boardIndex < dropIndex) {
        final pickupMin = stopMinutes[boardIndex];
        final timeDiff = (pickupMin - preferredMinutes).abs();
        if (timeDiff <= effectiveFlex) {
          final slice = segs.sublist(boardIndex, dropIndex);
          final minSeats = slice.map((s) => s.availableSeats).reduce(min);
          if (minSeats >= 1) {
            final totalDist = slice.fold<double>(
              0,
              (sum, s) => sum + s.distanceKm,
            );
            final roundedDist = (totalDist * 10).round() / 10.0;
            final fare = RideCatalog.fareEstimate(
              roundedDist,
              route.vehicleType,
            );

            final priorHoldEndedHere =
                boardIndex > 0 &&
                holds.any((h) => h.endSegmentIndex == boardIndex - 1);
            final laterHoldStartsHere = holds.any(
              (h) => h.startSegmentIndex == dropIndex,
            );
            final isRelay = priorHoldEndedHere || laterHoldStartsHere;
            String? relayNote;
            if (priorHoldEndedHere) {
              relayNote = 'Freed at ${stopNames[boardIndex]}';
            } else if (laterHoldStartsHere) {
              relayNote = 'Handover at ${stopNames[dropIndex]}';
            }

            final estimate = AcceptanceProbability.compute(
              matchTier: 'direct_overlap',
              timeDiffMinutes: timeDiff,
              driver: driver,
              verification: record,
              availableSeats: minSeats,
            );

            directMatches.add(
              RideMatchItem(
                matchTier: 'direct_overlap',
                route: route,
                driver: driver,
                documents: docs,
                boardingStop: from,
                dropStop: to,
                pickupTimeLabel: RideCatalog.formatMinutes(pickupMin),
                pickupMinutes: pickupMin,
                distanceKm: roundedDist,
                estimatedFareInr: fare,
                isRelaySeat: isRelay,
                relayNote: relayNote,
                availableSeats: minSeats,
                driverIsWomen: driverIsWoman,
                startSegmentIndex: boardIndex,
                endSegmentIndex: dropIndex - 1,
                acceptanceProbability: estimate.probability,
                acceptanceLabel: estimate.label,
                acceptanceReason: estimate.reason,
              ),
            );
            continue;
          }
        }
      }
    }

    // Tier 1 found direct matches — return cleanly.
    if (directMatches.isNotEmpty) {
      directMatches.sort(
        (a, b) => (a.pickupMinutes - preferredMinutes).abs().compareTo(
          (b.pickupMinutes - preferredMinutes).abs(),
        ),
      );
      return MatchSearchResult(
        tier: 'direct_overlap',
        fromStop: from,
        toStop: to,
        directMatches: directMatches,
        meetPointMatches: const [],
        waitlistCount: waitlistCount,
        hasWaitlistSuggestion: false,
        alreadyWaitlisted: alreadyWaitlisted,
        corridorTag: corridor,
      );
    }

    // Tier 2: Smart Meet-Point within ~4.5 km straight-line of `fromStop`.
    final originStop = RideCatalog.findStop(from);
    if (originStop != null) {
      for (final route in routes) {
        if (route.driverUserId == riderUserId) continue;
        final driver = driverById[route.driverUserId];
        if (driver == null) continue;
        if (safeVehiclePref != 'any' &&
            safeVehiclePref.isNotEmpty &&
            route.vehicleType != safeVehiclePref) {
          continue;
        }
        final driverIsWoman = RideCatalog.isWomanDriver(driver);
        if (womenOnly && !driverIsWoman) continue;
        if (route.womenOnlyOnly &&
            rider != null &&
            !RideCatalog.canAccessWomenOnlyRoute(rider)) {
          continue;
        }

        final segs = allSegments.where((s) => s.routeId == route.id).toList();
        if (segs.isEmpty) continue;
        final holds = activeHolds.where((h) => h.routeId == route.id).toList();

        final stopNames = <String>[
          segs.first.fromStop,
          ...segs.map((s) => s.toStop),
        ];
        final stopMinutes = <int>[route.departureMinutes];
        var runningMinutes = route.departureMinutes;
        for (final seg in segs) {
          runningMinutes += seg.estimatedMinutes;
          stopMinutes.add(runningMinutes);
        }

        final dropIndex = stopNames.indexOf(to);
        if (dropIndex <= 0) continue;

        // Find the closest eligible boarding stop before `dropIndex`.
        int? bestIndex;
        double? bestStraightKm;
        for (var i = 0; i < dropIndex; i++) {
          final candidateName = stopNames[i];
          if (candidateName == from) continue;
          final candidateStop = RideCatalog.findStop(candidateName);
          if (candidateStop == null) continue;

          final straightKm = RideCatalog.straightLineKm(
            originStop,
            candidateStop,
          );
          if (straightKm > RideCatalog.meetPointMaxStraightLineKm) continue;

          final pickupMin = stopMinutes[i];
          if ((pickupMin - preferredMinutes).abs() > effectiveFlex + 10) {
            continue;
          }

          final slice = segs.sublist(i, dropIndex);
          final minSeats = slice.map((s) => s.availableSeats).reduce(min);
          if (minSeats < 1) continue;

          if (bestStraightKm == null || straightKm < bestStraightKm) {
            bestStraightKm = straightKm;
            bestIndex = i;
          }
        }

        if (bestIndex != null && bestStraightKm != null) {
          final slice = segs.sublist(bestIndex, dropIndex);
          final minSeats = slice.map((s) => s.availableSeats).reduce(min);
          final totalDist = slice.fold<double>(
            0,
            (sum, s) => sum + s.distanceKm,
          );
          final roundedDist = (totalDist * 10).round() / 10.0;
          final meetRoadKm =
              (bestStraightKm * RideCatalog.roadFactor * 10).round() / 10.0;
          final meetMins = max(5, (meetRoadKm * 3.0).round());

          final priorHoldEndedHere =
              bestIndex > 0 &&
              holds.any((h) => h.endSegmentIndex == bestIndex! - 1);
          final record =
              verificationByUserId[driver.id!] ??
              VerificationRecord(
                userId: driver.id!,
                verificationMethod: 'none',
                phoneVerified: false,
                emailVerified: false,
                selfieVerified: false,
                aadhaarStatus: 'none',
                dlStatus: 'none',
                rcStatus: 'none',
                updatedAt: DateTime.now().toUtc(),
              );

          final estimate = AcceptanceProbability.compute(
            matchTier: 'smart_meet_point',
            timeDiffMinutes: (stopMinutes[bestIndex] - preferredMinutes).abs(),
            driver: driver,
            verification: record,
            availableSeats: minSeats,
          );

          meetPointMatches.add(
            RideMatchItem(
              matchTier: 'smart_meet_point',
              route: route,
              driver: driver,
              documents: TrustProfileHelper.buildDocumentBadges(driver, record),
              boardingStop: stopNames[bestIndex],
              dropStop: to,
              pickupTimeLabel: RideCatalog.formatMinutes(
                stopMinutes[bestIndex],
              ),
              pickupMinutes: stopMinutes[bestIndex],
              distanceKm: roundedDist,
              estimatedFareInr: RideCatalog.fareEstimate(
                roundedDist,
                route.vehicleType,
              ),
              isRelaySeat: priorHoldEndedHere,
              relayNote: priorHoldEndedHere
                  ? 'Freed at ${stopNames[bestIndex]}'
                  : null,
              meetPointWalkKm: meetRoadKm,
              meetPointMinutes: meetMins,
              availableSeats: minSeats,
              driverIsWomen: driverIsWoman,
              startSegmentIndex: bestIndex,
              endSegmentIndex: dropIndex - 1,
              acceptanceProbability: estimate.probability,
              acceptanceLabel: estimate.label,
              acceptanceReason: estimate.reason,
            ),
          );
        }
      }
    }

    if (meetPointMatches.isNotEmpty) {
      meetPointMatches.sort(
        (a, b) => (a.meetPointWalkKm ?? 99).compareTo(b.meetPointWalkKm ?? 99),
      );
      return MatchSearchResult(
        tier: 'smart_meet_point',
        fromStop: from,
        toStop: to,
        directMatches: const [],
        meetPointMatches: meetPointMatches,
        waitlistCount: waitlistCount,
        hasWaitlistSuggestion: false,
        alreadyWaitlisted: alreadyWaitlisted,
        corridorTag: corridor,
      );
    }

    // Tier 3: Corridor Waitlist rescue.
    return MatchSearchResult(
      tier: 'corridor_waitlist',
      fromStop: from,
      toStop: to,
      directMatches: const [],
      meetPointMatches: const [],
      waitlistCount: waitlistCount,
      hasWaitlistSuggestion: true,
      alreadyWaitlisted: alreadyWaitlisted,
      corridorTag: corridor,
    );
  }

  /// Adds the user to a rare corridor's waitlist (idempotent per user+corridor)
  /// and returns the updated commuter count waiting on that corridor.
  Future<int> joinWaitlist(
    Session session,
    int userId,
    String fromStop,
    String toStop,
    int preferredMinutes,
  ) async {
    final corridor = RideCatalog.corridorTag(fromStop, toStop);

    return session.db.transaction((tx) async {
      final existing = await WaitlistEntry.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId) & t.corridorTag.equals(corridor),
        transaction: tx,
      );
      if (existing == null) {
        await WaitlistEntry.db.insertRow(
          session,
          WaitlistEntry(
            userId: userId,
            fromStop: fromStop.trim(),
            toStop: toStop.trim(),
            corridorTag: corridor,
            preferredMinutes: preferredMinutes,
            createdAt: DateTime.now().toUtc(),
          ),
          transaction: tx,
        );
      }

      return WaitlistEntry.db.count(
        session,
        where: (t) => t.corridorTag.equals(corridor),
        transaction: tx,
      );
    });
  }
}
