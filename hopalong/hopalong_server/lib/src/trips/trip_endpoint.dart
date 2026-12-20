import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../bookings/booking_endpoint.dart';
import '../generated/protocol.dart';
import '../rides/ride_catalog.dart';
import '../settlements/settlement_endpoint.dart';
import '../users/trust_profile_helper.dart';
import 'trip_crypto_helper.dart';

/// Endpoint for Phase 5: Rotating Pickup QR + GPS Check, Mutual Digital ID,
/// Live Corridor Tracker, Temp Chat, Masked Calling, SOS Alerts & Drop-Off.
class TripEndpoint extends Endpoint {
  static String _tripChannel(int tripId) => 'hopalong-trip-$tripId';
  static String _tripChatChannel(int tripId) => 'hopalong-trip-chat-$tripId';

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

  Future<TripSession> _requireParticipantTrip(
    Session session,
    int tripId,
    int userId, {
    Transaction? transaction,
    LockMode? lockMode,
  }) async {
    final trip = await TripSession.db.findById(
      session,
      tripId,
      transaction: transaction,
      lockMode: lockMode,
    );
    if (trip == null) {
      throw VerificationException(
        message: 'Trip not found.',
        code: 'trip_not_found',
      );
    }
    if (trip.driverUserId != userId && trip.riderUserId != userId) {
      throw VerificationException(
        message: 'You are not a participant in this trip.',
        code: 'not_participant',
      );
    }
    return trip;
  }

  /// Creates the initial `TripSession` for a confirmed `RideRequest` inside
  /// the caller's transaction (reusable from `BookingEndpoint.confirmDriverChoice`).
  static Future<TripSession> createTripForConfirmedRequest(
    Session session,
    RideRequest request, {
    Transaction? transaction,
  }) async {
    final existing = await TripSession.db.findFirstRow(
      session,
      where: (t) => t.requestId.equals(request.id!),
      transaction: transaction,
    );
    if (existing != null) return existing;

    final route = await OfferedRoute.db.findById(
      session,
      request.routeId,
      transaction: transaction,
    );
    final segments = await RouteSegment.db.find(
      session,
      where: (t) =>
          t.routeId.equals(request.routeId) &
          (t.sequenceIndex >= request.startSegmentIndex) &
          (t.sequenceIndex <= request.endSegmentIndex),
      orderBy: (t) => t.sequenceIndex,
      transaction: transaction,
    );

    final pickupCoord = RideCatalog.findStop(request.pickupStop);
    final baseLat = pickupCoord?.latitude ?? 17.5008;
    final baseLng = pickupCoord?.longitude ?? 78.4783;
    // Start driver ~380m north of pickup so demo shows out-of-range check first.
    final driverStartLat = TripCryptoHelper.offsetLatitude(baseLat, 380);
    final totalEta = segments.fold<int>(
      0,
      (sum, seg) => sum + seg.estimatedMinutes,
    );
    final vehicleType = route?.vehicleType ?? 'car';
    final now = DateTime.now().toUtc();

    return TripSession.db.insertRow(
      session,
      TripSession(
        requestId: request.id!,
        batchId: request.batchId,
        routeId: request.routeId,
        driverUserId: request.driverUserId,
        riderUserId: request.riderUserId,
        pickupStop: request.pickupStop,
        dropStop: request.dropStop,
        vehicleLabel: vehicleType == 'bike' ? 'Bike' : 'Car',
        vehiclePlateMasked: TripCryptoHelper.syntheticMaskedPlate(
          request.routeId,
          vehicleType,
        ),
        tripStatus: 'awaiting_pickup',
        pickupQrSecret: TripCryptoHelper.generateQrSecret(),
        currentStopIndex: 0,
        driverLat: driverStartLat,
        driverLng: baseLng,
        riderLat: baseLat,
        riderLng: baseLng,
        estimatedEtaMinutes: max(6, totalEta),
        maskedLineDisplay: TripCryptoHelper.demoProxyNumber,
        maskedLineActive: true,
        chatActive: true,
        gpsCheckPassed: false,
        createdAt: now,
        updatedAt: now,
      ),
      transaction: transaction,
    );
  }

