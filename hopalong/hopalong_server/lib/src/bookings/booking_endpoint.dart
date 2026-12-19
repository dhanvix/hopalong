import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../trips/trip_endpoint.dart';
import '../users/trust_profile_helper.dart';

/// Endpoint for Phase 4: Request Funnel, Live Streams, Atomic Seat Booking,
/// Demo Response Simulation, and Safe Cancellation.
class BookingEndpoint extends Endpoint {
  static String _funnelChannel(int batchId) => 'hopalong-funnel-$batchId';
  static String _driverChannel(int driverUserId) =>
      'hopalong-driver-$driverUserId';

  VerificationRecord _emptyVerification(int userId) => VerificationRecord(
    userId: userId,
    verificationMethod: 'none',
    phoneVerified: false,
    emailVerified: false,
    selfieVerified: false,
    aadhaarStatus: 'none',
    dlStatus: 'none',
    rcStatus: 'none',
    updatedAt: DateTime.now().toUtc(),
  );

  Future<FunnelUpdateView> _buildFunnelView(
    Session session,
    RideRequestBatch batch,
  ) async {
    final requests = await RideRequest.db.find(
      session,
      where: (t) => t.batchId.equals(batch.id!),
      orderBy: (t) => t.id,
    );

    if (requests.isEmpty) {
      return FunnelUpdateView(
        batch: batch,
        requests: const [],
        sentCount: 0,
        seenCount: 0,
        acceptedCount: 0,
        declinedCount: 0,
      );
    }

    final driverIds = requests.map((r) => r.driverUserId).toSet();
    final routeIds = requests.map((r) => r.routeId).toSet();

    final drivers = await AppUser.db.find(
      session,
      where: (t) => t.id.inSet(driverIds),
    );
    final verifications = await VerificationRecord.db.find(
      session,
      where: (t) => t.userId.inSet(driverIds),
    );
    final routes = await OfferedRoute.db.find(
      session,
      where: (t) => t.id.inSet(routeIds),
    );
    final activeHolds = await RelaySeatHold.db.find(
      session,
      where: (t) => t.routeId.inSet(routeIds) & t.status.notEquals('cancelled'),
    );

    final driverById = {for (final d in drivers) d.id!: d};
    final verificationByUserId = {for (final v in verifications) v.userId: v};
    final routeById = {for (final r in routes) r.id!: r};

    final items = <FunnelRequestItemView>[];
    var sentCount = 0;
    var seenCount = 0;
    var acceptedCount = 0;
    var declinedCount = 0;

    for (final req in requests) {
      switch (req.status) {
        case 'sent':
          sentCount++;
        case 'seen':
          seenCount++;
        case 'accepted':
        case 'confirmed':
        case 'completed':
          acceptedCount++;
        case 'declined':
          declinedCount++;
      }

      final driver = driverById[req.driverUserId];
      final route = routeById[req.routeId];
      if (driver == null || route == null) continue;

      final record =
          verificationByUserId[driver.id!] ?? _emptyVerification(driver.id!);
      final docs = TrustProfileHelper.buildDocumentBadges(driver, record);

      final holdsForRoute = activeHolds
          .where((h) => h.routeId == req.routeId)
          .toList();
      final priorHoldEnded =
          req.startSegmentIndex > 0 &&
          holdsForRoute.any(
            (h) => h.endSegmentIndex == req.startSegmentIndex - 1,
          );
      final laterHoldStarts = holdsForRoute.any(
        (h) => h.startSegmentIndex == req.endSegmentIndex + 1,
      );
      final isRelay = priorHoldEnded || laterHoldStarts;
      String? relayNote;
      if (priorHoldEnded) {
        relayNote = 'Freed at ${req.pickupStop}';
      } else if (laterHoldStarts) {
        relayNote = 'Handover at ${req.dropStop}';
      }

      items.add(
        FunnelRequestItemView(
          request: req,
          driver: driver,
          vehicleType: route.vehicleType,
          documents: docs,
          isRelaySeat: isRelay,
          relayNote: relayNote,
        ),
      );
    }

    return FunnelUpdateView(
      batch: batch,
      requests: items,
      sentCount: sentCount,
      seenCount: seenCount,
      acceptedCount: acceptedCount,
      declinedCount: declinedCount,
    );
  }

