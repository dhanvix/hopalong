import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../bookings/booking_endpoint.dart';
import '../generated/protocol.dart';
import '../rides/ride_catalog.dart';
import '../rides/ride_endpoint.dart';
import 'cost_split_helper.dart';
import 'demo_gateway_helper.dart';

/// Endpoint for Phase 6: Dynamic Car/Bike Cost Splitting, P2P UPI QR,
/// GPS Fare Disputes, and Late Driver Cancel + Backup Swap.
class SettlementEndpoint extends Endpoint {
  static double? _nextPassengerPreview({
    required String vehicleType,
    required double distanceKm,
    required int passengerCount,
    String bikeCategory = 'average',
  }) {
    if (vehicleType != 'car' || passengerCount >= 4) return null;
    return CostSplitHelper.calculateRideFare(
      vehicleType: vehicleType,
      distanceKm: distanceKm,
      passengerCount: passengerCount + 1,
      bikeCategory: bikeCategory,
    ).totalTripFarePerPassenger;
  }

  static Future<double> _computeTripDistanceKm(
    Session session,
    TripSession trip, {
    Transaction? transaction,
  }) async {
    final request = await RideRequest.db.findById(
      session,
      trip.requestId,
      transaction: transaction,
    );
    if (request != null) {
      final segs = await RouteSegment.db.find(
        session,
        where: (t) =>
            t.routeId.equals(request.routeId) &
            (t.sequenceIndex >= request.startSegmentIndex) &
            (t.sequenceIndex <= request.endSegmentIndex),
        transaction: transaction,
      );
      if (segs.isNotEmpty) {
        final sum = segs.fold<double>(0, (acc, s) => acc + s.distanceKm);
        if (sum > 0) return CostSplitHelper.round2(sum);
      }
    }
    return CostSplitHelper.round2(
      RideCatalog.roadDistanceKm(trip.pickupStop, trip.dropStop),
    );
  }