  Future<List<RouteStop>> _buildCorridorStops(
    Session session,
    TripSession trip,
  ) async {
    final routeSegs = await RouteSegment.db.find(
      session,
      where: (t) => t.routeId.equals(trip.routeId),
      orderBy: (t) => t.sequenceIndex,
    );

    final orderedNames = <String>[];
    if (routeSegs.isNotEmpty) {
      orderedNames.add(routeSegs.first.fromStop);
      for (final seg in routeSegs) {
        orderedNames.add(seg.toStop);
      }
    }

    final pIdx = orderedNames.indexOf(trip.pickupStop);
    final dIdx = orderedNames.indexOf(trip.dropStop);
    final sliceNames = (pIdx >= 0 && dIdx > pIdx)
        ? orderedNames.sublist(pIdx, dIdx + 1)
        : [trip.pickupStop, trip.dropStop];

    final stops = <RouteStop>[];
    for (var i = 0; i < sliceNames.length; i++) {
      final name = sliceNames[i];
      final found = RideCatalog.findStop(name);
      stops.add(
        RouteStop(
          name: name,
          latitude: found?.latitude ?? trip.riderLat,
          longitude: found?.longitude ?? trip.riderLng,
          sequenceIndex: i,
        ),
      );
    }
    return stops;
  }

  Future<TripSessionView> _buildTripView(
    Session session,
    TripSession trip,
  ) async {
    final users = await AppUser.db.find(
      session,
      where: (t) => t.id.inSet({trip.driverUserId, trip.riderUserId}),
    );
    final verifications = await VerificationRecord.db.find(
      session,
      where: (t) => t.userId.inSet({trip.driverUserId, trip.riderUserId}),
    );
    final byId = {for (final u in users) u.id!: u};
    final verById = {for (final v in verifications) v.userId: v};

    final driver = byId[trip.driverUserId]!;
    final rider = byId[trip.riderUserId]!;
    final driverDocs = TrustProfileHelper.buildDocumentBadges(
      driver,
      verById[driver.id!] ?? _emptyVerification(driver.id!),
    );
    final riderDocs = TrustProfileHelper.buildDocumentBadges(
      rider,
      verById[rider.id!] ?? _emptyVerification(rider.id!),
    );

    final corridorStops = await _buildCorridorStops(session, trip);
    final distanceMeters = TripCryptoHelper.pureDistanceMeters(
      lat1: trip.driverLat,
      lng1: trip.driverLng,
      lat2: trip.riderLat,
      lng2: trip.riderLng,
    );

    final chatCount = trip.chatActive
        ? await TripChatMessage.db.count(
            session,
            where: (t) => t.tripId.equals(trip.id!),
          )
        : 0;

    final activeAlert = await SafetyAlert.db.findFirstRow(
      session,
      where: (t) => t.tripId.equals(trip.id!) & t.status.equals('active'),
      orderBy: (t) => t.id.desc(),
    );

    return TripSessionView(
      tripId: trip.id!,
      requestId: trip.requestId,
      batchId: trip.batchId,
      routeId: trip.routeId,
      driverUserId: trip.driverUserId,
      riderUserId: trip.riderUserId,
      driverName: driver.name,
      driverInitials: driver.avatarInitials,
      driverOrgName: driver.orgName,
      driverReliabilityScore: driver.reliabilityScore,
      driverDocuments: driverDocs,
      riderName: rider.name,
      riderInitials: rider.avatarInitials,
      riderOrgName: rider.orgName,
      riderReliabilityScore: rider.reliabilityScore,
      riderDocuments: riderDocs,
      pickupStop: trip.pickupStop,
      dropStop: trip.dropStop,
      vehicleLabel: trip.vehicleLabel,
      vehiclePlateMasked: trip.vehiclePlateMasked,
      tripStatus: trip.tripStatus,
      currentStopIndex: trip.currentStopIndex,
      driverLat: trip.driverLat,
      driverLng: trip.driverLng,
      riderLat: trip.riderLat,
      riderLng: trip.riderLng,
      corridorStops: corridorStops,
      estimatedEtaMinutes: trip.estimatedEtaMinutes,
      distanceMeters: distanceMeters,
      isWithinPickupRange: distanceMeters <= TripCryptoHelper.pickupRangeMeters,
      maskedLineDisplay: trip.maskedLineDisplay,
      maskedLineActive: trip.maskedLineActive,
      chatActive: trip.chatActive,
      gpsCheckPassed: trip.gpsCheckPassed,
      chatMessageCount: chatCount,
      activeAlert: activeAlert,
      counterpartMaskedLineNote: trip.maskedLineActive
          ? 'Real phone numbers stay hidden.'
          : 'Masked line expired after drop-off.',
      qrRevoked: (trip.pickupQrSecret ?? '').isEmpty,
      pickupVerifiedAt: trip.pickupVerifiedAt,
      completedAt: trip.completedAt,
    );
  }