  Future<DriverRequestsSnapshot> _buildDriverSnapshot(
    Session session,
    int driverUserId,
  ) async {
    const visibleStatuses = {'sent', 'seen', 'accepted', 'confirmed'};
    final requests = await RideRequest.db.find(
      session,
      where: (t) =>
          t.driverUserId.equals(driverUserId) & t.status.inSet(visibleStatuses),
      orderBy: (t) => t.id.desc(),
    );

    if (requests.isEmpty) {
      return DriverRequestsSnapshot(
        driverUserId: driverUserId,
        requests: const [],
      );
    }

    final riderIds = requests.map((r) => r.riderUserId).toSet();
    final routeIds = requests.map((r) => r.routeId).toSet();

    final riders = await AppUser.db.find(
      session,
      where: (t) => t.id.inSet(riderIds),
    );
    final verifications = await VerificationRecord.db.find(
      session,
      where: (t) => t.userId.inSet(riderIds),
    );
    final routes = await OfferedRoute.db.find(
      session,
      where: (t) => t.id.inSet(routeIds),
    );
    final activeHolds = await RelaySeatHold.db.find(
      session,
      where: (t) => t.routeId.inSet(routeIds) & t.status.notEquals('cancelled'),
    );

    final riderById = {for (final r in riders) r.id!: r};
    final verificationByUserId = {for (final v in verifications) v.userId: v};
    final routeById = {for (final r in routes) r.id!: r};

    final views = <DriverIncomingRequestView>[];
    for (final req in requests) {
      final rider = riderById[req.riderUserId];
      final route = routeById[req.routeId];
      if (rider == null || route == null) continue;

      final record =
          verificationByUserId[rider.id!] ?? _emptyVerification(rider.id!);
      final docs = TrustProfileHelper.buildDocumentBadges(rider, record);

      final holdsForRoute = activeHolds
          .where((h) => h.routeId == req.routeId)
          .toList();
      final priorHoldEnded =
          req.startSegmentIndex > 0 &&
          holdsForRoute.any(
            (h) => h.endSegmentIndex == req.startSegmentIndex - 1,
          );
      final relayNote = priorHoldEnded ? 'Relay from ${req.pickupStop}' : null;

      views.add(
        DriverIncomingRequestView(
          request: req,
          rider: rider,
          riderDocuments: docs,
          relayNote: relayNote,
          routeTitle: route.title,
          vehicleType: route.vehicleType,
        ),
      );
    }

    return DriverRequestsSnapshot(
      driverUserId: driverUserId,
      requests: views,
    );
  }

  Future<FunnelUpdateView> _broadcastBatch(
    Session session,
    int batchId,
  ) async {
    final batch = await RideRequestBatch.db.findById(session, batchId);
    if (batch == null) {
      throw VerificationException(
        message: 'Request batch not found.',
        code: 'batch_not_found',
      );
    }
    final view = await _buildFunnelView(session, batch);
    await session.messages.postMessage(_funnelChannel(batchId), view);
    return view;
  }

  Future<void> _broadcastDrivers(
    Session session,
    Iterable<int> driverUserIds,
  ) async {
    for (final driverId in driverUserIds.toSet()) {
      final snapshot = await _buildDriverSnapshot(session, driverId);
      await session.messages.postMessage(_driverChannel(driverId), snapshot);
    }
  }

  static Future<void> notifyBatchAndDriver(
    Session session,
    int batchId,
    int driverUserId,
  ) async {
    final endpoint = BookingEndpoint();
    await endpoint._broadcastBatch(session, batchId);
    await endpoint._broadcastDrivers(session, [driverUserId]);
  }

