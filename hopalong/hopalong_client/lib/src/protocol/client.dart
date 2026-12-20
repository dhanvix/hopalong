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
import 'package:hopalong_client/src/protocol/bookings/driver_incoming_request_view.dart'
    as _ij3d7mkg;
import 'package:hopalong_client/src/protocol/bookings/driver_requests_snapshot.dart'
    as _i4vmqjf3;
import 'package:hopalong_client/src/protocol/bookings/funnel_update_view.dart'
    as _i19jionq;
import 'package:hopalong_client/src/protocol/bookings/ride_request.dart'
    as _ik4lyffg;
import 'package:hopalong_client/src/protocol/bookings/ride_request_target_input.dart'
    as _ii73xzzi;
import 'package:hopalong_client/src/protocol/community/circles_overview_view.dart'
    as _i2lv4ynl;
import 'package:hopalong_client/src/protocol/community/user_habit_profile.dart'
    as _ivcnqjg3;
import 'package:hopalong_client/src/protocol/greetings/greeting.dart'
    as _iju2bze7;
import 'package:hopalong_client/src/protocol/rides/driver_route_view.dart'
    as _in5z45h5;
import 'package:hopalong_client/src/protocol/rides/match_search_result.dart'
    as _iidcq2nu;
import 'package:hopalong_client/src/protocol/rides/morning_autopilot_view.dart'
    as _i3y8a6pa;
import 'package:hopalong_client/src/protocol/rides/recurring_ride_plan.dart'
    as _i7t9zpe8;
import 'package:hopalong_client/src/protocol/rides/route_stop.dart'
    as _icxlrkqn;
import 'package:hopalong_client/src/protocol/settlements/backup_swap_view.dart'
    as _iv925iyr;
import 'package:hopalong_client/src/protocol/settlements/cost_split_view.dart'
    as _i7sns8wg;
import 'package:hopalong_client/src/protocol/settlements/demo_checkout_order_view.dart'
    as _ig86ndhq;
import 'package:hopalong_client/src/protocol/settlements/driver_cancellation_event.dart'
    as _i8abua9u;
import 'package:hopalong_client/src/protocol/trips/masked_call_result.dart'
    as _iw9o1zt0;
import 'package:hopalong_client/src/protocol/trips/pickup_qr_view.dart'
    as _iicfjr56;
import 'package:hopalong_client/src/protocol/trips/safety_alert.dart'
    as _i8dne1la;
import 'package:hopalong_client/src/protocol/trips/sos_alert_response.dart'
    as _idlpv008;
import 'package:hopalong_client/src/protocol/trips/trip_chat_message.dart'
    as _ia4adgrl;
import 'package:hopalong_client/src/protocol/trips/trip_chat_snapshot.dart'
    as _i8ts207e;
import 'package:hopalong_client/src/protocol/trips/trip_session_view.dart'
    as _i3fwb5n7;
import 'package:hopalong_client/src/protocol/users/app_user.dart' as _i0969ntb;
import 'package:hopalong_client/src/protocol/users/otp_request_response.dart'
    as _imaqp80e;
import 'package:hopalong_client/src/protocol/users/user_trust_profile.dart'
    as _i169cspx;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Endpoint for Phase 4: Request Funnel, Live Streams, Atomic Seat Booking,