  Future<TripSessionView> _broadcastTrip(
    Session session,
    int tripId,
  ) async {
    final trip = await TripSession.db.findById(session, tripId);
    if (trip == null) {
      throw VerificationException(
        message: 'Trip not found.',
        code: 'trip_not_found',
      );
    }
    final view = await _buildTripView(session, trip);
    await session.messages.postMessage(_tripChannel(tripId), view);
    return view;
  }

  Future<void> _broadcastChat(Session session, int tripId) async {
    final trip = await TripSession.db.findById(session, tripId);
    if (trip == null) return;
    final messages = trip.chatActive
        ? await TripChatMessage.db.find(
            session,
            where: (t) => t.tripId.equals(tripId),
            orderBy: (t) => t.id,
          )
        : const <TripChatMessage>[];
    await session.messages.postMessage(
      _tripChatChannel(tripId),
      TripChatSnapshot(
        tripId: tripId,
        chatActive: trip.chatActive,
        messages: messages,
      ),
    );
  }

  /// Gets or creates a `TripSession` for any confirmed or completed request.
  Future<TripSessionView> getOrCreateTripForRequest(
    Session session,
    int requestId,
    int userId,
  ) async {
    final trip = await session.db.transaction((tx) async {
      final request = await RideRequest.db.findById(
        session,
        requestId,
        transaction: tx,
      );
      if (request == null ||
          (request.riderUserId != userId && request.driverUserId != userId)) {
        throw VerificationException(
          message: 'Booking not found for this user.',
          code: 'request_not_found',
        );
      }
      if (request.status != 'confirmed' && request.status != 'completed') {
        throw VerificationException(
          message: 'Confirm a ride before opening an active trip.',
          code: 'not_confirmed',
        );
      }
      return createTripForConfirmedRequest(session, request, transaction: tx);
    });

    return _buildTripView(session, trip);
  }

  /// Returns the client-safe `TripSessionView` for a participant.
  Future<TripSessionView> getTripView(
    Session session,
    int tripId,
    int userId,
  ) async {
    final trip = await _requireParticipantTrip(session, tripId, userId);
    return _buildTripView(session, trip);
  }

  /// Returns the current rotating 30-second pickup QR payload if awaiting pickup.
  Future<PickupQrView> getPickupQrToken(
    Session session,
    int tripId,
    int userId,
  ) async {
    final trip = await _requireParticipantTrip(session, tripId, userId);
    final secret = trip.pickupQrSecret ?? '';
    if (trip.tripStatus != 'awaiting_pickup' || secret.isEmpty) {
      return PickupQrView(
        tripId: trip.id!,
        qrPayload: '',
        shortCode: '',
        windowIndex: 0,
        secondsRemaining: 0,
        valid: false,
        note: 'Pickup QR expired',
      );
    }

    final windowIndex = TripCryptoHelper.currentWindowIndex();
    final secondsRemaining = TripCryptoHelper.secondsRemainingInWindow();
    final shortCode = TripCryptoHelper.deriveShortCode(
      secret: secret,
      tripId: trip.id!,
      windowIndex: windowIndex,
    );
    final payload = TripCryptoHelper.encodeQrPayload(
      tripId: trip.id!,
      windowIndex: windowIndex,
      shortCode: shortCode,
    );

    return PickupQrView(
      tripId: trip.id!,
      qrPayload: payload,
      shortCode: shortCode,
      windowIndex: windowIndex,
      secondsRemaining: secondsRemaining,
      valid: true,
      note: 'Refreshes every 30 seconds',
    );
  }