  /// Creates a `RideRequestBatch` and one `RideRequest` per target match,
  /// skipping duplicate active requests for the same rider+route.
  Future<FunnelUpdateView> createRideRequests(
    Session session,
    int riderUserId,
    String fromStop,
    String toStop,
    int preferredMinutes,
    List<RideRequestTargetInput> targets,
  ) async {
    if (targets.isEmpty) {
      throw VerificationException(
        message: 'Select at least one match to request a seat.',
        code: 'empty_targets',
      );
    }

    final affectedDrivers = <int>{};
    late int batchId;

    await session.db.transaction((tx) async {
      final rider = await AppUser.db.findById(
        session,
        riderUserId,
        transaction: tx,
      );
      if (rider == null) {
        throw VerificationException(
          message: 'Rider not found.',
          code: 'user_not_found',
        );
      }

      final now = DateTime.now().toUtc();
      final routeIds = targets.map((t) => t.routeId).toSet();
      final routes = await OfferedRoute.db.find(
        session,
        where: (t) => t.id.inSet(routeIds),
        transaction: tx,
      );
      final routeById = {for (final r in routes) r.id!: r};

      // Find any already-active requests for this rider on these routes.
      const activeStatuses = {'sent', 'seen', 'accepted', 'confirmed'};
      final existingActive = await RideRequest.db.find(
        session,
        where: (t) =>
            t.riderUserId.equals(riderUserId) &
            t.routeId.inSet(routeIds) &
            t.status.inSet(activeStatuses),
        transaction: tx,
      );
      final existingRouteIds = existingActive.map((r) => r.routeId).toSet();

      // Reuse latest open batch if one already exists for this rider.
      var batch = await RideRequestBatch.db.findFirstRow(
        session,
        where: (t) =>
            t.riderUserId.equals(riderUserId) & t.status.equals('open'),
        orderBy: (t) => t.id.desc(),
        transaction: tx,
      );

      if (batch == null) {
        batch = await RideRequestBatch.db.insertRow(
          session,
          RideRequestBatch(
            riderUserId: riderUserId,
            fromStop: fromStop.trim(),
            toStop: toStop.trim(),
            preferredMinutes: preferredMinutes,
            status: 'open',
            createdAt: now,
            updatedAt: now,
          ),
          transaction: tx,
        );
      } else {
        batch = await RideRequestBatch.db.updateRow(
          session,
          batch.copyWith(
            fromStop: fromStop.trim(),
            toStop: toStop.trim(),
            preferredMinutes: preferredMinutes,
            updatedAt: now,
          ),
          transaction: tx,
        );
      }
      batchId = batch.id!;

      final toInsert = <RideRequest>[];
      final insertedRouteIds = <int>{};
      for (final target in targets) {
        final route = routeById[target.routeId];
        if (route == null || route.driverUserId == riderUserId) continue;
        if (existingRouteIds.contains(target.routeId) ||
            insertedRouteIds.contains(target.routeId)) {
          continue;
        }
        insertedRouteIds.add(target.routeId);
        affectedDrivers.add(route.driverUserId);

        toInsert.add(
          RideRequest(
            batchId: batchId,
            routeId: target.routeId,
            driverUserId: route.driverUserId,
            riderUserId: riderUserId,
            matchTier: target.matchTier,
            pickupStop: target.pickupStop,
            dropStop: target.dropStop,
            startSegmentIndex: target.startSegmentIndex,
            endSegmentIndex: target.endSegmentIndex,
            pickupTimeLabel: target.pickupTimeLabel,
            estimatedFare: target.estimatedFare,
            meetPointNote: target.meetPointNote,
            acceptanceProbability: target.acceptanceProbability.clamp(25, 95),
            acceptanceLabel: target.acceptanceLabel,
            acceptanceReason: target.acceptanceReason,
            status: 'sent',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      if (toInsert.isNotEmpty) {
        await RideRequest.db.insert(session, toInsert, transaction: tx);
      }
    });

    final view = await _broadcastBatch(session, batchId);
    await _broadcastDrivers(session, affectedDrivers);
    return view;
  }

  /// Returns the latest `'open'` or `'confirmed'` `FunnelUpdateView` for a rider.
  Future<FunnelUpdateView?> getActiveRiderFunnel(
    Session session,
    int riderUserId,
  ) async {
    final batch = await RideRequestBatch.db.findFirstRow(
      session,
      where: (t) =>
          t.riderUserId.equals(riderUserId) &
          t.status.inSet(const {'open', 'confirmed'}),
      orderBy: (t) => t.id.desc(),
    );
    if (batch == null) return null;
    return _buildFunnelView(session, batch);
  }

  /// Returns incoming requests (`sent`, `seen`, `accepted`, `confirmed`) for a driver.
  Future<List<DriverIncomingRequestView>> getDriverIncomingRequests(
    Session session,
    int driverUserId,
  ) async {
    final snapshot = await _buildDriverSnapshot(session, driverUserId);
    return snapshot.requests;
  }

  /// Transitions a request from `'sent'` to `'seen'` and broadcasts live updates.
  Future<RideRequest> markRequestSeen(
    Session session,
    int requestId,
    int driverUserId,
  ) async {
    final updated = await session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        transaction: tx,
      );
      if (request == null || request.driverUserId != driverUserId) {
        throw VerificationException(
          message: 'Request not found for this driver.',
          code: 'request_not_found',
        );
      }
      if (request.status != 'sent') {
        return request;
      }
      return RideRequest.db.updateRow(
        session,
        request.copyWith(
          status: 'seen',
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    await _broadcastBatch(session, updated.batchId);
    await _broadcastDrivers(session, [driverUserId]);
    return updated;
  }

  /// Driver responds with `'accept'` or `'decline'` to an incoming request.
  Future<RideRequest> respondToRideRequest(
    Session session,
    int requestId,
    int driverUserId,
    String action,
    String? note,
  ) async {
    final normalized = action.trim().toLowerCase();
    if (normalized != 'accept' && normalized != 'decline') {
      throw VerificationException(
        message: 'Action must be "accept" or "decline".',
        code: 'invalid_action',
      );
    }

    final updated = await session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        transaction: tx,
      );
      if (request == null || request.driverUserId != driverUserId) {
        throw VerificationException(
          message: 'Request not found for this driver.',
          code: 'request_not_found',
        );
      }
      if (request.status == 'confirmed' ||
          request.status == 'auto_released' ||
          request.status == 'cancelled') {
        throw VerificationException(
          message: 'This request can no longer be updated.',
          code: 'invalid_transition',
        );
      }

      if (normalized == 'accept') {
        final segments = await RouteSegment.db.find(
          session,
          where: (t) =>
              t.routeId.equals(request.routeId) &
              (t.sequenceIndex >= request.startSegmentIndex) &
              (t.sequenceIndex <= request.endSegmentIndex),
          transaction: tx,
        );
        if (segments.isEmpty || segments.any((s) => s.availableSeats < 1)) {
          throw VerificationException(
            message: 'No open seat left on those segments.',
            code: 'seat_taken',
          );
        }
      }

      return RideRequest.db.updateRow(
        session,
        request.copyWith(
          status: normalized == 'accept' ? 'accepted' : 'declined',
          driverNote: note != null && note.trim().isNotEmpty
              ? note.trim()
              : null,
          updatedAt: DateTime.now().toUtc(),
        ),
        transaction: tx,
      );
    });

    await _broadcastBatch(session, updated.batchId);
    await _broadcastDrivers(session, [driverUserId]);
    return updated;
  }

  /// Clearly labeled hackathon demo helper: steps open `'sent'` / `'seen'`
  /// requests in the batch to `'seen'` and `'accepted'`, leaving declined,
  /// confirmed, auto_released, and cancelled rows untouched.
  Future<FunnelUpdateView> simulateDemoResponses(
    Session session,
    int batchId,
  ) async {
    final affectedDrivers = <int>{};
    final now = DateTime.now().toUtc();

    final requests = await RideRequest.db.find(
      session,
      where: (t) => t.batchId.equals(batchId),
      orderBy: (t) => t.id,
    );

    final sentRequests = requests.where((r) => r.status == 'sent').toList();
    if (sentRequests.isNotEmpty) {
      for (final req in sentRequests) {
        await RideRequest.db.updateRow(
          session,
          req.copyWith(status: 'seen', updatedAt: now),
        );
        affectedDrivers.add(req.driverUserId);
      }
      await _broadcastBatch(session, batchId);
      await _broadcastDrivers(session, affectedDrivers);
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }

    final toAccept = await RideRequest.db.find(
      session,
      where: (t) =>
          t.batchId.equals(batchId) & t.status.inSet(const {'sent', 'seen'}),
      orderBy: (t) => t.id,
    );
    for (final req in toAccept) {
      final segs = await RouteSegment.db.find(
        session,
        where: (t) =>
            t.routeId.equals(req.routeId) &
            (t.sequenceIndex >= req.startSegmentIndex) &
            (t.sequenceIndex <= req.endSegmentIndex),
      );
      if (segs.isNotEmpty && segs.every((s) => s.availableSeats >= 1)) {
        await RideRequest.db.updateRow(
          session,
          req.copyWith(
            status: 'accepted',
            driverNote: 'Happy to share the ride.',
            updatedAt: DateTime.now().toUtc(),
          ),
        );
        affectedDrivers.add(req.driverUserId);
      }
    }

    final finalView = await _broadcastBatch(session, batchId);
    await _broadcastDrivers(session, affectedDrivers);
    return finalView;
  }

  /// Atomically confirms the rider's chosen accepted driver:
  /// 1. Validates ownership & `'accepted'` status.
  /// 2. Locks and checks `availableSeats >= 1` on ONLY `start..end` segments.
  /// 3. Decrements `availableSeats` by 1 on those segments only (preserving relay seats).
  /// 4. Creates an active `RelaySeatHold`.
  /// 5. Marks chosen request & batch `'confirmed'`.
  /// 6. Auto-releases all other non-terminal requests in the batch.
  Future<FunnelUpdateView> confirmDriverChoice(
    Session session,
    int riderUserId,
    int requestId,
  ) async {
    late int batchId;
    final affectedDrivers = <int>{};

    await session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (request == null || request.riderUserId != riderUserId) {
        throw VerificationException(
          message: 'Request not found for this rider.',
          code: 'request_not_found',
        );
      }
      if (request.status != 'accepted') {
        throw VerificationException(
          message: 'Only an accepted driver can be confirmed.',
          code: 'not_accepted',
        );
      }

      final segments = await RouteSegment.db.find(
        session,
        where: (t) =>
            t.routeId.equals(request.routeId) &
            (t.sequenceIndex >= request.startSegmentIndex) &
            (t.sequenceIndex <= request.endSegmentIndex),
        orderBy: (t) => t.sequenceIndex,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );

      final expectedCount =
          request.endSegmentIndex - request.startSegmentIndex + 1;
      if (segments.length != expectedCount ||
          segments.any((s) => s.availableSeats < 1)) {
        throw VerificationException(
          message: 'That seat was just taken — pick another accepted driver.',
          code: 'seat_taken',
        );
      }

      final rider = await AppUser.db.findById(
        session,
        riderUserId,
        transaction: tx,
      );
      final riderName = rider?.name ?? 'Rider';
      final now = DateTime.now().toUtc();

      // Decrement ONLY the booked segments so earlier/later remain open!
      for (final seg in segments) {
        await RouteSegment.db.updateRow(
          session,
          seg.copyWith(availableSeats: max(0, seg.availableSeats - 1)),
          transaction: tx,
        );
      }

      final hold = await RelaySeatHold.db.insertRow(
        session,
        RelaySeatHold(
          routeId: request.routeId,
          riderUserId: riderUserId,
          fromStop: request.pickupStop,
          toStop: request.dropStop,
          startSegmentIndex: request.startSegmentIndex,
          endSegmentIndex: request.endSegmentIndex,
          status: 'active',
          labelNote: '$riderName: ${request.pickupStop} → ${request.dropStop}',
        ),
        transaction: tx,
      );

      final confirmedRequest = await RideRequest.db.updateRow(
        session,
        request.copyWith(
          status: 'confirmed',
          relaySeatHoldId: hold.id,
          updatedAt: now,
        ),
        transaction: tx,
      );
      await TripEndpoint.createTripForConfirmedRequest(
        session,
        confirmedRequest,
        transaction: tx,
      );
      affectedDrivers.add(request.driverUserId);

      batchId = request.batchId;
      final batch = await RideRequestBatch.db.findById(
        session,
        batchId,
        transaction: tx,
      );
      if (batch != null) {
        await RideRequestBatch.db.updateRow(
          session,
          batch.copyWith(
            status: 'confirmed',
            confirmedRequestId: request.id,
            updatedAt: now,
          ),
          transaction: tx,
        );
      }

      // Auto-release all other non-terminal requests in this batch.
      final siblings = await RideRequest.db.find(
        session,
        where: (t) =>
            t.batchId.equals(batchId) &
            t.id.notEquals(requestId) &
            t.status.inSet(const {'sent', 'seen', 'accepted'}),
        transaction: tx,
      );
      for (final sibling in siblings) {
        await RideRequest.db.updateRow(
          session,
          sibling.copyWith(
            status: 'auto_released',
            updatedAt: now,
          ),
          transaction: tx,
        );
        affectedDrivers.add(sibling.driverUserId);
      }
    });