/// Demo Response Simulation, and Safe Cancellation.
/// {@category Endpoint}
class EndpointBooking extends _isc.EndpointRef {
  EndpointBooking(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'booking';

  /// Creates a `RideRequestBatch` and one `RideRequest` per target match,
  /// skipping duplicate active requests for the same rider+route.
  _ida.Future<_i19jionq.FunnelUpdateView> createRideRequests(
    int riderUserId,
    String fromStop,
    String toStop,
    int preferredMinutes,
    List<_ii73xzzi.RideRequestTargetInput> targets,
  ) => caller.callServerEndpoint<_i19jionq.FunnelUpdateView>(
    'booking',
    'createRideRequests',
    {
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'targets': targets,
    },
  );

  /// Returns the latest `'open'` or `'confirmed'` `FunnelUpdateView` for a rider.
  _ida.Future<_i19jionq.FunnelUpdateView?> getActiveRiderFunnel(
    int riderUserId,
  ) => caller.callServerEndpoint<_i19jionq.FunnelUpdateView?>(
    'booking',
    'getActiveRiderFunnel',
    {'riderUserId': riderUserId},
  );

  /// Returns incoming requests (`sent`, `seen`, `accepted`, `confirmed`) for a driver.
  _ida.Future<List<_ij3d7mkg.DriverIncomingRequestView>>
  getDriverIncomingRequests(int driverUserId) =>
      caller.callServerEndpoint<List<_ij3d7mkg.DriverIncomingRequestView>>(
        'booking',
        'getDriverIncomingRequests',
        {'driverUserId': driverUserId},
      );

  /// Transitions a request from `'sent'` to `'seen'` and broadcasts live updates.
  _ida.Future<_ik4lyffg.RideRequest> markRequestSeen(
    int requestId,
    int driverUserId,
  ) => caller.callServerEndpoint<_ik4lyffg.RideRequest>(
    'booking',
    'markRequestSeen',
    {
      'requestId': requestId,
      'driverUserId': driverUserId,
    },
  );

  /// Driver responds with `'accept'` or `'decline'` to an incoming request.
  _ida.Future<_ik4lyffg.RideRequest> respondToRideRequest(
    int requestId,
    int driverUserId,
    String action,
    String? note,
  ) => caller.callServerEndpoint<_ik4lyffg.RideRequest>(
    'booking',
    'respondToRideRequest',
    {
      'requestId': requestId,
      'driverUserId': driverUserId,
      'action': action,
      'note': note,
    },
  );

  /// Clearly labeled hackathon demo helper: steps open `'sent'` / `'seen'`
  /// requests in the batch to `'seen'` and `'accepted'`, leaving declined,
  /// confirmed, auto_released, and cancelled rows untouched.
  _ida.Future<_i19jionq.FunnelUpdateView> simulateDemoResponses(int batchId) =>
      caller.callServerEndpoint<_i19jionq.FunnelUpdateView>(
        'booking',
        'simulateDemoResponses',
        {'batchId': batchId},
      );

  /// Atomically confirms the rider's chosen accepted driver:
  /// 1. Validates ownership & `'accepted'` status.
  /// 2. Locks and checks `availableSeats >= 1` on ONLY `start..end` segments.
  /// 3. Decrements `availableSeats` by 1 on those segments only (preserving relay seats).
  /// 4. Creates an active `RelaySeatHold`.
  /// 5. Marks chosen request & batch `'confirmed'`.
  /// 6. Auto-releases all other non-terminal requests in the batch.
  _ida.Future<_i19jionq.FunnelUpdateView> confirmDriverChoice(
    int riderUserId,
    int requestId,
  ) => caller.callServerEndpoint<_i19jionq.FunnelUpdateView>(
    'booking',
    'confirmDriverChoice',
    {
      'riderUserId': riderUserId,
      'requestId': requestId,
    },
  );

  /// Safely cancels a confirmed booking, cancels the `RelaySeatHold`, and
  /// restores `availableSeats` by 1 on ONLY the booked segments.
  _ida.Future<_i19jionq.FunnelUpdateView> cancelConfirmedBooking(
    int userId,
    int requestId,
  ) => caller.callServerEndpoint<_i19jionq.FunnelUpdateView>(
    'booking',
    'cancelConfirmedBooking',
    {
      'userId': userId,
      'requestId': requestId,
    },
  );

  /// Streams live `FunnelUpdateView` updates for a rider's request batch.
  /// Always yields the latest DB state immediately on subscribe.
  _ida.Stream<_i19jionq.FunnelUpdateView> watchFunnelUpdates(int batchId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i19jionq.FunnelUpdateView>,
        _i19jionq.FunnelUpdateView
      >(
        'booking',
        'watchFunnelUpdates',
        {'batchId': batchId},
        {},
      );

  /// Streams live incoming request updates for a driver.
  /// Always yields the latest DB state immediately on subscribe.
  _ida.Stream<_i4vmqjf3.DriverRequestsSnapshot> watchDriverRequests(
    int driverUserId,
  ) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i4vmqjf3.DriverRequestsSnapshot>,
        _i4vmqjf3.DriverRequestsSnapshot
      >(
        'booking',
        'watchDriverRequests',
        {'driverUserId': driverUserId},
        {},
      );
}

/// Endpoint for Phase 6: Verified Community Circles, Referrals, Leaderboard
/// (privacy-safe: zero emails or phone numbers), and Weekday Ride Streaks.
/// {@category Endpoint}
class EndpointCommunity extends _isc.EndpointRef {
  EndpointCommunity(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'community';

  /// Returns the full Circles overview for [userId].
  _ida.Future<_i2lv4ynl.CirclesOverviewView> getCirclesOverview(int userId) =>
      caller.callServerEndpoint<_i2lv4ynl.CirclesOverviewView>(
        'community',
        'getCirclesOverview',
        {'userId': userId},
      );

  /// Redeems a peer referral code, awarding +50 bonus points to BOTH users.
  /// Blocks invalid codes, self-referrals, and duplicate redemptions.
  _ida.Future<_i2lv4ynl.CirclesOverviewView> redeemReferralCode(
    int userId,
    String code,
  ) => caller.callServerEndpoint<_i2lv4ynl.CirclesOverviewView>(
    'community',
    'redeemReferralCode',
    {
      'userId': userId,
      'code': code,
    },
  );

  /// Persists tomorrow's repeat commute reminder preference.
  _ida.Future<_ivcnqjg3.UserHabitProfile> updateRepeatReminder(
    int userId,
    bool enabled,
  ) => caller.callServerEndpoint<_ivcnqjg3.UserHabitProfile>(
    'community',
    'updateRepeatReminder',
    {
      'userId': userId,
      'enabled': enabled,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_iju2bze7.Greeting> hello(String name) =>
      caller.callServerEndpoint<_iju2bze7.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Endpoint for Smart Matching, Morning Autopilot, Relay Seats (A->B->C->D),
/// and 3-Tier Rare-Route Rescue.
/// {@category Endpoint}
class EndpointRide extends _isc.EndpointRef {
  EndpointRide(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ride';

  /// Returns the curated Hyderabad stop catalog with coordinates.
  _ida.Future<List<_icxlrkqn.RouteStop>> getAvailableStops() =>
      caller.callServerEndpoint<List<_icxlrkqn.RouteStop>>(
        'ride',
        'getAvailableStops',
        {},
      );

  /// Returns a driver's active offered routes with ordered Relay Segment timelines.
  _ida.Future<List<_in5z45h5.DriverRouteView>> getDriverRoutes(
    int driverUserId,
  ) => caller.callServerEndpoint<List<_in5z45h5.DriverRouteView>>(
    'ride',
    'getDriverRoutes',
    {'driverUserId': driverUserId},
  );

  /// Creates or updates a driver's multi-stop offered route and auto-computes
  /// consecutive `RouteSegment` distances, ETAs, and fuel-share estimates.
  _ida.Future<_in5z45h5.DriverRouteView> saveOfferedRoute({
    int? routeId,
    required int driverUserId,
    required String vehicleType,
    required List<String> stopNames,
    required int departureMinutes,
    required String repeatDays,
    required int totalSeats,
    required bool womenOnlyOnly,
  }) => caller.callServerEndpoint<_in5z45h5.DriverRouteView>(
    'ride',
    'saveOfferedRoute',
    {
      'routeId': routeId,
      'driverUserId': driverUserId,
      'vehicleType': vehicleType,
      'stopNames': stopNames,
      'departureMinutes': departureMinutes,
      'repeatDays': repeatDays,
      'totalSeats': totalSeats,
      'womenOnlyOnly': womenOnlyOnly,
    },
  );

  /// Returns the rider's active `RecurringRidePlan` plus the top live matching
  /// route (computed on load — zero background cron jobs).
  _ida.Future<_i3y8a6pa.MorningAutopilotView?> getMorningAutopilot(
    int riderUserId,
  ) => caller.callServerEndpoint<_i3y8a6pa.MorningAutopilotView?>(
    'ride',
    'getMorningAutopilot',
    {'riderUserId': riderUserId},
  );

  /// Records the rider's daily autopilot action (`'in'` or `'skipped'`).
  _ida.Future<_i7t9zpe8.RecurringRidePlan> respondMorningAutopilot(
    int planId,
    String action,
  ) => caller.callServerEndpoint<_i7t9zpe8.RecurringRidePlan>(
    'ride',
    'respondMorningAutopilot',
    {
      'planId': planId,
      'action': action,
    },
  );

  /// Creates or updates the rider's Mon-Fri Morning Autopilot schedule.
  _ida.Future<_i7t9zpe8.RecurringRidePlan> saveRecurringPlan({
    required int riderUserId,
    required String fromStop,
    required String toStop,
    required int preferredMinutes,
    required int flexMinutes,
    required String repeatDays,
    required String vehiclePref,
    required bool womenOnlyOnly,
  }) => caller.callServerEndpoint<_i7t9zpe8.RecurringRidePlan>(
    'ride',
    'saveRecurringPlan',
    {
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'flexMinutes': flexMinutes,
      'repeatDays': repeatDays,
      'vehiclePref': vehiclePref,
      'womenOnlyOnly': womenOnlyOnly,
    },
  );

  /// 3-Tier Rare-Route Rescue search:
  /// - Tier 1 (`direct_overlap`): exact stop slice with open seats & time window
  /// - Tier 2 (`smart_meet_point`): closest stop within ~4.5 km heading to `toStop`
  /// - Tier 3 (`corridor_waitlist`): live waitlist count + suggestion when rare
  _ida.Future<_iidcq2nu.MatchSearchResult> findSmartMatches(
    int riderUserId,
    String fromStop,
    String toStop,
    int preferredMinutes,
    int flexMinutes,
    String vehiclePref,
    bool womenOnly,
  ) => caller.callServerEndpoint<_iidcq2nu.MatchSearchResult>(
    'ride',
    'findSmartMatches',
    {
      'riderUserId': riderUserId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
      'flexMinutes': flexMinutes,
      'vehiclePref': vehiclePref,
      'womenOnly': womenOnly,
    },
  );

  /// Adds the user to a rare corridor's waitlist (idempotent per user+corridor)
  /// and returns the updated commuter count waiting on that corridor.
  _ida.Future<int> joinWaitlist(
    int userId,
    String fromStop,
    String toStop,
    int preferredMinutes,
  ) => caller.callServerEndpoint<int>(
    'ride',
    'joinWaitlist',
    {
      'userId': userId,
      'fromStop': fromStop,
      'toStop': toStop,
      'preferredMinutes': preferredMinutes,
    },
  );
}

/// Endpoint for Phase 6: Dynamic Car/Bike Cost Splitting, P2P UPI QR,
/// GPS Fare Disputes, and Late Driver Cancel + Backup Swap.
/// {@category Endpoint}
class EndpointSettlement extends _isc.EndpointRef {
  EndpointSettlement(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'settlement';

  /// Gets or creates the `CostSplitSettlement` view for a completed trip.
  _ida.Future<_i7sns8wg.CostSplitView> getOrCreateSettlement(
    int tripId,
    int userId,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'getOrCreateSettlement',
    {
      'tripId': tripId,
      'userId': userId,
    },
  );

  /// Hackathon demo helper: simulates another passenger joining a **car** trip
  /// so judges watch everyone's fare drop dynamically (1→2→3→4 passengers).
  /// Strictly rejects bikes (max 1 passenger + 1 rider).
  _ida.Future<_i7sns8wg.CostSplitView> simulateAddPassenger(
    int settlementId,
    int userId,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'simulateAddPassenger',
    {
      'settlementId': settlementId,
      'userId': userId,
    },
  );

  /// Rider marks their share as paid with an optional sanitized 4-digit ref ID.
  _ida.Future<_i7sns8wg.CostSplitView> markSettlementPaid(
    int settlementId,
    int riderUserId,
    String? refLast4,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'markSettlementPaid',
    {
      'settlementId': settlementId,
      'riderUserId': riderUserId,
      'refLast4': refLast4,
    },
  );

  /// Creates a server-side Demo Checkout order (`order_demo_...`) with
  /// `amountPaise` strictly computed from the DB `totalTripFarePerPassenger`.
  _ida.Future<_ig86ndhq.DemoCheckoutOrderView> createDemoCheckoutOrder(
    int settlementId,
    int riderUserId,
  ) => caller.callServerEndpoint<_ig86ndhq.DemoCheckoutOrderView>(
    'settlement',
    'createDemoCheckoutOrder',
    {
      'settlementId': settlementId,
      'riderUserId': riderUserId,
    },
  );

  /// Completes and verifies a Demo Checkout payment using server-side
  /// HMAC-SHA256 signature verification over `'$orderId|$paymentId'`.
  /// Strictly rejects mismatched/tampered `orderId` values.
  _ida.Future<_i7sns8wg.CostSplitView> completeAndVerifyDemoPayment(
    int settlementId,
    int riderUserId,
    String orderId,
    String methodLabel,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'completeAndVerifyDemoPayment',
    {
      'settlementId': settlementId,
      'riderUserId': riderUserId,
      'orderId': orderId,
      'methodLabel': methodLabel,
    },
  );

  /// Driver confirms receiving the rider's P2P UPI transfer.
  _ida.Future<_i7sns8wg.CostSplitView> confirmSettlementReceived(
    int settlementId,
    int driverUserId,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'confirmSettlementReceived',
    {
      'settlementId': settlementId,
      'driverUserId': driverUserId,
    },
  );

  /// Raises a GPS distance dispute on a settlement.
  _ida.Future<_i7sns8wg.CostSplitView> raiseFareDispute(
    int settlementId,
    int userId,
    String reason,
    double? claimedDistanceKm,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'raiseFareDispute',
    {
      'settlementId': settlementId,
      'userId': userId,
      'reason': reason,
      'claimedDistanceKm': claimedDistanceKm,
    },
  );

  /// Resolves an open `FareDispute` with `'adjust'` or `'no_change'`.
  _ida.Future<_i7sns8wg.CostSplitView> resolveFareDispute(
    int disputeId,
    int userId,
    String outcome,
    String? note,
  ) => caller.callServerEndpoint<_i7sns8wg.CostSplitView>(
    'settlement',
    'resolveFareDispute',
    {
      'disputeId': disputeId,
      'userId': userId,
      'outcome': outcome,
      'note': note,
    },
  );

  /// Transaction-safe late driver cancellation:
  /// cancels trip & request, revokes QR/chat/masked line, restores seat count,
  /// applies `-5` to driver `reliabilityScore`, records `DriverCancellationEvent`,
  /// and returns backup match options excluding the cancelled driver.
  _ida.Future<_iv925iyr.BackupSwapView> triggerLateDriverCancelAndBackup(
    int tripId,
    int actorUserId,
    String? reason,
  ) => caller.callServerEndpoint<_iv925iyr.BackupSwapView>(
    'settlement',
    'triggerLateDriverCancelAndBackup',
    {
      'tripId': tripId,
      'actorUserId': actorUserId,
      'reason': reason,
    },
  );

  /// Creates a backup ride request (or waitlists) after a late cancellation.
  _ida.Future<_i8abua9u.DriverCancellationEvent> requestBackupMatch(
    int cancellationEventId,
    int riderUserId,
    int backupRouteId,
  ) => caller.callServerEndpoint<_i8abua9u.DriverCancellationEvent>(
    'settlement',
    'requestBackupMatch',
    {
      'cancellationEventId': cancellationEventId,
      'riderUserId': riderUserId,
      'backupRouteId': backupRouteId,
    },
  );
}

/// Endpoint for Phase 5: Rotating Pickup QR + GPS Check, Mutual Digital ID,
/// Live Corridor Tracker, Temp Chat, Masked Calling, SOS Alerts & Drop-Off.
/// {@category Endpoint}
class EndpointTrip extends _isc.EndpointRef {
  EndpointTrip(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'trip';

  /// Gets or creates a `TripSession` for any confirmed or completed request.
  _ida.Future<_i3fwb5n7.TripSessionView> getOrCreateTripForRequest(
    int requestId,
    int userId,
  ) => caller.callServerEndpoint<_i3fwb5n7.TripSessionView>(
    'trip',
    'getOrCreateTripForRequest',
    {
      'requestId': requestId,
      'userId': userId,
    },
  );

  /// Returns the client-safe `TripSessionView` for a participant.
  _ida.Future<_i3fwb5n7.TripSessionView> getTripView(
    int tripId,
    int userId,
  ) => caller.callServerEndpoint<_i3fwb5n7.TripSessionView>(
    'trip',
    'getTripView',
    {
      'tripId': tripId,
      'userId': userId,
    },
  );

  /// Returns the current rotating 30-second pickup QR payload if awaiting pickup.
  _ida.Future<_iicfjr56.PickupQrView> getPickupQrToken(
    int tripId,
    int userId,
  ) => caller.callServerEndpoint<_iicfjr56.PickupQrView>(
    'trip',
    'getPickupQrToken',
    {
      'tripId': tripId,
      'userId': userId,
    },
  );

  /// Demo helper to move the driver location without paid map SDKs or GPS spoofing.
  /// Modes: `'near_pickup'` (~40 m), `'far_pickup'` (~420 m), `'advance_stop'`.
  _ida.Future<_i3fwb5n7.TripSessionView> updateDemoLocation(
    int tripId,
    int userId,
    String mode,
  ) => caller.callServerEndpoint<_i3fwb5n7.TripSessionView>(
    'trip',
    'updateDemoLocation',
    {
      'tripId': tripId,
      'userId': userId,
      'mode': mode,
    },
  );

  /// Updates live real GPS coordinates for the driver or rider on this trip.
  /// Validates participant ownership and finite lat/lng ranges, recalculates
  /// nearest stop index and ETA, and broadcasts the live update.
  _ida.Future<_i3fwb5n7.TripSessionView> updateRealGpsLocation(
    int tripId,
    int userId,
    double lat,
    double lng,
    String role,
  ) => caller.callServerEndpoint<_i3fwb5n7.TripSessionView>(
    'trip',
    'updateRealGpsLocation',
    {
      'tripId': tripId,
      'userId': userId,
      'lat': lat,
      'lng': lng,
      'role': role,
    },
  );

  /// Validates the rotating pickup QR code AND pure <=150 m GPS proximity,
  /// then transitions the trip to `'in_ride'`.
  _ida.Future<_i3fwb5n7.TripSessionView> verifyPickupQrAndStartRide(
    int tripId,
    int driverUserId,
    String codeOrPayload,
  ) => caller.callServerEndpoint<_i3fwb5n7.TripSessionView>(
    'trip',
    'verifyPickupQrAndStartRide',
    {
      'tripId': tripId,
      'driverUserId': driverUserId,
      'codeOrPayload': codeOrPayload,
    },
  );

  /// Returns ordered chat messages while `chatActive == true`.
  /// Strictly returns empty list once dropped off ("strangers again").
  _ida.Future<List<_ia4adgrl.TripChatMessage>> getTripChatMessages(
    int tripId,
    int userId,
  ) => caller.callServerEndpoint<List<_ia4adgrl.TripChatMessage>>(
    'trip',
    'getTripChatMessages',
    {
      'tripId': tripId,
      'userId': userId,
    },
  );

  /// Sends a temporary in-trip chat message while the trip is active.
  _ida.Future<_ia4adgrl.TripChatMessage> sendTripChatMessage(
    int tripId,
    int senderUserId,
    String body,
  ) => caller.callServerEndpoint<_ia4adgrl.TripChatMessage>(
    'trip',
    'sendTripChatMessage',
    {
      'tripId': tripId,
      'senderUserId': senderUserId,
      'body': body,
    },
  );

  /// Returns a simulated masked proxy call response while the trip is active.
  _ida.Future<_iw9o1zt0.MaskedCallResult> logMaskedCallAttempt(
    int tripId,
    int callerUserId,
  ) => caller.callServerEndpoint<_iw9o1zt0.MaskedCallResult>(
    'trip',
    'logMaskedCallAttempt',
    {
      'tripId': tripId,
      'callerUserId': callerUserId,
    },
  );

  /// Triggers a persisted `SafetyAlert` snapshot with Trusted Contact details
  /// and emergency helplines (`112`, `181`).
  _ida.Future<_idlpv008.SosAlertResponse> triggerSosAlert(
    int tripId,
    int userId,
    String? note,
  ) => caller.callServerEndpoint<_idlpv008.SosAlertResponse>(
    'trip',
    'triggerSosAlert',
    {
      'tripId': tripId,
      'userId': userId,
      'note': note,
    },
  );

  /// Marks an active `SafetyAlert` as `'resolved'`.
  _ida.Future<_i8dne1la.SafetyAlert> resolveSosAlert(
    int alertId,
    int userId,
  ) => caller.callServerEndpoint<_i8dne1la.SafetyAlert>(
    'trip',
    'resolveSosAlert',
    {
      'alertId': alertId,
      'userId': userId,
    },
  );

  /// Atomically completes drop-off with strict privacy auto-close ("strangers again"):
  /// 1. Validates `'in_ride'` status (blocks `'awaiting_pickup'`).
  /// 2. Marks trip `'completed'`, revokes `pickupQrSecret`, expires chat & masked line,
  ///    moves driver coords to `dropStop`.
  /// 3. Deletes all `TripChatMessage` rows (keeps `SafetyAlert` rows for audit).
  /// 4. Marks `RelaySeatHold` as `'completed'` & `RideRequest` as `'completed'`.
  /// 5. Broadcasts live trip, chat, funnel, and driver updates after commit.
  _ida.Future<_i3fwb5n7.TripSessionView> completeDropOff(
    int tripId,
    int actorUserId,
  ) => caller.callServerEndpoint<_i3fwb5n7.TripSessionView>(
    'trip',
    'completeDropOff',
    {
      'tripId': tripId,
      'actorUserId': actorUserId,
    },
  );

  /// Streams live `TripSessionView` updates (yields fresh DB snapshot on subscribe).
  _ida.Stream<_i3fwb5n7.TripSessionView> watchTripUpdates(int tripId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i3fwb5n7.TripSessionView>,
        _i3fwb5n7.TripSessionView
      >(
        'trip',
        'watchTripUpdates',
        {'tripId': tripId},
        {},
      );

  /// Streams live `TripChatSnapshot` updates (yields fresh DB snapshot on subscribe).
  _ida.Stream<_i8ts207e.TripChatSnapshot> watchTripChat(int tripId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_i8ts207e.TripChatSnapshot>,
        _i8ts207e.TripChatSnapshot
      >(
        'trip',
        'watchTripChat',
        {'tripId': tripId},
        {},
      );
}

/// Endpoint for managing HopAlong user profiles, OTP verification,
/// two-way document verification, safety preferences, and demo seeding.
/// {@category Endpoint}
class EndpointAppUser extends _isc.EndpointRef {
  EndpointAppUser(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'appUser';

  /// Safely seeds the 4 Hyderabad/MRCET demo users, 2 quiet background riders
  /// (Neha & Rohan), VerificationRecords, 3 daily routes with Neha's relay hold,
  /// Arjun's Morning Autopilot plan, 2 rare-corridor waitlist entries, and
  /// Phase 6 circles/memberships/habits.
  ///
  /// Idempotent and concurrency-safe:
  /// - Fast-path read check avoids unnecessary writes on repeat loads.
  /// - Uses an isolate-level flight guard + PostgreSQL `pg_advisory_xact_lock`.
  /// - Checks every unique index (including `referralCode`) before inserting.
  /// - Isolates secondary Phase 3 & Phase 6 seed transactions so an isolated
  ///   conflict never rolls back or fails loading the 4 demo users.
  _ida.Future<List<_i0969ntb.AppUser>> seedDemoData() =>
      caller.callServerEndpoint<List<_i0969ntb.AppUser>>(
        'appUser',
        'seedDemoData',
        {},
      );

  /// Returns the 4 primary Demo Role switcher users ordered by id.
  _ida.Future<List<_i0969ntb.AppUser>> getDemoUsers() =>
      caller.callServerEndpoint<List<_i0969ntb.AppUser>>(
        'appUser',
        'getDemoUsers',
        {},
      );

  /// Fetches a single user by email address, or null if not found.
  _ida.Future<_i0969ntb.AppUser?> getUserByEmail(String email) =>
      caller.callServerEndpoint<_i0969ntb.AppUser?>(
        'appUser',
        'getUserByEmail',
        {'email': email},
      );

  /// Returns the user, their verification record, and the ordered list of
  /// verified or submitted document badges.
  _ida.Future<_i169cspx.UserTrustProfile> getUserTrustProfile(int userId) =>
      caller.callServerEndpoint<_i169cspx.UserTrustProfile>(
        'appUser',
        'getUserTrustProfile',
        {'userId': userId},
      );

  /// Creates a 6-digit demo OTP expiring in 5 minutes and returns it in
  /// `demoOtpCode` for demo-mode simulation.
  _ida.Future<_imaqp80e.OtpRequestResponse> requestOtp(
    String identifier,
    String channel,
  ) => caller.callServerEndpoint<_imaqp80e.OtpRequestResponse>(
    'appUser',
    'requestOtp',
    {
      'identifier': identifier,
      'channel': channel,
    },
  );

  /// Verifies a 6-digit OTP code, marks phone or email verified, updates
  /// `orgDomain` / `orgName` for email verification, and returns the updated
  /// trust profile.
  _ida.Future<_i169cspx.UserTrustProfile> verifyOtp(
    int userId,
    String identifier,
    String channel,
    String otpCode,
  ) => caller.callServerEndpoint<_i169cspx.UserTrustProfile>(
    'appUser',
    'verifyOtp',
    {
      'userId': userId,
      'identifier': identifier,
      'channel': channel,
      'otpCode': otpCode,
    },
  );

  /// Simulated DigiLocker consent setting `verified_digilocker` statuses with
  /// synthetic masked last4 and vehicle plate references.
  _ida.Future<_i169cspx.UserTrustProfile> submitDigiLockerDemo(
    int userId,
    bool includeVehicleDocs,
  ) => caller.callServerEndpoint<_i169cspx.UserTrustProfile>(
    'appUser',
    'submitDigiLockerDemo',
    {
      'userId': userId,
      'includeVehicleDocs': includeVehicleDocs,
    },
  );

  /// Submits manual verification (no DigiLocker). Stores strictly masked last4
  /// references and review status flags; never stores raw ID numbers or images.
  _ida.Future<_i169cspx.UserTrustProfile> submitManualVerification(
    int userId,
    String aadhaarMode,
    String? aadhaarLast4,
    String? dlMasked,
    String? rcMasked,
    bool selfieConfirmed,
  ) => caller.callServerEndpoint<_i169cspx.UserTrustProfile>(
    'appUser',
    'submitManualVerification',
    {
      'userId': userId,
      'aadhaarMode': aadhaarMode,
      'aadhaarLast4': aadhaarLast4,
      'dlMasked': dlMasked,
      'rcMasked': rcMasked,
      'selfieConfirmed': selfieConfirmed,
    },
  );

  /// Updates Women-Only preference and SOS emergency contact details.
  _ida.Future<_i169cspx.UserTrustProfile> updateSafetySettings(
    int userId,
    bool womenOnlyPreference,
    String emergencyContactName,
    String emergencyContactPhone,
  ) => caller.callServerEndpoint<_i169cspx.UserTrustProfile>(
    'appUser',
    'updateSafetySettings',
    {
      'userId': userId,
      'womenOnlyPreference': womenOnlyPreference,
      'emergencyContactName': emergencyContactName,
      'emergencyContactPhone': emergencyContactPhone,
    },
  );

  /// Finds or creates a user by phone or email for the Sign-In Screen preview.
  _ida.Future<_i169cspx.UserTrustProfile> signInOrCreateByIdentifier(
    String identifier,
    String name,
    String rolePreference,
  ) => caller.callServerEndpoint<_i169cspx.UserTrustProfile>(
    'appUser',
    'signInOrCreateByIdentifier',
    {
      'identifier': identifier,
      'name': name,
      'rolePreference': rolePreference,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointBooking booking = EndpointBooking(this);

  late final EndpointCommunity community = EndpointCommunity(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointRide ride = EndpointRide(this);

  late final EndpointSettlement settlement = EndpointSettlement(this);

  late final EndpointTrip trip = EndpointTrip(this);

  late final EndpointAppUser appUser = EndpointAppUser(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'booking': booking,
    'community': community,
    'greeting': greeting,
    'ride': ride,
    'settlement': settlement,
    'trip': trip,
    'appUser': appUser,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