  /// Demo helper to move the driver location without paid map SDKs or GPS spoofing.
  /// Modes: `'near_pickup'` (~40 m), `'far_pickup'` (~420 m), `'advance_stop'`.
  Future<TripSessionView> updateDemoLocation(
    Session session,
    int tripId,
    int userId,
    String mode,
  ) async {
    final normalized = mode.trim().toLowerCase();
    final trip = await _requireParticipantTrip(session, tripId, userId);
    final corridorStops = await _buildCorridorStops(session, trip);
    final now = DateTime.now().toUtc();

    late TripSession updated;
    if (normalized == 'near_pickup') {
      final nearLat = TripCryptoHelper.offsetLatitude(trip.riderLat, 40);
      updated = await TripSession.db.updateRow(
        session,
        trip.copyWith(
          driverLat: nearLat,
          driverLng: trip.riderLng,
          updatedAt: now,
        ),
      );
    } else if (normalized == 'far_pickup') {
      final farLat = TripCryptoHelper.offsetLatitude(trip.riderLat, 420);
      updated = await TripSession.db.updateRow(
        session,
        trip.copyWith(
          driverLat: farLat,
          driverLng: trip.riderLng,
          updatedAt: now,
        ),
      );
    } else if (normalized == 'advance_stop') {
      final maxIndex = max(0, corridorStops.length - 1);
      final nextIndex = min(maxIndex, trip.currentStopIndex + 1);
      final nextStop = corridorStops[nextIndex];
      final remainingStops = maxIndex - nextIndex;
      final nextEta = remainingStops == 0 ? 1 : max(2, remainingStops * 6);
      updated = await TripSession.db.updateRow(
        session,
        trip.copyWith(
          currentStopIndex: nextIndex,
          driverLat: nextStop.latitude,
          driverLng: nextStop.longitude,
          estimatedEtaMinutes: nextEta,
          updatedAt: now,
        ),
      );
    } else {
      throw VerificationException(
        message: 'Unknown demo location mode.',
        code: 'invalid_mode',
      );
    }

    return _broadcastTrip(session, updated.id!);
  }

  /// Updates live real GPS coordinates for the driver or rider on this trip.
  /// Validates participant ownership and finite lat/lng ranges, recalculates
  /// nearest stop index and ETA, and broadcasts the live update.
  Future<TripSessionView> updateRealGpsLocation(
    Session session,
    int tripId,
    int userId,
    double lat,
    double lng,
    String role,
  ) async {
    if (!lat.isFinite || lat < -90.0 || lat > 90.0) {
      throw VerificationException(
        message: 'Invalid latitude coordinate.',
        code: 'invalid_lat',
      );
    }
    if (!lng.isFinite || lng < -180.0 || lng > 180.0) {
      throw VerificationException(
        message: 'Invalid longitude coordinate.',
        code: 'invalid_lng',
      );
    }

    final trip = await _requireParticipantTrip(session, tripId, userId);
    if (trip.tripStatus == 'completed' || trip.tripStatus == 'cancelled') {
      throw VerificationException(
        message: 'Trip is already closed.',
        code: 'trip_closed',
      );
    }

    final normalizedRole = role.trim().toLowerCase();
    final isDriverUpdate =
        normalizedRole == 'driver' ||
        (normalizedRole != 'rider' && userId == trip.driverUserId);

    final corridorStops = await _buildCorridorStops(session, trip);
    final dropCoord = corridorStops.isNotEmpty
        ? corridorStops.last
        : RideCatalog.findStop(trip.dropStop);

    var nextStopIndex = trip.currentStopIndex;
    var nextEta = trip.estimatedEtaMinutes;

    if (isDriverUpdate && corridorStops.isNotEmpty) {
      var bestIdx = 0;
      var bestMeters = 1 << 30;
      for (var i = 0; i < corridorStops.length; i++) {
        final s = corridorStops[i];
        final d = TripCryptoHelper.pureDistanceMeters(
          lat1: lat,
          lng1: lng,
          lat2: s.latitude,
          lng2: s.longitude,
        );
        if (d < bestMeters) {
          bestMeters = d;
          bestIdx = i;
        }
      }
      nextStopIndex = bestIdx;

      if (dropCoord != null) {
        final remKm =
            TripCryptoHelper.pureDistanceMeters(
              lat1: lat,
              lng1: lng,
              lat2: dropCoord.latitude,
              lng2: dropCoord.longitude,
            ) /
            1000.0;
        // ~32 km/h effective average including road factor
        nextEta = max(1, (remKm * RideCatalog.roadFactor * 1.85).round());
      }
    }

    final now = DateTime.now().toUtc();
    final updated = await TripSession.db.updateRow(
      session,
      isDriverUpdate
          ? trip.copyWith(
              driverLat: lat,
              driverLng: lng,
              currentStopIndex: nextStopIndex,
              estimatedEtaMinutes: nextEta,
              updatedAt: now,
            )
          : trip.copyWith(
              riderLat: lat,
              riderLng: lng,
              updatedAt: now,
            ),
    );

    return _broadcastTrip(session, updated.id!);
  }