  /// Idempotent hook called when a trip completes drop-off (or lazily by
  /// `getOrCreateSettlement`). Creates `CostSplitSettlement` and updates
  /// `UserHabitProfile` + `CommunityCircle` totals once per `tripId`.
  static Future<CostSplitSettlement> ensureSettlementAndHabitsForTrip(
    Session session,
    TripSession trip, {
    Transaction? transaction,
  }) async {
    final existing = await CostSplitSettlement.db.findFirstRow(
      session,
      where: (t) => t.tripId.equals(trip.id!),
      transaction: transaction,
    );
    if (existing != null) return existing;

    final vehicleType = trip.vehicleLabel.toLowerCase() == 'bike'
        ? 'bike'
        : 'car';
    final distanceKm = await _computeTripDistanceKm(
      session,
      trip,
      transaction: transaction,
    );

    // Count overlapping active/completed holds on the same route (min 1, max 1 for bike, max 4 for car).
    final request = await RideRequest.db.findById(
      session,
      trip.requestId,
      transaction: transaction,
    );
    var passengerCount = 1;
    if (vehicleType == 'car' && request != null) {
      final holds = await RelaySeatHold.db.find(
        session,
        where: (t) =>
            t.routeId.equals(trip.routeId) &
            t.status.inSet(const {'active', 'completed', 'confirmed_seed'}),
        transaction: transaction,
      );
      final overlapping = holds.where(
        (h) =>
            h.startSegmentIndex <= request.endSegmentIndex &&
            h.endSegmentIndex >= request.startSegmentIndex,
      );
      final distinctRiders = overlapping.map((h) => h.riderUserId).toSet();
      passengerCount = max(1, min(4, distinctRiders.length));
    }

    final breakdown = CostSplitHelper.calculateRideFare(
      vehicleType: vehicleType,
      distanceKm: distanceKm,
      passengerCount: passengerCount,
    );
    final nextPreview = _nextPassengerPreview(
      vehicleType: breakdown.vehicleType,
      distanceKm: breakdown.distanceKm,
      passengerCount: breakdown.passengerCount,
    );
    final upiUri = CostSplitHelper.buildUpiPayUri(
      amountInr: breakdown.totalTripFarePerPassenger,
      note: 'HopAlong ${trip.pickupStop} to ${trip.dropStop}',
    );
    final now = DateTime.now().toUtc();

    final settlement = await CostSplitSettlement.db.insertRow(
      session,
      CostSplitSettlement(
        tripId: trip.id!,
        requestId: trip.requestId,
        driverUserId: trip.driverUserId,
        riderUserId: trip.riderUserId,
        vehicleType: breakdown.vehicleType,
        bikeCategory: breakdown.bikeCategory,
        distanceKm: breakdown.distanceKm,
        passengerCount: breakdown.passengerCount,
        totalPeople: breakdown.totalPeople,
        vehicleCostPerKm: breakdown.vehicleCostPerKm,
        baseCostPerKm: breakdown.baseCostPerKm,
        platformFeePerKm: breakdown.platformFeePerKm,
        totalPerPassengerPerKm: breakdown.totalPerPassengerPerKm,
        totalTripFarePerPassenger: breakdown.totalTripFarePerPassenger,
        totalPlatformFee: breakdown.totalPlatformFee,
        totalDriverPayout: breakdown.totalDriverPayout,
        nextPassengerPreviewFare: nextPreview,
        upiIdDemo: CostSplitHelper.demoUpiId,
        upiPayUri: upiUri,
        paymentStatus: 'pending',
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );

    // Idempotently update habits for both rider and driver.
    final dateKey = CostSplitHelper.istDateKey(now);
    final co2Saved = CostSplitHelper.estimateCo2SavedKg(distanceKm);
    for (final userId in {trip.riderUserId, trip.driverUserId}) {
      var habit = await UserHabitProfile.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: transaction,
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
          updatedAt: now,
        ),
        transaction: transaction,
      );
      if (habit.lastCompletedTripId == trip.id) continue;

      final nextRides = habit.totalCompletedRides + 1;
      int nextStreak;
      if (habit.lastRideDateKey == dateKey) {
        nextStreak = max(1, habit.currentWeekdayStreak);
      } else if (habit.lastRideDateKey != null &&
          CostSplitHelper.isNextWeekday(habit.lastRideDateKey!, dateKey)) {
        nextStreak = habit.currentWeekdayStreak + 1;
      } else {
        nextStreak = 1;
      }
      final longestStreak = max(habit.longestWeekdayStreak, nextStreak);
      final streakBonus = nextStreak > habit.currentWeekdayStreak ? 10 : 0;
      final nextPoints = habit.totalPoints + 25 + streakBonus;
      final nextCo2 = CostSplitHelper.round2(
        habit.estimatedCo2SavedKg + co2Saved,
      );
      final nextBadges = CostSplitHelper.computeBadgesCsv(
        existingCsv: habit.badgesCsv,
        totalRides: nextRides,
        currentStreak: nextStreak,
      );

      await UserHabitProfile.db.updateRow(
        session,
        habit.copyWith(
          currentWeekdayStreak: nextStreak,
          longestWeekdayStreak: longestStreak,
          totalCompletedRides: nextRides,
          totalPoints: nextPoints,
          estimatedCo2SavedKg: nextCo2,
          badgesCsv: nextBadges,
          lastCompletedTripId: trip.id,
          lastRideDateKey: dateKey,
          repeatRouteLabel: '${trip.pickupStop} → ${trip.dropStop}',
          repeatTimeLabel: request?.pickupTimeLabel ?? '08:30',
          updatedAt: now,
        ),
        transaction: transaction,
      );

      // Update linked circle totals.
      final membership = await CircleMembership.db.findFirstRow(
        session,
        where: (t) => t.userId.equals(userId),
        transaction: transaction,
      );
      if (membership != null) {
        final circle = await CommunityCircle.db.findById(
          session,
          membership.circleId,
          transaction: transaction,
        );
        if (circle != null) {
          await CommunityCircle.db.updateRow(
            session,
            circle.copyWith(
              totalRides: circle.totalRides + 1,
              estimatedCo2SavedKg: CostSplitHelper.round2(
                circle.estimatedCo2SavedKg + co2Saved,
              ),
            ),
            transaction: transaction,
          );
        }
      }
    }

