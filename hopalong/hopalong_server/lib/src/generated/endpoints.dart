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
import 'package:hopalong_server/src/generated/bookings/ride_request_target_input.dart'
    as _i8yrj6o4;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../bookings/booking_endpoint.dart' as _i7f5j1eo;
import '../community/community_endpoint.dart' as _ishdpybd;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../rides/ride_endpoint.dart' as _i0vzvy2z;
import '../settlements/settlement_endpoint.dart' as _ivsv63fx;
import '../trips/trip_endpoint.dart' as _iwmjb5fq;
import '../users/app_user_endpoint.dart' as _ijbr3hgg;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'booking': _i7f5j1eo.BookingEndpoint()
        ..initialize(
          server,
          'booking',
          null,
        ),
      'community': _ishdpybd.CommunityEndpoint()
        ..initialize(
          server,
          'community',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'ride': _i0vzvy2z.RideEndpoint()
        ..initialize(
          server,
          'ride',
          null,
        ),
      'settlement': _ivsv63fx.SettlementEndpoint()
        ..initialize(
          server,
          'settlement',
          null,
        ),
      'trip': _iwmjb5fq.TripEndpoint()
        ..initialize(
          server,
          'trip',
          null,
        ),
      'appUser': _ijbr3hgg.AppUserEndpoint()
        ..initialize(
          server,
          'appUser',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['booking'] = _is.EndpointConnector(
      name: 'booking',
      endpoint: endpoints['booking']!,
      methodConnectors: {
        'createRideRequests': _is.MethodConnector(
          name: 'createRideRequests',
          params: {
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fromStop': _is.ParameterDescription(
              name: 'fromStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toStop': _is.ParameterDescription(
              name: 'toStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredMinutes': _is.ParameterDescription(
              name: 'preferredMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targets': _is.ParameterDescription(
              name: 'targets',
              type: _is.getType<List<_i8yrj6o4.RideRequestTargetInput>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .createRideRequests(
                    session,
                    params['riderUserId'],
                    params['fromStop'],
                    params['toStop'],
                    params['preferredMinutes'],
                    params['targets'],
                  ),
        ),
        'getActiveRiderFunnel': _is.MethodConnector(
          name: 'getActiveRiderFunnel',
          params: {
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .getActiveRiderFunnel(
                    session,
                    params['riderUserId'],
                  ),
        ),
        'getDriverIncomingRequests': _is.MethodConnector(
          name: 'getDriverIncomingRequests',
          params: {
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .getDriverIncomingRequests(
                    session,
                    params['driverUserId'],
                  ),
        ),
        'markRequestSeen': _is.MethodConnector(
          name: 'markRequestSeen',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .markRequestSeen(
                    session,
                    params['requestId'],
                    params['driverUserId'],
                  ),
        ),
        'respondToRideRequest': _is.MethodConnector(
          name: 'respondToRideRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .respondToRideRequest(
                    session,
                    params['requestId'],
                    params['driverUserId'],
                    params['action'],
                    params['note'],
                  ),
        ),
        'simulateDemoResponses': _is.MethodConnector(
          name: 'simulateDemoResponses',
          params: {
            'batchId': _is.ParameterDescription(
              name: 'batchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .simulateDemoResponses(
                    session,
                    params['batchId'],
                  ),
        ),
        'confirmDriverChoice': _is.MethodConnector(
          name: 'confirmDriverChoice',
          params: {
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .confirmDriverChoice(
                    session,
                    params['riderUserId'],
                    params['requestId'],
                  ),
        ),
        'cancelConfirmedBooking': _is.MethodConnector(
          name: 'cancelConfirmedBooking',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .cancelConfirmedBooking(
                    session,
                    params['userId'],
                    params['requestId'],
                  ),
        ),
        'watchFunnelUpdates': _is.MethodStreamConnector(
          name: 'watchFunnelUpdates',
          params: {
            'batchId': _is.ParameterDescription(
              name: 'batchId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .watchFunnelUpdates(
                    session,
                    params['batchId'],
                  ),
        ),
        'watchDriverRequests': _is.MethodStreamConnector(
          name: 'watchDriverRequests',
          params: {
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['booking'] as _i7f5j1eo.BookingEndpoint)
                  .watchDriverRequests(
                    session,
                    params['driverUserId'],
                  ),
        ),
      },
    );
    connectors['community'] = _is.EndpointConnector(
      name: 'community',
      endpoint: endpoints['community']!,
      methodConnectors: {
        'getCirclesOverview': _is.MethodConnector(
          name: 'getCirclesOverview',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['community'] as _ishdpybd.CommunityEndpoint)
                  .getCirclesOverview(
                    session,
                    params['userId'],
                  ),
        ),
        'redeemReferralCode': _is.MethodConnector(
          name: 'redeemReferralCode',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['community'] as _ishdpybd.CommunityEndpoint)
                  .redeemReferralCode(
                    session,
                    params['userId'],
                    params['code'],
                  ),
        ),
        'updateRepeatReminder': _is.MethodConnector(
          name: 'updateRepeatReminder',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'enabled': _is.ParameterDescription(
              name: 'enabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['community'] as _ishdpybd.CommunityEndpoint)
                  .updateRepeatReminder(
                    session,
                    params['userId'],
                    params['enabled'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['ride'] = _is.EndpointConnector(
      name: 'ride',
      endpoint: endpoints['ride']!,
      methodConnectors: {
        'getAvailableStops': _is.MethodConnector(
          name: 'getAvailableStops',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .getAvailableStops(session),
        ),
        'getDriverRoutes': _is.MethodConnector(
          name: 'getDriverRoutes',
          params: {
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).getDriverRoutes(
                    session,
                    params['driverUserId'],
                  ),
        ),
        'saveOfferedRoute': _is.MethodConnector(
          name: 'saveOfferedRoute',
          params: {
            'routeId': _is.ParameterDescription(
              name: 'routeId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vehicleType': _is.ParameterDescription(
              name: 'vehicleType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'stopNames': _is.ParameterDescription(
              name: 'stopNames',
              type: _is.getType<List<String>>(),
              nullable: false,
            ),
            'departureMinutes': _is.ParameterDescription(
              name: 'departureMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'repeatDays': _is.ParameterDescription(
              name: 'repeatDays',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'totalSeats': _is.ParameterDescription(
              name: 'totalSeats',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'womenOnlyOnly': _is.ParameterDescription(
              name: 'womenOnlyOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .saveOfferedRoute(
                    session,
                    routeId: params['routeId'],
                    driverUserId: params['driverUserId'],
                    vehicleType: params['vehicleType'],
                    stopNames: params['stopNames'],
                    departureMinutes: params['departureMinutes'],
                    repeatDays: params['repeatDays'],
                    totalSeats: params['totalSeats'],
                    womenOnlyOnly: params['womenOnlyOnly'],
                  ),
        ),
        'getMorningAutopilot': _is.MethodConnector(
          name: 'getMorningAutopilot',
          params: {
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .getMorningAutopilot(
                    session,
                    params['riderUserId'],
                  ),
        ),
        'respondMorningAutopilot': _is.MethodConnector(
          name: 'respondMorningAutopilot',
          params: {
            'planId': _is.ParameterDescription(
              name: 'planId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .respondMorningAutopilot(
                    session,
                    params['planId'],
                    params['action'],
                  ),
        ),
        'saveRecurringPlan': _is.MethodConnector(
          name: 'saveRecurringPlan',
          params: {
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fromStop': _is.ParameterDescription(
              name: 'fromStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toStop': _is.ParameterDescription(
              name: 'toStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredMinutes': _is.ParameterDescription(
              name: 'preferredMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'flexMinutes': _is.ParameterDescription(
              name: 'flexMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'repeatDays': _is.ParameterDescription(
              name: 'repeatDays',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'vehiclePref': _is.ParameterDescription(
              name: 'vehiclePref',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'womenOnlyOnly': _is.ParameterDescription(
              name: 'womenOnlyOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .saveRecurringPlan(
                    session,
                    riderUserId: params['riderUserId'],
                    fromStop: params['fromStop'],
                    toStop: params['toStop'],
                    preferredMinutes: params['preferredMinutes'],
                    flexMinutes: params['flexMinutes'],
                    repeatDays: params['repeatDays'],
                    vehiclePref: params['vehiclePref'],
                    womenOnlyOnly: params['womenOnlyOnly'],
                  ),
        ),
        'findSmartMatches': _is.MethodConnector(
          name: 'findSmartMatches',
          params: {
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fromStop': _is.ParameterDescription(
              name: 'fromStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toStop': _is.ParameterDescription(
              name: 'toStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredMinutes': _is.ParameterDescription(
              name: 'preferredMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'flexMinutes': _is.ParameterDescription(
              name: 'flexMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'vehiclePref': _is.ParameterDescription(
              name: 'vehiclePref',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'womenOnly': _is.ParameterDescription(
              name: 'womenOnly',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ride'] as _i0vzvy2z.RideEndpoint)
                  .findSmartMatches(
                    session,
                    params['riderUserId'],
                    params['fromStop'],
                    params['toStop'],
                    params['preferredMinutes'],
                    params['flexMinutes'],
                    params['vehiclePref'],
                    params['womenOnly'],
                  ),
        ),
        'joinWaitlist': _is.MethodConnector(
          name: 'joinWaitlist',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'fromStop': _is.ParameterDescription(
              name: 'fromStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'toStop': _is.ParameterDescription(
              name: 'toStop',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'preferredMinutes': _is.ParameterDescription(
              name: 'preferredMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ride'] as _i0vzvy2z.RideEndpoint).joinWaitlist(
                    session,
                    params['userId'],
                    params['fromStop'],
                    params['toStop'],
                    params['preferredMinutes'],
                  ),
        ),
      },
    );
    connectors['settlement'] = _is.EndpointConnector(
      name: 'settlement',
      endpoint: endpoints['settlement']!,
      methodConnectors: {
        'getOrCreateSettlement': _is.MethodConnector(
          name: 'getOrCreateSettlement',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .getOrCreateSettlement(
                        session,
                        params['tripId'],
                        params['userId'],
                      ),
        ),
        'simulateAddPassenger': _is.MethodConnector(
          name: 'simulateAddPassenger',
          params: {
            'settlementId': _is.ParameterDescription(
              name: 'settlementId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .simulateAddPassenger(
                        session,
                        params['settlementId'],
                        params['userId'],
                      ),
        ),
        'markSettlementPaid': _is.MethodConnector(
          name: 'markSettlementPaid',
          params: {
            'settlementId': _is.ParameterDescription(
              name: 'settlementId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'refLast4': _is.ParameterDescription(
              name: 'refLast4',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .markSettlementPaid(
                        session,
                        params['settlementId'],
                        params['riderUserId'],
                        params['refLast4'],
                      ),
        ),
        'createDemoCheckoutOrder': _is.MethodConnector(
          name: 'createDemoCheckoutOrder',
          params: {
            'settlementId': _is.ParameterDescription(
              name: 'settlementId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .createDemoCheckoutOrder(
                        session,
                        params['settlementId'],
                        params['riderUserId'],
                      ),
        ),
        'completeAndVerifyDemoPayment': _is.MethodConnector(
          name: 'completeAndVerifyDemoPayment',
          params: {
            'settlementId': _is.ParameterDescription(
              name: 'settlementId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderId': _is.ParameterDescription(
              name: 'orderId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'methodLabel': _is.ParameterDescription(
              name: 'methodLabel',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .completeAndVerifyDemoPayment(
                        session,
                        params['settlementId'],
                        params['riderUserId'],
                        params['orderId'],
                        params['methodLabel'],
                      ),
        ),
        'confirmSettlementReceived': _is.MethodConnector(
          name: 'confirmSettlementReceived',
          params: {
            'settlementId': _is.ParameterDescription(
              name: 'settlementId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .confirmSettlementReceived(
                        session,
                        params['settlementId'],
                        params['driverUserId'],
                      ),
        ),
        'raiseFareDispute': _is.MethodConnector(
          name: 'raiseFareDispute',
          params: {
            'settlementId': _is.ParameterDescription(
              name: 'settlementId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'claimedDistanceKm': _is.ParameterDescription(
              name: 'claimedDistanceKm',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .raiseFareDispute(
                        session,
                        params['settlementId'],
                        params['userId'],
                        params['reason'],
                        params['claimedDistanceKm'],
                      ),
        ),
        'resolveFareDispute': _is.MethodConnector(
          name: 'resolveFareDispute',
          params: {
            'disputeId': _is.ParameterDescription(
              name: 'disputeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'outcome': _is.ParameterDescription(
              name: 'outcome',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .resolveFareDispute(
                        session,
                        params['disputeId'],
                        params['userId'],
                        params['outcome'],
                        params['note'],
                      ),
        ),
        'triggerLateDriverCancelAndBackup': _is.MethodConnector(
          name: 'triggerLateDriverCancelAndBackup',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'actorUserId': _is.ParameterDescription(
              name: 'actorUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .triggerLateDriverCancelAndBackup(
                        session,
                        params['tripId'],
                        params['actorUserId'],
                        params['reason'],
                      ),
        ),
        'requestBackupMatch': _is.MethodConnector(
          name: 'requestBackupMatch',
          params: {
            'cancellationEventId': _is.ParameterDescription(
              name: 'cancellationEventId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'riderUserId': _is.ParameterDescription(
              name: 'riderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'backupRouteId': _is.ParameterDescription(
              name: 'backupRouteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['settlement'] as _ivsv63fx.SettlementEndpoint)
                      .requestBackupMatch(
                        session,
                        params['cancellationEventId'],
                        params['riderUserId'],
                        params['backupRouteId'],
                      ),
        ),
      },
    );
    connectors['trip'] = _is.EndpointConnector(
      name: 'trip',
      endpoint: endpoints['trip']!,
      methodConnectors: {
        'getOrCreateTripForRequest': _is.MethodConnector(
          name: 'getOrCreateTripForRequest',
          params: {
            'requestId': _is.ParameterDescription(
              name: 'requestId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .getOrCreateTripForRequest(
                    session,
                    params['requestId'],
                    params['userId'],
                  ),
        ),
        'getTripView': _is.MethodConnector(
          name: 'getTripView',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _iwmjb5fq.TripEndpoint).getTripView(
                    session,
                    params['tripId'],
                    params['userId'],
                  ),
        ),
        'getPickupQrToken': _is.MethodConnector(
          name: 'getPickupQrToken',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .getPickupQrToken(
                    session,
                    params['tripId'],
                    params['userId'],
                  ),
        ),
        'updateDemoLocation': _is.MethodConnector(
          name: 'updateDemoLocation',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'mode': _is.ParameterDescription(
              name: 'mode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .updateDemoLocation(
                    session,
                    params['tripId'],
                    params['userId'],
                    params['mode'],
                  ),
        ),
        'updateRealGpsLocation': _is.MethodConnector(
          name: 'updateRealGpsLocation',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'lat': _is.ParameterDescription(
              name: 'lat',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'lng': _is.ParameterDescription(
              name: 'lng',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .updateRealGpsLocation(
                    session,
                    params['tripId'],
                    params['userId'],
                    params['lat'],
                    params['lng'],
                    params['role'],
                  ),
        ),
        'verifyPickupQrAndStartRide': _is.MethodConnector(
          name: 'verifyPickupQrAndStartRide',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'driverUserId': _is.ParameterDescription(
              name: 'driverUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'codeOrPayload': _is.ParameterDescription(
              name: 'codeOrPayload',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .verifyPickupQrAndStartRide(
                    session,
                    params['tripId'],
                    params['driverUserId'],
                    params['codeOrPayload'],
                  ),
        ),
        'getTripChatMessages': _is.MethodConnector(
          name: 'getTripChatMessages',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .getTripChatMessages(
                    session,
                    params['tripId'],
                    params['userId'],
                  ),
        ),
        'sendTripChatMessage': _is.MethodConnector(
          name: 'sendTripChatMessage',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'senderUserId': _is.ParameterDescription(
              name: 'senderUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .sendTripChatMessage(
                    session,
                    params['tripId'],
                    params['senderUserId'],
                    params['body'],
                  ),
        ),
        'logMaskedCallAttempt': _is.MethodConnector(
          name: 'logMaskedCallAttempt',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'callerUserId': _is.ParameterDescription(
              name: 'callerUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .logMaskedCallAttempt(
                    session,
                    params['tripId'],
                    params['callerUserId'],
                  ),
        ),
        'triggerSosAlert': _is.MethodConnector(
          name: 'triggerSosAlert',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _iwmjb5fq.TripEndpoint).triggerSosAlert(
                    session,
                    params['tripId'],
                    params['userId'],
                    params['note'],
                  ),
        ),
        'resolveSosAlert': _is.MethodConnector(
          name: 'resolveSosAlert',
          params: {
            'alertId': _is.ParameterDescription(
              name: 'alertId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _iwmjb5fq.TripEndpoint).resolveSosAlert(
                    session,
                    params['alertId'],
                    params['userId'],
                  ),
        ),
        'completeDropOff': _is.MethodConnector(
          name: 'completeDropOff',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'actorUserId': _is.ParameterDescription(
              name: 'actorUserId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['trip'] as _iwmjb5fq.TripEndpoint).completeDropOff(
                    session,
                    params['tripId'],
                    params['actorUserId'],
                  ),
        ),
        'watchTripUpdates': _is.MethodStreamConnector(
          name: 'watchTripUpdates',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['trip'] as _iwmjb5fq.TripEndpoint)
                  .watchTripUpdates(
                    session,
                    params['tripId'],
                  ),
        ),
        'watchTripChat': _is.MethodStreamConnector(
          name: 'watchTripChat',
          params: {
            'tripId': _is.ParameterDescription(
              name: 'tripId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['trip'] as _iwmjb5fq.TripEndpoint).watchTripChat(
                session,
                params['tripId'],
              ),
        ),
      },
    );
    connectors['appUser'] = _is.EndpointConnector(
      name: 'appUser',
      endpoint: endpoints['appUser']!,
      methodConnectors: {
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .seedDemoData(session),
        ),
        'getDemoUsers': _is.MethodConnector(
          name: 'getDemoUsers',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .getDemoUsers(session),
        ),
        'getUserByEmail': _is.MethodConnector(
          name: 'getUserByEmail',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .getUserByEmail(
                    session,
                    params['email'],
                  ),
        ),
        'getUserTrustProfile': _is.MethodConnector(
          name: 'getUserTrustProfile',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .getUserTrustProfile(
                    session,
                    params['userId'],
                  ),
        ),
        'requestOtp': _is.MethodConnector(
          name: 'requestOtp',
          params: {
            'identifier': _is.ParameterDescription(
              name: 'identifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'channel': _is.ParameterDescription(
              name: 'channel',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .requestOtp(
                    session,
                    params['identifier'],
                    params['channel'],
                  ),
        ),
        'verifyOtp': _is.MethodConnector(
          name: 'verifyOtp',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'identifier': _is.ParameterDescription(
              name: 'identifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'channel': _is.ParameterDescription(
              name: 'channel',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'otpCode': _is.ParameterDescription(
              name: 'otpCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint).verifyOtp(
                    session,
                    params['userId'],
                    params['identifier'],
                    params['channel'],
                    params['otpCode'],
                  ),
        ),
        'submitDigiLockerDemo': _is.MethodConnector(
          name: 'submitDigiLockerDemo',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'includeVehicleDocs': _is.ParameterDescription(
              name: 'includeVehicleDocs',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .submitDigiLockerDemo(
                    session,
                    params['userId'],
                    params['includeVehicleDocs'],
                  ),
        ),
        'submitManualVerification': _is.MethodConnector(
          name: 'submitManualVerification',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'aadhaarMode': _is.ParameterDescription(
              name: 'aadhaarMode',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'aadhaarLast4': _is.ParameterDescription(
              name: 'aadhaarLast4',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'dlMasked': _is.ParameterDescription(
              name: 'dlMasked',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'rcMasked': _is.ParameterDescription(
              name: 'rcMasked',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'selfieConfirmed': _is.ParameterDescription(
              name: 'selfieConfirmed',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .submitManualVerification(
                    session,
                    params['userId'],
                    params['aadhaarMode'],
                    params['aadhaarLast4'],
                    params['dlMasked'],
                    params['rcMasked'],
                    params['selfieConfirmed'],
                  ),
        ),
        'updateSafetySettings': _is.MethodConnector(
          name: 'updateSafetySettings',
          params: {
            'userId': _is.ParameterDescription(
              name: 'userId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'womenOnlyPreference': _is.ParameterDescription(
              name: 'womenOnlyPreference',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'emergencyContactName': _is.ParameterDescription(
              name: 'emergencyContactName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'emergencyContactPhone': _is.ParameterDescription(
              name: 'emergencyContactPhone',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .updateSafetySettings(
                    session,
                    params['userId'],
                    params['womenOnlyPreference'],
                    params['emergencyContactName'],
                    params['emergencyContactPhone'],
                  ),
        ),
        'signInOrCreateByIdentifier': _is.MethodConnector(
          name: 'signInOrCreateByIdentifier',
          params: {
            'identifier': _is.ParameterDescription(
              name: 'identifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'rolePreference': _is.ParameterDescription(
              name: 'rolePreference',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['appUser'] as _ijbr3hgg.AppUserEndpoint)
                  .signInOrCreateByIdentifier(
                    session,
                    params['identifier'],
                    params['name'],
                    params['rolePreference'],
                  ),
        ),
      },
    );
  }
}