  /// Validates the rotating pickup QR code AND pure <=150 m GPS proximity,
  /// then transitions the trip to `'in_ride'`.
  Future<TripSessionView> verifyPickupQrAndStartRide(
    Session session,
    int tripId,
    int driverUserId,
    String codeOrPayload,
  ) async {
    await session.db.transaction((tx) async {
      final trip = await TripSession.db.findById(
        session,
        tripId,
        lockMode: LockMode.forUpdate,
        transaction: tx,
      );
      if (trip == null || trip.driverUserId != driverUserId) {
        throw VerificationException(
          message: 'Trip not found for this driver.',
          code: 'not_driver',
        );
      }
      final secret = trip.pickupQrSecret ?? '';
      if (trip.tripStatus != 'awaiting_pickup' || secret.isEmpty) {
        throw VerificationException(
          message: 'Pickup QR is no longer valid for this trip.',
          code: 'qr_expired',
        );
      }

      final validCode = TripCryptoHelper.validateQrInput(
        secret: secret,
        tripId: trip.id!,
        codeOrPayload: codeOrPayload,
      );
      if (!validCode) {
        throw VerificationException(
          message: 'Invalid or expired pickup QR code. Ask rider to refresh.',
          code: 'invalid_qr',
        );
      }

      final distanceMeters = TripCryptoHelper.pureDistanceMeters(
        lat1: trip.driverLat,
        lng1: trip.driverLng,
        lat2: trip.riderLat,
        lng2: trip.riderLng,
      );
      if (distanceMeters > TripCryptoHelper.pickupRangeMeters) {
        throw VerificationException(
          message:
              'Too far from pickup ($distanceMeters m away). Move within ${TripCryptoHelper.pickupRangeMeters} m.',
          code: 'gps_out_of_range',
        );
      }

      final now = DateTime.now().toUtc();
      await TripSession.db.updateRow(
        session,
        trip.copyWith(
          tripStatus: 'in_ride',
          gpsCheckPassed: true,
          pickupVerifiedAt: now,
          startedAt: now,
          updatedAt: now,
        ),
        transaction: tx,
      );
    });

    return _broadcastTrip(session, tripId);
  }

  /// Returns ordered chat messages while `chatActive == true`.
  /// Strictly returns empty list once dropped off ("strangers again").
  Future<List<TripChatMessage>> getTripChatMessages(
    Session session,
    int tripId,
    int userId,
  ) async {
    final trip = await _requireParticipantTrip(session, tripId, userId);
    if (!trip.chatActive) {
      return const [];
    }
    return TripChatMessage.db.find(
      session,
      where: (t) => t.tripId.equals(tripId),
      orderBy: (t) => t.id,
    );
  }