    final view = await _broadcastBatch(session, batchId);
    await _broadcastDrivers(session, affectedDrivers);
    return view;
  }

  /// Safely cancels a confirmed booking, cancels the `RelaySeatHold`, and
  /// restores `availableSeats` by 1 on ONLY the booked segments.
  Future<FunnelUpdateView> cancelConfirmedBooking(
    Session session,
    int userId,
    int requestId,
  ) async {
    late int batchId;
    final affectedDrivers = <int>{};

    await session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (request == null ||
          (request.riderUserId != userId && request.driverUserId != userId)) {
        throw VerificationException(
          message: 'Booking not found for this user.',
          code: 'request_not_found',
        );
      }
      if (request.status != 'confirmed') {
        throw VerificationException(
          message: 'Only confirmed bookings can be cancelled here.',
          code: 'not_confirmed',
        );
      }

      final now = DateTime.now().toUtc();
      final segments = await RouteSegment.db.find(
        session,
        where: (t) =>
            t.routeId.equals(request.routeId) &
            (t.sequenceIndex >= request.startSegmentIndex) &
            (t.sequenceIndex <= request.endSegmentIndex),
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

      if (request.relaySeatHoldId != null) {
        final hold = await RelaySeatHold.db.findById(
          session,
          request.relaySeatHoldId!,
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
        request.copyWith(
          status: 'cancelled',
          updatedAt: now,
        ),
        transaction: tx,
      );

      final linkedTrip = await TripSession.db.findFirstRow(
        session,
        where: (t) => t.requestId.equals(request.id!),
        transaction: tx,
      );
      if (linkedTrip != null) {
        await TripSession.db.updateRow(
          session,
          linkedTrip.copyWith(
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
          where: (t) => t.tripId.equals(linkedTrip.id!),
          transaction: tx,
        );
      }

      affectedDrivers.add(request.driverUserId);

      batchId = request.batchId;
      final batch = await RideRequestBatch.db.findById(
        session,
        batchId,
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
    });

    final view = await _broadcastBatch(session, batchId);
    await _broadcastDrivers(session, affectedDrivers);
    return view;
  }

  /// Streams live `FunnelUpdateView` updates for a rider's request batch.
  /// Always yields the latest DB state immediately on subscribe.
  Stream<FunnelUpdateView> watchFunnelUpdates(
    Session session,
    int batchId,
  ) async* {
    final stream = session.messages.createStream<FunnelUpdateView>(
      _funnelChannel(batchId),
    );

    final initialBatch = await RideRequestBatch.db.findById(session, batchId);
    if (initialBatch != null) {
      yield await _buildFunnelView(session, initialBatch);
    }

    await for (final update in stream) {
      yield update;
    }
  }

  /// Streams live incoming request updates for a driver.
  /// Always yields the latest DB state immediately on subscribe.
  Stream<DriverRequestsSnapshot> watchDriverRequests(
    Session session,
    int driverUserId,
  ) async* {
    final stream = session.messages.createStream<DriverRequestsSnapshot>(
      _driverChannel(driverUserId),
    );

    yield await _buildDriverSnapshot(session, driverUserId);

    await for (final snapshot in stream) {
      yield snapshot;
    }
  }
}