    return settlement;
  }

  Future<CostSplitView> _buildView(
    Session session,
    CostSplitSettlement settlement,
  ) async {
    final users = await AppUser.db.find(
      session,
      where: (t) =>
          t.id.inSet({settlement.driverUserId, settlement.riderUserId}),
    );
    final byId = {for (final u in users) u.id!: u};
    final trip = await TripSession.db.findById(session, settlement.tripId);
    final dispute = await FareDispute.db.findFirstRow(
      session,
      where: (t) => t.settlementId.equals(settlement.id!),
      orderBy: (t) => t.id.desc(),
    );

    final routeLabel = trip != null
        ? '${trip.pickupStop} → ${trip.dropStop}'
        : '${settlement.distanceKm} km trip';
    final formulaExplanation =
        '₹${settlement.vehicleCostPerKm.toStringAsFixed(2)}/km ÷ ${settlement.totalPeople} people + 10% platform fee. Driver never pays.';

    return CostSplitView(
      settlement: settlement,
      driverName: byId[settlement.driverUserId]?.name ?? 'Driver',
      riderName: byId[settlement.riderUserId]?.name ?? 'Rider',
      routeLabel: routeLabel,
      formulaExplanation: formulaExplanation,
      latestDispute: dispute,
    );
  }

  /// Gets or creates the `CostSplitSettlement` view for a completed trip.
  Future<CostSplitView> getOrCreateSettlement(
    Session session,
    int tripId,
    int userId,
  ) async {
    final settlement = await session.db.transaction((tx) async {
      final trip = await TripSession.db.findById(
        session,
        tripId,
        transaction: tx,
      );
      if (trip == null ||
          (trip.driverUserId != userId && trip.riderUserId != userId)) {
        throw VerificationException(
          message: 'Trip not found for this user.',
          code: 'trip_not_found',
        );
      }
      return ensureSettlementAndHabitsForTrip(
        session,
        trip,
        transaction: tx,
      );
    });
    return _buildView(session, settlement);
  }

  /// Hackathon demo helper: simulates another passenger joining a **car** trip
  /// so judges watch everyone's fare drop dynamically (1→2→3→4 passengers).
  /// Strictly rejects bikes (max 1 passenger + 1 rider).
  Future<CostSplitView> simulateAddPassenger(
    Session session,
    int settlementId,
    int userId,
  ) async {
    final settlement = await CostSplitSettlement.db.findById(
      session,
      settlementId,
    );
    if (settlement == null ||
        (settlement.driverUserId != userId &&
            settlement.riderUserId != userId)) {
      throw VerificationException(
        message: 'Settlement not found for this user.',
        code: 'settlement_not_found',
      );
    }
    if (settlement.vehicleType == 'bike') {
      throw VerificationException(
        message: 'Bikes support a maximum of 1 passenger + 1 rider.',
        code: 'bike_seat_limit',
      );
    }
    if (settlement.passengerCount >= 4) {
      throw VerificationException(
        message: 'Car is already at max 4 paying passengers.',
        code: 'car_seat_limit',
      );
    }

    final nextPassengers = settlement.passengerCount + 1;
    final breakdown = CostSplitHelper.calculateRideFare(
      vehicleType: settlement.vehicleType,
      distanceKm: settlement.distanceKm,
      passengerCount: nextPassengers,
    );
    final trip = await TripSession.db.findById(session, settlement.tripId);
    final note = trip != null
        ? 'HopAlong ${trip.pickupStop} to ${trip.dropStop}'
        : 'HopAlong Ride Share';

    final updated = await CostSplitSettlement.db.updateRow(
      session,
      settlement.copyWith(
        passengerCount: breakdown.passengerCount,
        totalPeople: breakdown.totalPeople,
        baseCostPerKm: breakdown.baseCostPerKm,
        platformFeePerKm: breakdown.platformFeePerKm,
        totalPerPassengerPerKm: breakdown.totalPerPassengerPerKm,
        totalTripFarePerPassenger: breakdown.totalTripFarePerPassenger,
        totalPlatformFee: breakdown.totalPlatformFee,
        totalDriverPayout: breakdown.totalDriverPayout,
        nextPassengerPreviewFare: _nextPassengerPreview(
          vehicleType: breakdown.vehicleType,
          distanceKm: breakdown.distanceKm,
          passengerCount: breakdown.passengerCount,
        ),
        upiPayUri: CostSplitHelper.buildUpiPayUri(
          amountInr: breakdown.totalTripFarePerPassenger,
          note: note,
        ),
        // Clear any stale demo checkout order when the fare changes.
        gatewayOrderId: null,
        gatewayPaymentId: null,
        gatewayStatus: null,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
    return _buildView(session, updated);
  }

  /// Rider marks their share as paid with an optional sanitized 4-digit ref ID.
  Future<CostSplitView> markSettlementPaid(
    Session session,
    int settlementId,
    int riderUserId,
    String? refLast4,
  ) async {
    final settlement = await CostSplitSettlement.db.findById(
      session,
      settlementId,
    );
    if (settlement == null || settlement.riderUserId != riderUserId) {
      throw VerificationException(
        message: 'Only the rider can mark this fare paid.',
        code: 'not_rider',
      );
    }

    String? safeRef;
    if (refLast4 != null && refLast4.trim().isNotEmpty) {
      final digits = refLast4.replaceAll(RegExp(r'[^0-9]'), '');
      if (digits.isNotEmpty) {
        safeRef = digits.length <= 4
            ? digits
            : digits.substring(digits.length - 4);
      }
    }

    final now = DateTime.now().toUtc();
    final updated = await CostSplitSettlement.db.updateRow(
      session,
      settlement.copyWith(
        paymentStatus: 'marked_paid',
        paymentMethod: 'upi_manual',
        upiRefLast4: safeRef ?? settlement.upiRefLast4,
        markedPaidAt: now,
        updatedAt: now,
      ),
    );
    return _buildView(session, updated);
  }

  /// Creates a server-side Demo Checkout order (`order_demo_...`) with
  /// `amountPaise` strictly computed from the DB `totalTripFarePerPassenger`.
  Future<DemoCheckoutOrderView> createDemoCheckoutOrder(
    Session session,
    int settlementId,
    int riderUserId,
  ) async {
    final settlement = await CostSplitSettlement.db.findById(
      session,
      settlementId,
    );
    if (settlement == null || settlement.riderUserId != riderUserId) {
      throw VerificationException(
        message: 'Only the rider can start checkout for this fare.',
        code: 'not_rider',
      );
    }
    if (settlement.paymentStatus == 'confirmed') {
      throw VerificationException(
        message: 'This fare is already paid and verified.',
        code: 'already_paid',
      );
    }

    final amountPaise = (settlement.totalTripFarePerPassenger * 100).round();
    final orderId = DemoGatewayHelper.generateOrderId(settlement.id!);
    final secret = DemoGatewayHelper.resolveSecret(session);
    final previewSig = DemoGatewayHelper.computeSignature(
      orderId: orderId,
      paymentId: 'pending',
      secret: secret,
    );

    await CostSplitSettlement.db.updateRow(
      session,
      settlement.copyWith(
        paymentMethod: 'in_app_demo',
        gatewayOrderId: orderId,
        gatewayPaymentId: null,
        gatewayStatus: 'created',
        updatedAt: DateTime.now().toUtc(),
      ),
    );

    return DemoCheckoutOrderView(
      orderId: orderId,
      amountPaise: amountPaise,
      currency: 'INR',
      tripId: settlement.tripId,
      settlementId: settlement.id!,
      demoSignatureHint: DemoGatewayHelper.signatureHint(previewSig),
    );
  }

  /// Completes and verifies a Demo Checkout payment using server-side
  /// HMAC-SHA256 signature verification over `'$orderId|$paymentId'`.
  /// Strictly rejects mismatched/tampered `orderId` values.
  Future<CostSplitView> completeAndVerifyDemoPayment(
    Session session,
    int settlementId,
    int riderUserId,
    String orderId,
    String methodLabel,
  ) async {
    final updated = await session.db.transaction((tx) async {
      final settlement = await CostSplitSettlement.db.findById(
        session,
        settlementId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (settlement == null || settlement.riderUserId != riderUserId) {
        throw VerificationException(
          message: 'Only the rider can complete this payment.',
          code: 'not_rider',
        );
      }

      final trimmedOrder = orderId.trim();
      if (trimmedOrder.isEmpty ||
          settlement.gatewayOrderId == null ||
          settlement.gatewayOrderId != trimmedOrder) {
        throw VerificationException(
          message: 'Order mismatch or tampered checkout ID. Please retry.',
          code: 'order_mismatch',
        );
      }

      final paymentId = DemoGatewayHelper.generatePaymentId(settlement.id!);
      final secret = DemoGatewayHelper.resolveSecret(session);
      final sig = DemoGatewayHelper.computeSignature(
        orderId: trimmedOrder,
        paymentId: paymentId,
        secret: secret,
      );
      final verified = DemoGatewayHelper.verifySignature(
        orderId: trimmedOrder,
        paymentId: paymentId,
        signature: sig,
        secret: secret,
      );
      if (!verified) {
        throw VerificationException(
          message: 'Payment signature verification failed.',
          code: 'invalid_signature',
        );
      }

      final now = DateTime.now().toUtc();
      return CostSplitSettlement.db.updateRow(
        session,
        settlement.copyWith(
          paymentMethod: 'in_app_demo',
          paymentStatus: 'confirmed',
          gatewayPaymentId: paymentId,
          gatewayStatus: 'paid_verified',
          markedPaidAt: now,
          confirmedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return _buildView(session, updated);
  }

  /// Driver confirms receiving the rider's P2P UPI transfer.
  Future<CostSplitView> confirmSettlementReceived(
    Session session,
    int settlementId,
    int driverUserId,
  ) async {
    final settlement = await CostSplitSettlement.db.findById(
      session,
      settlementId,
    );
    if (settlement == null || settlement.driverUserId != driverUserId) {
      throw VerificationException(
        message: 'Only the driver can confirm payment received.',
        code: 'not_driver',
      );
    }

    final now = DateTime.now().toUtc();
    final updated = await CostSplitSettlement.db.updateRow(
      session,
      settlement.copyWith(
        paymentStatus: 'confirmed',
        confirmedAt: now,
        updatedAt: now,
      ),
    );
    return _buildView(session, updated);
  }

  /// Raises a GPS distance dispute on a settlement.
  Future<CostSplitView> raiseFareDispute(
    Session session,
    int settlementId,
    int userId,
    String reason,
    double? claimedDistanceKm,
  ) async {
    final updated = await session.db.transaction((tx) async {
      final settlement = await CostSplitSettlement.db.findById(
        session,
        settlementId,
        transaction: tx,
      );
      if (settlement == null ||
          (settlement.riderUserId != userId &&
              settlement.driverUserId != userId)) {
        throw VerificationException(
          message: 'Settlement not found for this user.',
          code: 'settlement_not_found',
        );
      }

      final trip = await TripSession.db.findById(
        session,
        settlement.tripId,
        transaction: tx,
      );
      final actualKm =
          (claimedDistanceKm != null &&
              claimedDistanceKm.isFinite &&
              claimedDistanceKm > 0)
          ? CostSplitHelper.round2(claimedDistanceKm)
          : settlement.distanceKm;
      final now = DateTime.now().toUtc();

      await FareDispute.db.insertRow(
        session,
        FareDispute(
          settlementId: settlement.id!,
          tripId: settlement.tripId,
          raisedByUserId: userId,
          reason: reason.trim().isEmpty
              ? 'GPS distance mismatch'
              : reason.trim(),
          plannedDistanceKm: settlement.distanceKm,
          actualDistanceKm: actualKm,
          gpsCheckPassed: trip?.gpsCheckPassed ?? false,
          status: 'open',
          createdAt: now,
        ),
        transaction: tx,
      );

      return CostSplitSettlement.db.updateRow(
        session,
        settlement.copyWith(
          paymentStatus: 'disputed',
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return _buildView(session, updated);
  }

  /// Resolves an open `FareDispute` with `'adjust'` or `'no_change'`.
  Future<CostSplitView> resolveFareDispute(
    Session session,
    int disputeId,
    int userId,
    String outcome,
    String? note,
  ) async {
    final normalized = outcome.trim().toLowerCase();
    if (normalized != 'adjust' && normalized != 'no_change') {
      throw VerificationException(
        message: 'Outcome must be "adjust" or "no_change".',
        code: 'invalid_outcome',
      );
    }

    final updatedSettlement = await session.db.transaction((tx) async {
      final dispute = await FareDispute.db.findById(
        session,
        disputeId,
        transaction: tx,
      );
      if (dispute == null) {
        throw VerificationException(
          message: 'Dispute not found.',
          code: 'dispute_not_found',
        );
      }

      final settlement = await CostSplitSettlement.db.findById(
        session,
        dispute.settlementId,
        transaction: tx,
      );
      if (settlement == null ||
          (settlement.riderUserId != userId &&
              settlement.driverUserId != userId)) {
        throw VerificationException(
          message: 'Settlement not found for this user.',
          code: 'settlement_not_found',
        );
      }

      final now = DateTime.now().toUtc();
      if (normalized == 'adjust') {
        final breakdown = CostSplitHelper.calculateRideFare(
          vehicleType: settlement.vehicleType,
          distanceKm: dispute.actualDistanceKm,
          passengerCount: settlement.passengerCount,
          bikeCategory: settlement.bikeCategory ?? 'average',
        );
        final trip = await TripSession.db.findById(
          session,
          settlement.tripId,
          transaction: tx,
        );
        final upiNote = trip != null
            ? 'HopAlong ${trip.pickupStop} to ${trip.dropStop}'
            : 'HopAlong Ride Share';

        await FareDispute.db.updateRow(
          session,
          dispute.copyWith(
            status: 'resolved_adjusted',
            adjustedFare: breakdown.totalTripFarePerPassenger,
            resolutionNote: note?.trim().isNotEmpty == true
                ? note!.trim()
                : 'Fare adjusted using GPS distance.',
            resolvedAt: now,
          ),
          transaction: tx,
        );

        return CostSplitSettlement.db.updateRow(
          session,
          settlement.copyWith(
            distanceKm: breakdown.distanceKm,
            totalTripFarePerPassenger: breakdown.totalTripFarePerPassenger,
            totalPlatformFee: breakdown.totalPlatformFee,
            totalDriverPayout: breakdown.totalDriverPayout,
            nextPassengerPreviewFare: _nextPassengerPreview(
              vehicleType: breakdown.vehicleType,
              distanceKm: breakdown.distanceKm,
              passengerCount: breakdown.passengerCount,
              bikeCategory: breakdown.bikeCategory ?? 'average',
            ),
            upiPayUri: CostSplitHelper.buildUpiPayUri(
              amountInr: breakdown.totalTripFarePerPassenger,
              note: upiNote,
            ),
            paymentStatus: 'pending',
            updatedAt: now,
          ),
          transaction: tx,
        );
      }

      await FareDispute.db.updateRow(
        session,
        dispute.copyWith(
          status: 'resolved_no_change',
          resolutionNote: note?.trim().isNotEmpty == true
              ? note!.trim()
              : 'Planned distance confirmed — no adjustment needed.',
          resolvedAt: now,
        ),
        transaction: tx,
      );

      return CostSplitSettlement.db.updateRow(
        session,
        settlement.copyWith(
          paymentStatus: 'pending',
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return _buildView(session, updatedSettlement);
  }

  /// Transaction-safe late driver cancellation:
  /// cancels trip & request, revokes QR/chat/masked line, restores seat count,
  /// applies `-5` to driver `reliabilityScore`, records `DriverCancellationEvent`,
  /// and returns backup match options excluding the cancelled driver.
  Future<BackupSwapView> triggerLateDriverCancelAndBackup(
    Session session,
    int tripId,
    int actorUserId,
    String? reason,
  ) async {
    late DriverCancellationEvent event;
    late TripSession cancelledTrip;
    late RideRequest? linkedRequest;

    await session.db.transaction((tx) async {
      final trip = await TripSession.db.findById(
        session,
        tripId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (trip == null ||
          (trip.riderUserId != actorUserId &&
              trip.driverUserId != actorUserId)) {
        throw VerificationException(
          message: 'Trip not found for this user.',
          code: 'trip_not_found',
        );
      }

      final now = DateTime.now().toUtc();
      cancelledTrip = await TripSession.db.updateRow(
        session,
        trip.copyWith(
          tripStatus: 'cancelled',
          chatActive: false,
          maskedLineActive: false,
          pickupQrSecret: '',
          updatedAt: now,
        ),
        transaction: tx,
      );

      await TripChatMessage.db.deleteWhere(
        session,
        where: (t) => t.tripId.equals(trip.id!),
        transaction: tx,
      );

      linkedRequest = await RideRequest.db.findById(
        session,
        trip.requestId,
        transaction: tx,
      );
      if (linkedRequest != null) {
        final segments = await RouteSegment.db.find(
          session,
          where: (t) =>
              t.routeId.equals(linkedRequest!.routeId) &
              (t.sequenceIndex >= linkedRequest!.startSegmentIndex) &
              (t.sequenceIndex <= linkedRequest!.endSegmentIndex),
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        for (final seg in segments) {
          await RouteSegment.db.updateRow(
            session,
            seg.copyWith(
              availableSeats: min(seg.totalSeats, seg.availableSeats + 1),
            ),
            transaction: tx,
          );
        }

        if (linkedRequest!.relaySeatHoldId != null) {
          final hold = await RelaySeatHold.db.findById(
            session,
            linkedRequest!.relaySeatHoldId!,
            transaction: tx,
          );
          if (hold != null) {
            await RelaySeatHold.db.updateRow(
              session,
              hold.copyWith(status: 'cancelled'),
              transaction: tx,
            );
          }
        }

        await RideRequest.db.updateRow(
          session,
          linkedRequest!.copyWith(
            status: 'cancelled',
            updatedAt: now,
          ),
          transaction: tx,
        );

        final batch = await RideRequestBatch.db.findById(
          session,
          linkedRequest!.batchId,
          transaction: tx,
        );
        if (batch != null) {
          await RideRequestBatch.db.updateRow(
            session,
            batch.copyWith(
              status: 'cancelled',
              updatedAt: now,
            ),
            transaction: tx,
          );
        }
      }

      // Deduct -5 reliability from the cancelled driver (clamped 0..100).
      final driver = await AppUser.db.findById(
        session,
        trip.driverUserId,
        transaction: tx,
      );
      if (driver != null) {
        await AppUser.db.updateRow(
          session,
          driver.copyWith(
            reliabilityScore: max(0, driver.reliabilityScore - 5),
          ),
          transaction: tx,
        );
      }

      event = await DriverCancellationEvent.db.insertRow(
        session,
        DriverCancellationEvent(
          tripId: trip.id,
          requestId: trip.requestId,
          cancelledDriverId: trip.driverUserId,
          riderUserId: trip.riderUserId,
          reason: reason?.trim().isNotEmpty == true
              ? reason!.trim()
              : 'Driver cancelled close to pickup.',
          isLateCancel: true,
          reliabilityDelta: -5,
          backupStatus: 'none',
          createdAt: now,
        ),
        transaction: tx,
      );
    });

    await BookingEndpoint.notifyBatchAndDriver(
      session,
      cancelledTrip.batchId,
      cancelledTrip.driverUserId,
    );

    // Search backup options excluding the cancelled driver.
    final search = await RideEndpoint().findSmartMatches(
      session,
      cancelledTrip.riderUserId,
      cancelledTrip.pickupStop,
      cancelledTrip.dropStop,
      510,
      30,
      'any',
      false,
    );
    final combined = [
      ...search.directMatches,
      ...search.meetPointMatches,
    ].where((m) => m.driver.id != cancelledTrip.driverUserId).toList();

    final updatedEvent = await DriverCancellationEvent.db.updateRow(
      session,
      event.copyWith(
        backupStatus: combined.isNotEmpty ? 'offered' : 'waitlisted',
      ),
    );

    return BackupSwapView(
      event: updatedEvent,
      message: 'Driver cancelled late — reliability dipped (-5).',
      backupOptions: combined,
      waitlistFallbackNote: combined.isEmpty
          ? 'No instant backup seat found — join the corridor waitlist.'
          : 'Tap a backup driver to request an instant swap.',
    );
  }

  /// Creates a backup ride request (or waitlists) after a late cancellation.
  Future<DriverCancellationEvent> requestBackupMatch(
    Session session,
    int cancellationEventId,
    int riderUserId,
    int backupRouteId,
  ) async {
    final event = await DriverCancellationEvent.db.findById(
      session,
      cancellationEventId,
    );
    if (event == null || event.riderUserId != riderUserId) {
      throw VerificationException(
        message: 'Cancellation event not found.',
        code: 'event_not_found',
      );
    }

    final trip = event.tripId != null
        ? await TripSession.db.findById(session, event.tripId!)
        : null;
    final fromStop = trip?.pickupStop ?? 'Bowenpally';
    final toStop = trip?.dropStop ?? 'MRCET';

    final route = await OfferedRoute.db.findById(session, backupRouteId);
    final driver = route != null
        ? await AppUser.db.findById(session, route.driverUserId)
        : null;

    if (route != null && driver != null) {
      final segs = await RouteSegment.db.find(
        session,
        where: (t) => t.routeId.equals(route.id!),
        orderBy: (t) => t.sequenceIndex,
      );
      if (segs.isNotEmpty) {
        final dist = segs.fold<double>(0, (acc, s) => acc + s.distanceKm);
        final fare = RideCatalog.fareEstimate(dist, route.vehicleType);
        await BookingEndpoint().createRideRequests(
          session,
          riderUserId,
          fromStop,
          toStop,
          route.departureMinutes,
          [
            RideRequestTargetInput(
              routeId: route.id!,
              matchTier: 'direct_overlap',
              pickupStop: fromStop,
              dropStop: toStop,
              startSegmentIndex: 0,
              endSegmentIndex: segs.length - 1,
              pickupTimeLabel: route.departureTimeLabel,
              estimatedFare: fare,
              acceptanceProbability: 82,
              acceptanceLabel: 'High',
              acceptanceReason: 'Backup swap match',
            ),
          ],
        );
      }

      return DriverCancellationEvent.db.updateRow(
        session,
        event.copyWith(
          backupRouteId: route.id,
          backupDriverName: driver.name,
          backupStatus: 'requested',
        ),
      );
    }

    await RideEndpoint().joinWaitlist(
      session,
      riderUserId,
      fromStop,
      toStop,
      510,
    );
    return DriverCancellationEvent.db.updateRow(
      session,
      event.copyWith(backupStatus: 'waitlisted'),
    );
  }
}