  /// Sends a temporary in-trip chat message while the trip is active.
  Future<TripChatMessage> sendTripChatMessage(
    Session session,
    int tripId,
    int senderUserId,
    String body,
  ) async {
    final trip = await _requireParticipantTrip(session, tripId, senderUserId);
    if (!trip.chatActive ||
        (trip.tripStatus != 'awaiting_pickup' &&
            trip.tripStatus != 'in_ride')) {
      throw VerificationException(
        message: 'Chat closed after drop-off.',
        code: 'chat_closed',
      );
    }

    final trimmed = body.trim();
    if (trimmed.isEmpty) {
      throw VerificationException(
        message: 'Type a message first.',
        code: 'empty_message',
      );
    }
    final safeBody = trimmed.length > 400 ? trimmed.substring(0, 400) : trimmed;
    final senderRole = senderUserId == trip.driverUserId ? 'driver' : 'rider';

    final msg = await TripChatMessage.db.insertRow(
      session,
      TripChatMessage(
        tripId: tripId,
        senderUserId: senderUserId,
        senderRole: senderRole,
        body: safeBody,
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await _broadcastChat(session, tripId);
    await _broadcastTrip(session, tripId);
    return msg;
  }

  /// Returns a simulated masked proxy call response while the trip is active.
  Future<MaskedCallResult> logMaskedCallAttempt(
    Session session,
    int tripId,
    int callerUserId,
  ) async {
    final trip = await _requireParticipantTrip(session, tripId, callerUserId);
    if (!trip.maskedLineActive ||
        (trip.tripStatus != 'awaiting_pickup' &&
            trip.tripStatus != 'in_ride')) {
      return MaskedCallResult(
        allowed: false,
        proxyNumber: '',
        disclaimer: TripCryptoHelper.maskedCallDisclaimer,
        message: 'Masked line expired after drop-off.',
      );
    }

    return MaskedCallResult(
      allowed: true,
      proxyNumber: trip.maskedLineDisplay,
      disclaimer: TripCryptoHelper.maskedCallDisclaimer,
      message: 'Connected via HopAlong demo proxy line.',
    );
  }

  /// Triggers a persisted `SafetyAlert` snapshot with Trusted Contact details
  /// and emergency helplines (`112`, `181`).
  Future<SosAlertResponse> triggerSosAlert(
    Session session,
    int tripId,
    int userId,
    String? note,
  ) async {
    final trip = await _requireParticipantTrip(session, tripId, userId);
    final caller = await AppUser.db.findById(session, userId);
    final corridorStops = await _buildCorridorStops(session, trip);
    final stopIdx = trip.currentStopIndex
        .clamp(0, max(0, corridorStops.length - 1))
        .toInt();
    final nearestStop = corridorStops.isNotEmpty
        ? corridorStops[stopIdx].name
        : trip.pickupStop;

    final contactName = caller != null && caller.emergencyContactName.isNotEmpty
        ? caller.emergencyContactName
        : null;
    final contactMasked = caller != null
        ? TripCryptoHelper.maskPhone(caller.emergencyContactPhone)
        : null;

    final alert = await SafetyAlert.db.insertRow(
      session,
      SafetyAlert(
        tripId: tripId,
        triggeredByUserId: userId,
        alertType: 'sos',
        lat: trip.driverLat,
        lng: trip.driverLng,
        nearestStop: nearestStop,
        trustedContactName: contactName,
        trustedContactMasked: contactMasked,
        note: note != null && note.trim().isNotEmpty ? note.trim() : null,
        status: 'active',
        createdAt: DateTime.now().toUtc(),
      ),
    );

    await _broadcastTrip(session, tripId);

    return SosAlertResponse(
      alert: alert,
      helplines: const [
        '112 — Emergency (Police / Fire / Ambulance)',
        '181 — 24×7 Women Helpline',
      ],
      message:
          'SOS alert logged (SMS/push dispatch is simulated in demo mode).',
    );
  }

  /// Marks an active `SafetyAlert` as `'resolved'`.
  Future<SafetyAlert> resolveSosAlert(
    Session session,
    int alertId,
    int userId,
  ) async {
    final alert = await SafetyAlert.db.findById(session, alertId);
    if (alert == null) {
      throw VerificationException(
        message: 'Alert not found.',
        code: 'alert_not_found',
      );
    }
    await _requireParticipantTrip(session, alert.tripId, userId);

    final updated = await SafetyAlert.db.updateRow(
      session,
      alert.copyWith(
        status: 'resolved',
        resolvedAt: DateTime.now().toUtc(),
      ),
    );
    await _broadcastTrip(session, alert.tripId);
    return updated;
  }

  /// Atomically completes drop-off with strict privacy auto-close ("strangers again"):
  /// 1. Validates `'in_ride'` status (blocks `'awaiting_pickup'`).
  /// 2. Marks trip `'completed'`, revokes `pickupQrSecret`, expires chat & masked line,
  ///    moves driver coords to `dropStop`.
  /// 3. Deletes all `TripChatMessage` rows (keeps `SafetyAlert` rows for audit).
  /// 4. Marks `RelaySeatHold` as `'completed'` & `RideRequest` as `'completed'`.
  /// 5. Broadcasts live trip, chat, funnel, and driver updates after commit.
  Future<TripSessionView> completeDropOff(
    Session session,
    int tripId,
    int actorUserId,
  ) async {
    late int batchId;
    late int driverUserId;

    await session.db.transaction((tx) async {
      final trip = await _requireParticipantTrip(
        session,
        tripId,
        actorUserId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (trip.tripStatus == 'awaiting_pickup') {
        throw VerificationException(
          message: 'Verify pickup QR first before completing drop-off.',
          code: 'pickup_not_verified',
        );
      }
      if (trip.tripStatus == 'completed') {
        batchId = trip.batchId;
        driverUserId = trip.driverUserId;
        return;
      }
      if (trip.tripStatus == 'cancelled') {
        throw VerificationException(
          message: 'Cancelled trips cannot be completed.',
          code: 'trip_cancelled',
        );
      }

      batchId = trip.batchId;
      driverUserId = trip.driverUserId;

      final dropCoord = RideCatalog.findStop(trip.dropStop);
      final now = DateTime.now().toUtc();

      final request = await RideRequest.db.findById(
        session,
        trip.requestId,
        transaction: tx,
      );

      final corridorCount = request != null
          ? (request.endSegmentIndex - request.startSegmentIndex + 1)
          : trip.currentStopIndex;

      final completedTrip = await TripSession.db.updateRow(
        session,
        trip.copyWith(
          tripStatus: 'completed',
          completedAt: now,
          estimatedEtaMinutes: 0,
          chatActive: false,
          maskedLineActive: false,
          pickupQrSecret: '',
          currentStopIndex: max(trip.currentStopIndex, corridorCount),
          driverLat: dropCoord?.latitude ?? trip.driverLat,
          driverLng: dropCoord?.longitude ?? trip.driverLng,
          updatedAt: now,
        ),
        transaction: tx,
      );

      // Delete temporary chat messages (strangers again data minimization).
      await TripChatMessage.db.deleteWhere(
        session,
        where: (t) => t.tripId.equals(tripId),
        transaction: tx,
      );

      if (request != null) {
        await RideRequest.db.updateRow(
          session,
          request.copyWith(
            status: 'completed',
            updatedAt: now,
          ),
          transaction: tx,
        );

        if (request.relaySeatHoldId != null) {
          final hold = await RelaySeatHold.db.findById(
            session,
            request.relaySeatHoldId!,
            transaction: tx,
          );
          if (hold != null && hold.status == 'active') {
            await RelaySeatHold.db.updateRow(
              session,
              hold.copyWith(status: 'completed'),
              transaction: tx,
            );
          }
        }
      }

      // Create idempotent CostSplitSettlement + update habits & circle totals.
      await SettlementEndpoint.ensureSettlementAndHabitsForTrip(
        session,
        completedTrip,
        transaction: tx,
      );

      final batch = await RideRequestBatch.db.findById(
        session,
        batchId,
        transaction: tx,
      );
      if (batch != null) {
        await RideRequestBatch.db.updateRow(
          session,
          batch.copyWith(updatedAt: now),
          transaction: tx,
        );
      }
    });

    final view = await _broadcastTrip(session, tripId);
    await _broadcastChat(session, tripId);
    await BookingEndpoint.notifyBatchAndDriver(session, batchId, driverUserId);
    return view;
  }

  /// Streams live `TripSessionView` updates (yields fresh DB snapshot on subscribe).
  Stream<TripSessionView> watchTripUpdates(
    Session session,
    int tripId,
  ) async* {
    final stream = session.messages.createStream<TripSessionView>(
      _tripChannel(tripId),
    );
    final initial = await TripSession.db.findById(session, tripId);
    if (initial != null) {
      yield await _buildTripView(session, initial);
    }
    await for (final update in stream) {
      yield update;
    }
  }

  /// Streams live `TripChatSnapshot` updates (yields fresh DB snapshot on subscribe).
  Stream<TripChatSnapshot> watchTripChat(
    Session session,
    int tripId,
  ) async* {
    final stream = session.messages.createStream<TripChatSnapshot>(
      _tripChatChannel(tripId),
    );
    final initial = await TripSession.db.findById(session, tripId);
    if (initial != null) {
      final msgs = initial.chatActive
          ? await TripChatMessage.db.find(
              session,
              where: (t) => t.tripId.equals(tripId),
              orderBy: (t) => t.id,
            )
          : const <TripChatMessage>[];
      yield TripChatSnapshot(
        tripId: tripId,
        chatActive: initial.chatActive,
        messages: msgs,
      );
    }
    await for (final snap in stream) {
      yield snap;
    }
  }
}
