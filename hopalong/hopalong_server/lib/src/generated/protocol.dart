/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hopalong_server/src/generated/bookings/driver_incoming_request_view.dart'
    as _iz0q75uf;
import 'package:hopalong_server/src/generated/bookings/ride_request_target_input.dart'
    as _i8yrj6o4;
import 'package:hopalong_server/src/generated/rides/driver_route_view.dart'
    as _i2pe7btr;
import 'package:hopalong_server/src/generated/rides/route_stop.dart'
    as _i2fa2g0r;
import 'package:hopalong_server/src/generated/trips/trip_chat_message.dart'
    as _ihxace6l;
import 'package:hopalong_server/src/generated/users/app_user.dart' as _i71bfpf7;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'bookings/driver_incoming_request_view.dart' as _in9pa99p;
import 'bookings/driver_requests_snapshot.dart' as _izui0z8t;
import 'bookings/funnel_request_item_view.dart' as _iinxgpe4;
import 'bookings/funnel_update_view.dart' as _ihu34pe1;
import 'bookings/ride_request.dart' as _ibkuwmgx;
import 'bookings/ride_request_batch.dart' as _itixp0ed;
import 'bookings/ride_request_target_input.dart' as _io305cse;
import 'community/circle_membership.dart' as _iett3sjy;
import 'community/circles_overview_view.dart' as _iywdsyka;
import 'community/community_circle.dart' as _ii8pub81;
import 'community/leaderboard_row.dart' as _iubf8uc1;
import 'community/referral_redemption.dart' as _iortcm8x;
import 'community/user_habit_profile.dart' as _iosl8b9k;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'rides/driver_route_view.dart' as _i4iguv6r;
import 'rides/match_search_result.dart' as _i3rzaa82;
import 'rides/morning_autopilot_view.dart' as _ihpbxkvw;
import 'rides/offered_route.dart' as _i1r6ffr6;
import 'rides/recurring_ride_plan.dart' as _iefp6b0w;
import 'rides/relay_seat_hold.dart' as _i6pijv0f;
import 'rides/ride_match_item.dart' as _ia6gjjqz;
import 'rides/route_segment.dart' as _ikdjdm04;
import 'rides/route_stop.dart' as _iije0fd0;
import 'rides/segment_display_info.dart' as _ir40jvm9;
import 'rides/waitlist_entry.dart' as _iiw8pz2m;
import 'settlements/backup_swap_view.dart' as _icb1vjjk;
import 'settlements/cost_split_settlement.dart' as _iaao5ap5;
import 'settlements/cost_split_view.dart' as _ir3gs379;
import 'settlements/demo_checkout_order_view.dart' as _ioxyrpom;
import 'settlements/driver_cancellation_event.dart' as _ia9eey38;
import 'settlements/fare_dispute.dart' as _isebeltq;
import 'trips/masked_call_result.dart' as _i97gew9y;
import 'trips/pickup_qr_view.dart' as _ilw2yza6;
import 'trips/safety_alert.dart' as _iujlptpl;
import 'trips/sos_alert_response.dart' as _i2gjgytw;
import 'trips/trip_chat_message.dart' as _ix6y8xkm;
import 'trips/trip_chat_snapshot.dart' as _icrprucn;
import 'trips/trip_session.dart' as _i2oz3wwa;
import 'trips/trip_session_view.dart' as _ikiu9wi1;
import 'users/app_user.dart' as _iczy18ft;
import 'users/document_badge_item.dart' as _idk4o8fw;
import 'users/otp_request_response.dart' as _ini1oq6e;
import 'users/otp_session.dart' as _i90lu3vu;
import 'users/user_trust_profile.dart' as _inoib9gs;
import 'users/verification_exception.dart' as _ir3401rk;
import 'users/verification_record.dart' as _iimqsqho;
export 'bookings/driver_incoming_request_view.dart';
export 'bookings/driver_requests_snapshot.dart';
export 'bookings/funnel_request_item_view.dart';
export 'bookings/funnel_update_view.dart';
export 'bookings/ride_request.dart';
export 'bookings/ride_request_batch.dart';
export 'bookings/ride_request_target_input.dart';
export 'community/circle_membership.dart';
export 'community/circles_overview_view.dart';
export 'community/community_circle.dart';
export 'community/leaderboard_row.dart';
export 'community/referral_redemption.dart';
export 'community/user_habit_profile.dart';
export 'greetings/greeting.dart';
export 'rides/driver_route_view.dart';
export 'rides/match_search_result.dart';
export 'rides/morning_autopilot_view.dart';
export 'rides/offered_route.dart';
export 'rides/recurring_ride_plan.dart';
export 'rides/relay_seat_hold.dart';
export 'rides/ride_match_item.dart';
export 'rides/route_segment.dart';
export 'rides/route_stop.dart';
export 'rides/segment_display_info.dart';
export 'rides/waitlist_entry.dart';
export 'settlements/backup_swap_view.dart';
export 'settlements/cost_split_settlement.dart';
export 'settlements/cost_split_view.dart';
export 'settlements/demo_checkout_order_view.dart';
export 'settlements/driver_cancellation_event.dart';
export 'settlements/fare_dispute.dart';
export 'trips/masked_call_result.dart';
export 'trips/pickup_qr_view.dart';
export 'trips/safety_alert.dart';
export 'trips/sos_alert_response.dart';
export 'trips/trip_chat_message.dart';
export 'trips/trip_chat_snapshot.dart';
export 'trips/trip_session.dart';
export 'trips/trip_session_view.dart';
export 'users/app_user.dart';
export 'users/document_badge_item.dart';
export 'users/otp_request_response.dart';
export 'users/otp_session.dart';
export 'users/user_trust_profile.dart';
export 'users/verification_exception.dart';
export 'users/verification_record.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_in9pa99p.DriverIncomingRequestView>,
          _is.getType<_izui0z8t.DriverRequestsSnapshot>,
          _is.getType<_iinxgpe4.FunnelRequestItemView>,
          _is.getType<_ihu34pe1.FunnelUpdateView>,
          _is.getType<_ibkuwmgx.RideRequest>,
          _is.getType<_itixp0ed.RideRequestBatch>,
          _is.getType<_io305cse.RideRequestTargetInput>,
          _is.getType<_iett3sjy.CircleMembership>,
          _is.getType<_iywdsyka.CirclesOverviewView>,
          _is.getType<_ii8pub81.CommunityCircle>,
          _is.getType<_iubf8uc1.LeaderboardRow>,
          _is.getType<_iortcm8x.ReferralRedemption>,
          _is.getType<_iosl8b9k.UserHabitProfile>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i4iguv6r.DriverRouteView>,
          _is.getType<_i3rzaa82.MatchSearchResult>,
          _is.getType<_ihpbxkvw.MorningAutopilotView>,
          _is.getType<_i1r6ffr6.OfferedRoute>,
          _is.getType<_iefp6b0w.RecurringRidePlan>,
          _is.getType<_i6pijv0f.RelaySeatHold>,
          _is.getType<_ia6gjjqz.RideMatchItem>,
          _is.getType<_ikdjdm04.RouteSegment>,
          _is.getType<_iije0fd0.RouteStop>,
          _is.getType<_ir40jvm9.SegmentDisplayInfo>,
          _is.getType<_iiw8pz2m.WaitlistEntry>,
          _is.getType<_icb1vjjk.BackupSwapView>,
          _is.getType<_iaao5ap5.CostSplitSettlement>,
          _is.getType<_ir3gs379.CostSplitView>,
          _is.getType<_ioxyrpom.DemoCheckoutOrderView>,
          _is.getType<_ia9eey38.DriverCancellationEvent>,
          _is.getType<_isebeltq.FareDispute>,
          _is.getType<_i97gew9y.MaskedCallResult>,
          _is.getType<_ilw2yza6.PickupQrView>,
          _is.getType<_iujlptpl.SafetyAlert>,
          _is.getType<_i2gjgytw.SosAlertResponse>,
          _is.getType<_ix6y8xkm.TripChatMessage>,
          _is.getType<_icrprucn.TripChatSnapshot>,
          _is.getType<_i2oz3wwa.TripSession>,
          _is.getType<_ikiu9wi1.TripSessionView>,
          _is.getType<_iczy18ft.AppUser>,
          _is.getType<_idk4o8fw.DocumentBadgeItem>,
          _is.getType<_ini1oq6e.OtpRequestResponse>,
          _is.getType<_i90lu3vu.OtpSession>,
          _is.getType<_inoib9gs.UserTrustProfile>,
          _is.getType<_ir3401rk.VerificationException>,
          _is.getType<_iimqsqho.VerificationRecord>,
          _is.getType<_in9pa99p.DriverIncomingRequestView?>,
          _is.getType<_izui0z8t.DriverRequestsSnapshot?>,
          _is.getType<_iinxgpe4.FunnelRequestItemView?>,
          _is.getType<_ihu34pe1.FunnelUpdateView?>,
          _is.getType<_ibkuwmgx.RideRequest?>,
          _is.getType<_itixp0ed.RideRequestBatch?>,
          _is.getType<_io305cse.RideRequestTargetInput?>,
          _is.getType<_iett3sjy.CircleMembership?>,
          _is.getType<_iywdsyka.CirclesOverviewView?>,
          _is.getType<_ii8pub81.CommunityCircle?>,
          _is.getType<_iubf8uc1.LeaderboardRow?>,
          _is.getType<_iortcm8x.ReferralRedemption?>,
          _is.getType<_iosl8b9k.UserHabitProfile?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i4iguv6r.DriverRouteView?>,
          _is.getType<_i3rzaa82.MatchSearchResult?>,
          _is.getType<_ihpbxkvw.MorningAutopilotView?>,
          _is.getType<_i1r6ffr6.OfferedRoute?>,
          _is.getType<_iefp6b0w.RecurringRidePlan?>,
          _is.getType<_i6pijv0f.RelaySeatHold?>,
          _is.getType<_ia6gjjqz.RideMatchItem?>,
          _is.getType<_ikdjdm04.RouteSegment?>,
          _is.getType<_iije0fd0.RouteStop?>,
          _is.getType<_ir40jvm9.SegmentDisplayInfo?>,
          _is.getType<_iiw8pz2m.WaitlistEntry?>,
          _is.getType<_icb1vjjk.BackupSwapView?>,
          _is.getType<_iaao5ap5.CostSplitSettlement?>,
          _is.getType<_ir3gs379.CostSplitView?>,
          _is.getType<_ioxyrpom.DemoCheckoutOrderView?>,
          _is.getType<_ia9eey38.DriverCancellationEvent?>,
          _is.getType<_isebeltq.FareDispute?>,
          _is.getType<_i97gew9y.MaskedCallResult?>,
          _is.getType<_ilw2yza6.PickupQrView?>,
          _is.getType<_iujlptpl.SafetyAlert?>,
          _is.getType<_i2gjgytw.SosAlertResponse?>,
          _is.getType<_ix6y8xkm.TripChatMessage?>,
          _is.getType<_icrprucn.TripChatSnapshot?>,
          _is.getType<_i2oz3wwa.TripSession?>,
          _is.getType<_ikiu9wi1.TripSessionView?>,
          _is.getType<_iczy18ft.AppUser?>,
          _is.getType<_idk4o8fw.DocumentBadgeItem?>,
          _is.getType<_ini1oq6e.OtpRequestResponse?>,
          _is.getType<_i90lu3vu.OtpSession?>,
          _is.getType<_inoib9gs.UserTrustProfile?>,
          _is.getType<_ir3401rk.VerificationException?>,
          _is.getType<_iimqsqho.VerificationRecord?>,
          _is.getType<List<_idk4o8fw.DocumentBadgeItem>>,
          _is.getType<List<_in9pa99p.DriverIncomingRequestView>>,
          _is.getType<List<_iinxgpe4.FunnelRequestItemView>>,
          _is.getType<List<_ii8pub81.CommunityCircle>>,
          _is.getType<List<String>>,
          _is.getType<List<_iubf8uc1.LeaderboardRow>>,
          _is.getType<List<_ir40jvm9.SegmentDisplayInfo>>,
          _is.getType<List<_ia6gjjqz.RideMatchItem>>,
          _is.getType<List<_ix6y8xkm.TripChatMessage>>,
          _is.getType<List<_iije0fd0.RouteStop>>,
          _is.getType<List<_i8yrj6o4.RideRequestTargetInput>>,
          _is.getType<List<_iz0q75uf.DriverIncomingRequestView>>,
          _is.getType<List<_i2fa2g0r.RouteStop>>,
          _is.getType<List<_i2pe7btr.DriverRouteView>>,
          _is.getType<List<String>>,
          _is.getType<List<_ihxace6l.TripChatMessage>>,
          _is.getType<List<_i71bfpf7.AppUser>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'DriverIncomingRequestView',
          'DriverRequestsSnapshot',
          'FunnelRequestItemView',
          'FunnelUpdateView',
          'RideRequest',
          'RideRequestBatch',
          'RideRequestTargetInput',
          'CircleMembership',
          'CirclesOverviewView',
          'CommunityCircle',
          'LeaderboardRow',
          'ReferralRedemption',
          'UserHabitProfile',
          'Greeting',
          'DriverRouteView',
          'MatchSearchResult',
          'MorningAutopilotView',
          'OfferedRoute',
          'RecurringRidePlan',
          'RelaySeatHold',
          'RideMatchItem',
          'RouteSegment',
          'RouteStop',
          'SegmentDisplayInfo',
          'WaitlistEntry',
          'BackupSwapView',
          'CostSplitSettlement',
          'CostSplitView',
          'DemoCheckoutOrderView',
          'DriverCancellationEvent',
          'FareDispute',
          'MaskedCallResult',
          'PickupQrView',
          'SafetyAlert',
          'SosAlertResponse',
          'TripChatMessage',
          'TripChatSnapshot',
          'TripSession',
          'TripSessionView',
          'AppUser',
          'DocumentBadgeItem',
          'OtpRequestResponse',
          'OtpSession',
          'UserTrustProfile',
          'VerificationException',
          'VerificationRecord',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'orgName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rolePreference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'avatarInitials',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '100',
        ),
        _isp.ColumnDefinition(
          name: 'womenOnlyPreference',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'streakCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'points',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'referralCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContactName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContactPhone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user__email__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'circle_membership',
      dartName: 'CircleMembership',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'circleId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'roleLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'member\'',
        ),
        _isp.ColumnDefinition(
          name: 'referralCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'circle_membership_fk_0',
          columns: ['circleId'],
          referenceTable: 'community_circle',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'circle_membership_fk_1',
          columns: ['userId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'circle_membership__referralCode__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'referralCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'circle_membership_user_circle_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'circleId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'community_circle',
      dartName: 'CommunityCircle',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'domainSuffix',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'circleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalRides',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedCo2SavedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedMemberCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'community_circle__domainSuffix__unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'domainSuffix',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'cost_split_settlement',
      dartName: 'CostSplitSettlement',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bikeCategory',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'distanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'passengerCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalPeople',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleCostPerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'baseCostPerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'platformFeePerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalPerPassengerPerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalTripFarePerPassenger',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalPlatformFee',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'totalDriverPayout',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'nextPassengerPreviewFare',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'upiIdDemo',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'upiPayUri',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'paymentStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'paymentMethod',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'gatewayOrderId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'gatewayPaymentId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'gatewayStatus',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'upiRefLast4',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'markedPaidAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'confirmedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'cost_split_settlement_fk_0',
          columns: ['tripId'],
          referenceTable: 'trip_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'cost_split_settlement_fk_1',
          columns: ['requestId'],
          referenceTable: 'ride_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'cost_split_settlement_fk_2',
          columns: ['driverUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'cost_split_settlement_fk_3',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'cost_split_settlement_trip_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tripId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'driver_cancellation_event',
      dartName: 'DriverCancellationEvent',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'cancelledDriverId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isLateCancel',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'reliabilityDelta',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '-5',
        ),
        _isp.ColumnDefinition(
          name: 'backupRouteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'backupDriverName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'backupStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'driver_cancellation_event_fk_0',
          columns: ['cancelledDriverId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'driver_cancellation_event_fk_1',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'driver_cancel_trip_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tripId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'fare_dispute',
      dartName: 'FareDispute',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'settlementId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'raisedByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'plannedDistanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'actualDistanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'gpsCheckPassed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'adjustedFare',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'resolutionNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'fare_dispute_fk_0',
          columns: ['settlementId'],
          referenceTable: 'cost_split_settlement',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'fare_dispute_fk_1',
          columns: ['tripId'],
          referenceTable: 'trip_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'fare_dispute_fk_2',
          columns: ['raisedByUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'fare_dispute_settlement_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'settlementId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'offered_route',
      dartName: 'OfferedRoute',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'departureTimeLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'departureMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'repeatDays',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'totalSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedBaseFarePerKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'womenOnlyOnly',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'offered_route_fk_0',
          columns: ['driverUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'offered_route_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'otp_session',
      dartName: 'OtpSession',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'identifier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'otpCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isUsed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'otp_session_identifier_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'identifier',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'recurring_ride_plan',
      dartName: 'RecurringRidePlan',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'preferredMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'flexMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '15',
        ),
        _isp.ColumnDefinition(
          name: 'repeatDays',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'vehiclePref',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'any\'',
        ),
        _isp.ColumnDefinition(
          name: 'womenOnlyOnly',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'lastActionStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'lastActionDate',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'recurring_ride_plan_fk_0',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'recurring_ride_plan_rider_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riderUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'referral_redemption',
      dartName: 'ReferralRedemption',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'referrerUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'referredUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'circleId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'codeUsed',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bonusPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '50',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'referral_redemption_fk_0',
          columns: ['referrerUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'referral_redemption_fk_1',
          columns: ['referredUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'referral_redemption_fk_2',
          columns: ['circleId'],
          referenceTable: 'community_circle',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'referral_redemption_referred_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'referredUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'relay_seat_hold',
      dartName: 'RelaySeatHold',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'routeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startSegmentIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'endSegmentIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'labelNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'relay_seat_hold_fk_0',
          columns: ['routeId'],
          referenceTable: 'offered_route',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'relay_seat_hold_fk_1',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'relay_seat_hold_route_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'routeId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_request',
      dartName: 'RideRequest',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'batchId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'routeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'matchTier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pickupStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dropStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startSegmentIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'endSegmentIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupTimeLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedFare',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'meetPointNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'acceptanceProbability',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'acceptanceLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'acceptanceReason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'sent\'',
        ),
        _isp.ColumnDefinition(
          name: 'driverNote',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'relaySeatHoldId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_request_fk_0',
          columns: ['batchId'],
          referenceTable: 'ride_request_batch',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_request_fk_1',
          columns: ['routeId'],
          referenceTable: 'offered_route',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_request_fk_2',
          columns: ['driverUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_request_fk_3',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_request_batch_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'batchId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_request_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'ride_request_rider_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riderUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'ride_request_batch',
      dartName: 'RideRequestBatch',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'preferredMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'open\'',
        ),
        _isp.ColumnDefinition(
          name: 'confirmedRequestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'ride_request_batch_fk_0',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'ride_request_batch_rider_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riderUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'route_segment',
      dartName: 'RouteSegment',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'routeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sequenceIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'distanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'availableSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalSeats',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'segmentFareEstimate',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'route_segment_fk_0',
          columns: ['routeId'],
          referenceTable: 'offered_route',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'route_segment_route_seq_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'routeId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'sequenceIndex',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'safety_alert',
      dartName: 'SafetyAlert',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'triggeredByUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'alertType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'sos\'',
        ),
        _isp.ColumnDefinition(
          name: 'lat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'lng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'nearestStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'trustedContactName',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'trustedContactMasked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'note',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'resolvedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'safety_alert_fk_0',
          columns: ['tripId'],
          referenceTable: 'trip_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'safety_alert_fk_1',
          columns: ['triggeredByUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'safety_alert_trip_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tripId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'trip_chat_message',
      dartName: 'TripChatMessage',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'senderRole',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'body',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_chat_message_fk_0',
          columns: ['tripId'],
          referenceTable: 'trip_session',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_chat_message_fk_1',
          columns: ['senderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'trip_chat_message_trip_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tripId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'trip_session',
      dartName: 'TripSession',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'requestId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'batchId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'routeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'driverUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'riderUserId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'pickupStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dropStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'vehicleLabel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'vehiclePlateMasked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'tripStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'awaiting_pickup\'',
        ),
        _isp.ColumnDefinition(
          name: 'pickupQrSecret',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'currentStopIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'driverLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'driverLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'riderLat',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'riderLng',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedEtaMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'maskedLineDisplay',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'maskedLineActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'chatActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'gpsCheckPassed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'pickupVerifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_session_fk_0',
          columns: ['requestId'],
          referenceTable: 'ride_request',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_session_fk_1',
          columns: ['batchId'],
          referenceTable: 'ride_request_batch',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_session_fk_2',
          columns: ['routeId'],
          referenceTable: 'offered_route',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_session_fk_3',
          columns: ['driverUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'trip_session_fk_4',
          columns: ['riderUserId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'trip_session_request_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'requestId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'trip_session_driver_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'driverUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'trip_session_rider_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'riderUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_habit_profile',
      dartName: 'UserHabitProfile',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'currentWeekdayStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'longestWeekdayStreak',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalCompletedRides',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalPoints',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'estimatedCo2SavedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'badgesCsv',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'\'',
        ),
        _isp.ColumnDefinition(
          name: 'lastCompletedTripId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'lastRideDateKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'repeatReminderEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'repeatRouteLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'repeatTimeLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'user_habit_profile_fk_0',
          columns: ['userId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_habit_profile_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'verification_record',
      dartName: 'VerificationRecord',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'verificationMethod',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'phoneVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'emailVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'selfieVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'aadhaarStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'maskedAadhaarLast4',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dlStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'dlNumberMasked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'rcStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'none\'',
        ),
        _isp.ColumnDefinition(
          name: 'rcNumberMasked',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'orgDomain',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'verification_record_fk_0',
          columns: ['userId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'verification_record_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'waitlist_entry',
      dartName: 'WaitlistEntry',
      schema: 'public',
      module: 'hopalong',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'fromStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toStop',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'corridorTag',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'preferredMinutes',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'waitlist_entry_fk_0',
          columns: ['userId'],
          referenceTable: 'app_user',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'waitlist_user_corridor_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'corridorTag',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _in9pa99p.DriverIncomingRequestView) {
      return _in9pa99p.DriverIncomingRequestView.fromJson(data) as T;
    }
    if (t == _izui0z8t.DriverRequestsSnapshot) {
      return _izui0z8t.DriverRequestsSnapshot.fromJson(data) as T;
    }
    if (t == _iinxgpe4.FunnelRequestItemView) {
      return _iinxgpe4.FunnelRequestItemView.fromJson(data) as T;
    }
    if (t == _ihu34pe1.FunnelUpdateView) {
      return _ihu34pe1.FunnelUpdateView.fromJson(data) as T;
    }
    if (t == _ibkuwmgx.RideRequest) {
      return _ibkuwmgx.RideRequest.fromJson(data) as T;
    }
    if (t == _itixp0ed.RideRequestBatch) {
      return _itixp0ed.RideRequestBatch.fromJson(data) as T;
    }
    if (t == _io305cse.RideRequestTargetInput) {
      return _io305cse.RideRequestTargetInput.fromJson(data) as T;
    }
    if (t == _iett3sjy.CircleMembership) {
      return _iett3sjy.CircleMembership.fromJson(data) as T;
    }
    if (t == _iywdsyka.CirclesOverviewView) {
      return _iywdsyka.CirclesOverviewView.fromJson(data) as T;
    }
    if (t == _ii8pub81.CommunityCircle) {
      return _ii8pub81.CommunityCircle.fromJson(data) as T;
    }
    if (t == _iubf8uc1.LeaderboardRow) {
      return _iubf8uc1.LeaderboardRow.fromJson(data) as T;
    }
    if (t == _iortcm8x.ReferralRedemption) {
      return _iortcm8x.ReferralRedemption.fromJson(data) as T;
    }
    if (t == _iosl8b9k.UserHabitProfile) {
      return _iosl8b9k.UserHabitProfile.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i4iguv6r.DriverRouteView) {
      return _i4iguv6r.DriverRouteView.fromJson(data) as T;
    }
    if (t == _i3rzaa82.MatchSearchResult) {
      return _i3rzaa82.MatchSearchResult.fromJson(data) as T;
    }
    if (t == _ihpbxkvw.MorningAutopilotView) {
      return _ihpbxkvw.MorningAutopilotView.fromJson(data) as T;
    }
    if (t == _i1r6ffr6.OfferedRoute) {
      return _i1r6ffr6.OfferedRoute.fromJson(data) as T;
    }
    if (t == _iefp6b0w.RecurringRidePlan) {
      return _iefp6b0w.RecurringRidePlan.fromJson(data) as T;
    }
    if (t == _i6pijv0f.RelaySeatHold) {
      return _i6pijv0f.RelaySeatHold.fromJson(data) as T;
    }
    if (t == _ia6gjjqz.RideMatchItem) {
      return _ia6gjjqz.RideMatchItem.fromJson(data) as T;
    }
    if (t == _ikdjdm04.RouteSegment) {
      return _ikdjdm04.RouteSegment.fromJson(data) as T;
    }
    if (t == _iije0fd0.RouteStop) {
      return _iije0fd0.RouteStop.fromJson(data) as T;
    }
    if (t == _ir40jvm9.SegmentDisplayInfo) {
      return _ir40jvm9.SegmentDisplayInfo.fromJson(data) as T;
    }
    if (t == _iiw8pz2m.WaitlistEntry) {
      return _iiw8pz2m.WaitlistEntry.fromJson(data) as T;
    }
    if (t == _icb1vjjk.BackupSwapView) {
      return _icb1vjjk.BackupSwapView.fromJson(data) as T;
    }
    if (t == _iaao5ap5.CostSplitSettlement) {
      return _iaao5ap5.CostSplitSettlement.fromJson(data) as T;
    }
    if (t == _ir3gs379.CostSplitView) {
      return _ir3gs379.CostSplitView.fromJson(data) as T;
    }
    if (t == _ioxyrpom.DemoCheckoutOrderView) {
      return _ioxyrpom.DemoCheckoutOrderView.fromJson(data) as T;
    }
    if (t == _ia9eey38.DriverCancellationEvent) {
      return _ia9eey38.DriverCancellationEvent.fromJson(data) as T;
    }
    if (t == _isebeltq.FareDispute) {
      return _isebeltq.FareDispute.fromJson(data) as T;
    }
    if (t == _i97gew9y.MaskedCallResult) {
      return _i97gew9y.MaskedCallResult.fromJson(data) as T;
    }
    if (t == _ilw2yza6.PickupQrView) {
      return _ilw2yza6.PickupQrView.fromJson(data) as T;
    }
    if (t == _iujlptpl.SafetyAlert) {
      return _iujlptpl.SafetyAlert.fromJson(data) as T;
    }
    if (t == _i2gjgytw.SosAlertResponse) {
      return _i2gjgytw.SosAlertResponse.fromJson(data) as T;
    }
    if (t == _ix6y8xkm.TripChatMessage) {
      return _ix6y8xkm.TripChatMessage.fromJson(data) as T;
    }
    if (t == _icrprucn.TripChatSnapshot) {
      return _icrprucn.TripChatSnapshot.fromJson(data) as T;
    }
    if (t == _i2oz3wwa.TripSession) {
      return _i2oz3wwa.TripSession.fromJson(data) as T;
    }
    if (t == _ikiu9wi1.TripSessionView) {
      return _ikiu9wi1.TripSessionView.fromJson(data) as T;
    }
    if (t == _iczy18ft.AppUser) {
      return _iczy18ft.AppUser.fromJson(data) as T;
    }
    if (t == _idk4o8fw.DocumentBadgeItem) {
      return _idk4o8fw.DocumentBadgeItem.fromJson(data) as T;
    }
    if (t == _ini1oq6e.OtpRequestResponse) {
      return _ini1oq6e.OtpRequestResponse.fromJson(data) as T;
    }
    if (t == _i90lu3vu.OtpSession) {
      return _i90lu3vu.OtpSession.fromJson(data) as T;
    }
    if (t == _inoib9gs.UserTrustProfile) {
      return _inoib9gs.UserTrustProfile.fromJson(data) as T;
    }
    if (t == _ir3401rk.VerificationException) {
      return _ir3401rk.VerificationException.fromJson(data) as T;
    }
    if (t == _iimqsqho.VerificationRecord) {
      return _iimqsqho.VerificationRecord.fromJson(data) as T;
    }
    if (t == _is.getType<_in9pa99p.DriverIncomingRequestView?>()) {
      return (data != null
              ? _in9pa99p.DriverIncomingRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izui0z8t.DriverRequestsSnapshot?>()) {
      return (data != null
              ? _izui0z8t.DriverRequestsSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iinxgpe4.FunnelRequestItemView?>()) {
      return (data != null
              ? _iinxgpe4.FunnelRequestItemView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ihu34pe1.FunnelUpdateView?>()) {
      return (data != null ? _ihu34pe1.FunnelUpdateView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ibkuwmgx.RideRequest?>()) {
      return (data != null ? _ibkuwmgx.RideRequest.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_itixp0ed.RideRequestBatch?>()) {
      return (data != null ? _itixp0ed.RideRequestBatch.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_io305cse.RideRequestTargetInput?>()) {
      return (data != null
              ? _io305cse.RideRequestTargetInput.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iett3sjy.CircleMembership?>()) {
      return (data != null ? _iett3sjy.CircleMembership.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iywdsyka.CirclesOverviewView?>()) {
      return (data != null
              ? _iywdsyka.CirclesOverviewView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ii8pub81.CommunityCircle?>()) {
      return (data != null ? _ii8pub81.CommunityCircle.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iubf8uc1.LeaderboardRow?>()) {
      return (data != null ? _iubf8uc1.LeaderboardRow.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iortcm8x.ReferralRedemption?>()) {
      return (data != null ? _iortcm8x.ReferralRedemption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iosl8b9k.UserHabitProfile?>()) {
      return (data != null ? _iosl8b9k.UserHabitProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4iguv6r.DriverRouteView?>()) {
      return (data != null ? _i4iguv6r.DriverRouteView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3rzaa82.MatchSearchResult?>()) {
      return (data != null ? _i3rzaa82.MatchSearchResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihpbxkvw.MorningAutopilotView?>()) {
      return (data != null
              ? _ihpbxkvw.MorningAutopilotView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i1r6ffr6.OfferedRoute?>()) {
      return (data != null ? _i1r6ffr6.OfferedRoute.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iefp6b0w.RecurringRidePlan?>()) {
      return (data != null ? _iefp6b0w.RecurringRidePlan.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i6pijv0f.RelaySeatHold?>()) {
      return (data != null ? _i6pijv0f.RelaySeatHold.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ia6gjjqz.RideMatchItem?>()) {
      return (data != null ? _ia6gjjqz.RideMatchItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikdjdm04.RouteSegment?>()) {
      return (data != null ? _ikdjdm04.RouteSegment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iije0fd0.RouteStop?>()) {
      return (data != null ? _iije0fd0.RouteStop.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ir40jvm9.SegmentDisplayInfo?>()) {
      return (data != null ? _ir40jvm9.SegmentDisplayInfo.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iiw8pz2m.WaitlistEntry?>()) {
      return (data != null ? _iiw8pz2m.WaitlistEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icb1vjjk.BackupSwapView?>()) {
      return (data != null ? _icb1vjjk.BackupSwapView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iaao5ap5.CostSplitSettlement?>()) {
      return (data != null
              ? _iaao5ap5.CostSplitSettlement.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ir3gs379.CostSplitView?>()) {
      return (data != null ? _ir3gs379.CostSplitView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioxyrpom.DemoCheckoutOrderView?>()) {
      return (data != null
              ? _ioxyrpom.DemoCheckoutOrderView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ia9eey38.DriverCancellationEvent?>()) {
      return (data != null
              ? _ia9eey38.DriverCancellationEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isebeltq.FareDispute?>()) {
      return (data != null ? _isebeltq.FareDispute.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i97gew9y.MaskedCallResult?>()) {
      return (data != null ? _i97gew9y.MaskedCallResult.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilw2yza6.PickupQrView?>()) {
      return (data != null ? _ilw2yza6.PickupQrView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iujlptpl.SafetyAlert?>()) {
      return (data != null ? _iujlptpl.SafetyAlert.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2gjgytw.SosAlertResponse?>()) {
      return (data != null ? _i2gjgytw.SosAlertResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix6y8xkm.TripChatMessage?>()) {
      return (data != null ? _ix6y8xkm.TripChatMessage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icrprucn.TripChatSnapshot?>()) {
      return (data != null ? _icrprucn.TripChatSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2oz3wwa.TripSession?>()) {
      return (data != null ? _i2oz3wwa.TripSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikiu9wi1.TripSessionView?>()) {
      return (data != null ? _ikiu9wi1.TripSessionView.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idk4o8fw.DocumentBadgeItem?>()) {
      return (data != null ? _idk4o8fw.DocumentBadgeItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ini1oq6e.OtpRequestResponse?>()) {
      return (data != null ? _ini1oq6e.OtpRequestResponse.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i90lu3vu.OtpSession?>()) {
      return (data != null ? _i90lu3vu.OtpSession.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_inoib9gs.UserTrustProfile?>()) {
      return (data != null ? _inoib9gs.UserTrustProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir3401rk.VerificationException?>()) {
      return (data != null
              ? _ir3401rk.VerificationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iimqsqho.VerificationRecord?>()) {
      return (data != null ? _iimqsqho.VerificationRecord.fromJson(data) : null)
          as T;
    }
    if (t == List<_idk4o8fw.DocumentBadgeItem>) {
      return (data as List)
              .map((e) => deserialize<_idk4o8fw.DocumentBadgeItem>(e))
              .toList()
          as T;
    }
    if (t == List<_in9pa99p.DriverIncomingRequestView>) {
      return (data as List)
              .map((e) => deserialize<_in9pa99p.DriverIncomingRequestView>(e))
              .toList()
          as T;
    }
    if (t == List<_iinxgpe4.FunnelRequestItemView>) {
      return (data as List)
              .map((e) => deserialize<_iinxgpe4.FunnelRequestItemView>(e))
              .toList()
          as T;
    }
    if (t == List<_ii8pub81.CommunityCircle>) {
      return (data as List)
              .map((e) => deserialize<_ii8pub81.CommunityCircle>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iubf8uc1.LeaderboardRow>) {
      return (data as List)
              .map((e) => deserialize<_iubf8uc1.LeaderboardRow>(e))
              .toList()
          as T;
    }
    if (t == List<_ir40jvm9.SegmentDisplayInfo>) {
      return (data as List)
              .map((e) => deserialize<_ir40jvm9.SegmentDisplayInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_ia6gjjqz.RideMatchItem>) {
      return (data as List)
              .map((e) => deserialize<_ia6gjjqz.RideMatchItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ix6y8xkm.TripChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ix6y8xkm.TripChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_iije0fd0.RouteStop>) {
      return (data as List)
              .map((e) => deserialize<_iije0fd0.RouteStop>(e))
              .toList()
          as T;
    }
    if (t == List<_i8yrj6o4.RideRequestTargetInput>) {
      return (data as List)
              .map((e) => deserialize<_i8yrj6o4.RideRequestTargetInput>(e))
              .toList()
          as T;
    }
    if (t == List<_iz0q75uf.DriverIncomingRequestView>) {
      return (data as List)
              .map((e) => deserialize<_iz0q75uf.DriverIncomingRequestView>(e))
              .toList()
          as T;
    }
    if (t == List<_i2fa2g0r.RouteStop>) {
      return (data as List)
              .map((e) => deserialize<_i2fa2g0r.RouteStop>(e))
              .toList()
          as T;
    }
    if (t == List<_i2pe7btr.DriverRouteView>) {
      return (data as List)
              .map((e) => deserialize<_i2pe7btr.DriverRouteView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ihxace6l.TripChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ihxace6l.TripChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_i71bfpf7.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_i71bfpf7.AppUser>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _in9pa99p.DriverIncomingRequestView => 'DriverIncomingRequestView',
      _izui0z8t.DriverRequestsSnapshot => 'DriverRequestsSnapshot',
      _iinxgpe4.FunnelRequestItemView => 'FunnelRequestItemView',
      _ihu34pe1.FunnelUpdateView => 'FunnelUpdateView',
      _ibkuwmgx.RideRequest => 'RideRequest',
      _itixp0ed.RideRequestBatch => 'RideRequestBatch',
      _io305cse.RideRequestTargetInput => 'RideRequestTargetInput',
      _iett3sjy.CircleMembership => 'CircleMembership',
      _iywdsyka.CirclesOverviewView => 'CirclesOverviewView',
      _ii8pub81.CommunityCircle => 'CommunityCircle',
      _iubf8uc1.LeaderboardRow => 'LeaderboardRow',
      _iortcm8x.ReferralRedemption => 'ReferralRedemption',
      _iosl8b9k.UserHabitProfile => 'UserHabitProfile',
      _izw8z7ou.Greeting => 'Greeting',
      _i4iguv6r.DriverRouteView => 'DriverRouteView',
      _i3rzaa82.MatchSearchResult => 'MatchSearchResult',
      _ihpbxkvw.MorningAutopilotView => 'MorningAutopilotView',
      _i1r6ffr6.OfferedRoute => 'OfferedRoute',
      _iefp6b0w.RecurringRidePlan => 'RecurringRidePlan',
      _i6pijv0f.RelaySeatHold => 'RelaySeatHold',
      _ia6gjjqz.RideMatchItem => 'RideMatchItem',
      _ikdjdm04.RouteSegment => 'RouteSegment',
      _iije0fd0.RouteStop => 'RouteStop',
      _ir40jvm9.SegmentDisplayInfo => 'SegmentDisplayInfo',
      _iiw8pz2m.WaitlistEntry => 'WaitlistEntry',
      _icb1vjjk.BackupSwapView => 'BackupSwapView',
      _iaao5ap5.CostSplitSettlement => 'CostSplitSettlement',
      _ir3gs379.CostSplitView => 'CostSplitView',
      _ioxyrpom.DemoCheckoutOrderView => 'DemoCheckoutOrderView',
      _ia9eey38.DriverCancellationEvent => 'DriverCancellationEvent',
      _isebeltq.FareDispute => 'FareDispute',
      _i97gew9y.MaskedCallResult => 'MaskedCallResult',
      _ilw2yza6.PickupQrView => 'PickupQrView',
      _iujlptpl.SafetyAlert => 'SafetyAlert',
      _i2gjgytw.SosAlertResponse => 'SosAlertResponse',
      _ix6y8xkm.TripChatMessage => 'TripChatMessage',
      _icrprucn.TripChatSnapshot => 'TripChatSnapshot',
      _i2oz3wwa.TripSession => 'TripSession',
      _ikiu9wi1.TripSessionView => 'TripSessionView',
      _iczy18ft.AppUser => 'AppUser',
      _idk4o8fw.DocumentBadgeItem => 'DocumentBadgeItem',
      _ini1oq6e.OtpRequestResponse => 'OtpRequestResponse',
      _i90lu3vu.OtpSession => 'OtpSession',
      _inoib9gs.UserTrustProfile => 'UserTrustProfile',
      _ir3401rk.VerificationException => 'VerificationException',
      _iimqsqho.VerificationRecord => 'VerificationRecord',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('hopalong.', '');
    }

    switch (data) {
      case _in9pa99p.DriverIncomingRequestView():
        return 'DriverIncomingRequestView';
      case _izui0z8t.DriverRequestsSnapshot():
        return 'DriverRequestsSnapshot';
      case _iinxgpe4.FunnelRequestItemView():
        return 'FunnelRequestItemView';
      case _ihu34pe1.FunnelUpdateView():
        return 'FunnelUpdateView';
      case _ibkuwmgx.RideRequest():
        return 'RideRequest';
      case _itixp0ed.RideRequestBatch():
        return 'RideRequestBatch';
      case _io305cse.RideRequestTargetInput():
        return 'RideRequestTargetInput';
      case _iett3sjy.CircleMembership():
        return 'CircleMembership';
      case _iywdsyka.CirclesOverviewView():
        return 'CirclesOverviewView';
      case _ii8pub81.CommunityCircle():
        return 'CommunityCircle';
      case _iubf8uc1.LeaderboardRow():
        return 'LeaderboardRow';
      case _iortcm8x.ReferralRedemption():
        return 'ReferralRedemption';
      case _iosl8b9k.UserHabitProfile():
        return 'UserHabitProfile';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i4iguv6r.DriverRouteView():
        return 'DriverRouteView';
      case _i3rzaa82.MatchSearchResult():
        return 'MatchSearchResult';
      case _ihpbxkvw.MorningAutopilotView():
        return 'MorningAutopilotView';
      case _i1r6ffr6.OfferedRoute():
        return 'OfferedRoute';
      case _iefp6b0w.RecurringRidePlan():
        return 'RecurringRidePlan';
      case _i6pijv0f.RelaySeatHold():
        return 'RelaySeatHold';
      case _ia6gjjqz.RideMatchItem():
        return 'RideMatchItem';
      case _ikdjdm04.RouteSegment():
        return 'RouteSegment';
      case _iije0fd0.RouteStop():
        return 'RouteStop';
      case _ir40jvm9.SegmentDisplayInfo():
        return 'SegmentDisplayInfo';
      case _iiw8pz2m.WaitlistEntry():
        return 'WaitlistEntry';
      case _icb1vjjk.BackupSwapView():
        return 'BackupSwapView';
      case _iaao5ap5.CostSplitSettlement():
        return 'CostSplitSettlement';
      case _ir3gs379.CostSplitView():
        return 'CostSplitView';
      case _ioxyrpom.DemoCheckoutOrderView():
        return 'DemoCheckoutOrderView';
      case _ia9eey38.DriverCancellationEvent():
        return 'DriverCancellationEvent';
      case _isebeltq.FareDispute():
        return 'FareDispute';
      case _i97gew9y.MaskedCallResult():
        return 'MaskedCallResult';
      case _ilw2yza6.PickupQrView():
        return 'PickupQrView';
      case _iujlptpl.SafetyAlert():
        return 'SafetyAlert';
      case _i2gjgytw.SosAlertResponse():
        return 'SosAlertResponse';
      case _ix6y8xkm.TripChatMessage():
        return 'TripChatMessage';
      case _icrprucn.TripChatSnapshot():
        return 'TripChatSnapshot';
      case _i2oz3wwa.TripSession():
        return 'TripSession';
      case _ikiu9wi1.TripSessionView():
        return 'TripSessionView';
      case _iczy18ft.AppUser():
        return 'AppUser';
      case _idk4o8fw.DocumentBadgeItem():
        return 'DocumentBadgeItem';
      case _ini1oq6e.OtpRequestResponse():
        return 'OtpRequestResponse';
      case _i90lu3vu.OtpSession():
        return 'OtpSession';
      case _inoib9gs.UserTrustProfile():
        return 'UserTrustProfile';
      case _ir3401rk.VerificationException():
        return 'VerificationException';
      case _iimqsqho.VerificationRecord():
        return 'VerificationRecord';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'DriverIncomingRequestView') {
      return deserialize<_in9pa99p.DriverIncomingRequestView>(data['data']);
    }
    if (dataClassName == 'DriverRequestsSnapshot') {
      return deserialize<_izui0z8t.DriverRequestsSnapshot>(data['data']);
    }
    if (dataClassName == 'FunnelRequestItemView') {
      return deserialize<_iinxgpe4.FunnelRequestItemView>(data['data']);
    }
    if (dataClassName == 'FunnelUpdateView') {
      return deserialize<_ihu34pe1.FunnelUpdateView>(data['data']);
    }
    if (dataClassName == 'RideRequest') {
      return deserialize<_ibkuwmgx.RideRequest>(data['data']);
    }
    if (dataClassName == 'RideRequestBatch') {
      return deserialize<_itixp0ed.RideRequestBatch>(data['data']);
    }
    if (dataClassName == 'RideRequestTargetInput') {
      return deserialize<_io305cse.RideRequestTargetInput>(data['data']);
    }
    if (dataClassName == 'CircleMembership') {
      return deserialize<_iett3sjy.CircleMembership>(data['data']);
    }
    if (dataClassName == 'CirclesOverviewView') {
      return deserialize<_iywdsyka.CirclesOverviewView>(data['data']);
    }
    if (dataClassName == 'CommunityCircle') {
      return deserialize<_ii8pub81.CommunityCircle>(data['data']);
    }
    if (dataClassName == 'LeaderboardRow') {
      return deserialize<_iubf8uc1.LeaderboardRow>(data['data']);
    }
    if (dataClassName == 'ReferralRedemption') {
      return deserialize<_iortcm8x.ReferralRedemption>(data['data']);
    }
    if (dataClassName == 'UserHabitProfile') {
      return deserialize<_iosl8b9k.UserHabitProfile>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'DriverRouteView') {
      return deserialize<_i4iguv6r.DriverRouteView>(data['data']);
    }
    if (dataClassName == 'MatchSearchResult') {
      return deserialize<_i3rzaa82.MatchSearchResult>(data['data']);
    }
    if (dataClassName == 'MorningAutopilotView') {
      return deserialize<_ihpbxkvw.MorningAutopilotView>(data['data']);
    }
    if (dataClassName == 'OfferedRoute') {
      return deserialize<_i1r6ffr6.OfferedRoute>(data['data']);
    }
    if (dataClassName == 'RecurringRidePlan') {
      return deserialize<_iefp6b0w.RecurringRidePlan>(data['data']);
    }
    if (dataClassName == 'RelaySeatHold') {
      return deserialize<_i6pijv0f.RelaySeatHold>(data['data']);
    }
    if (dataClassName == 'RideMatchItem') {
      return deserialize<_ia6gjjqz.RideMatchItem>(data['data']);
    }
    if (dataClassName == 'RouteSegment') {
      return deserialize<_ikdjdm04.RouteSegment>(data['data']);
    }
    if (dataClassName == 'RouteStop') {
      return deserialize<_iije0fd0.RouteStop>(data['data']);
    }
    if (dataClassName == 'SegmentDisplayInfo') {
      return deserialize<_ir40jvm9.SegmentDisplayInfo>(data['data']);
    }
    if (dataClassName == 'WaitlistEntry') {
      return deserialize<_iiw8pz2m.WaitlistEntry>(data['data']);
    }
    if (dataClassName == 'BackupSwapView') {
      return deserialize<_icb1vjjk.BackupSwapView>(data['data']);
    }
    if (dataClassName == 'CostSplitSettlement') {
      return deserialize<_iaao5ap5.CostSplitSettlement>(data['data']);
    }
    if (dataClassName == 'CostSplitView') {
      return deserialize<_ir3gs379.CostSplitView>(data['data']);
    }
    if (dataClassName == 'DemoCheckoutOrderView') {
      return deserialize<_ioxyrpom.DemoCheckoutOrderView>(data['data']);
    }
    if (dataClassName == 'DriverCancellationEvent') {
      return deserialize<_ia9eey38.DriverCancellationEvent>(data['data']);
    }
    if (dataClassName == 'FareDispute') {
      return deserialize<_isebeltq.FareDispute>(data['data']);
    }
    if (dataClassName == 'MaskedCallResult') {
      return deserialize<_i97gew9y.MaskedCallResult>(data['data']);
    }
    if (dataClassName == 'PickupQrView') {
      return deserialize<_ilw2yza6.PickupQrView>(data['data']);
    }
    if (dataClassName == 'SafetyAlert') {
      return deserialize<_iujlptpl.SafetyAlert>(data['data']);
    }
    if (dataClassName == 'SosAlertResponse') {
      return deserialize<_i2gjgytw.SosAlertResponse>(data['data']);
    }
    if (dataClassName == 'TripChatMessage') {
      return deserialize<_ix6y8xkm.TripChatMessage>(data['data']);
    }
    if (dataClassName == 'TripChatSnapshot') {
      return deserialize<_icrprucn.TripChatSnapshot>(data['data']);
    }
    if (dataClassName == 'TripSession') {
      return deserialize<_i2oz3wwa.TripSession>(data['data']);
    }
    if (dataClassName == 'TripSessionView') {
      return deserialize<_ikiu9wi1.TripSessionView>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_iczy18ft.AppUser>(data['data']);
    }
    if (dataClassName == 'DocumentBadgeItem') {
      return deserialize<_idk4o8fw.DocumentBadgeItem>(data['data']);
    }
    if (dataClassName == 'OtpRequestResponse') {
      return deserialize<_ini1oq6e.OtpRequestResponse>(data['data']);
    }
    if (dataClassName == 'OtpSession') {
      return deserialize<_i90lu3vu.OtpSession>(data['data']);
    }
    if (dataClassName == 'UserTrustProfile') {
      return deserialize<_inoib9gs.UserTrustProfile>(data['data']);
    }
    if (dataClassName == 'VerificationException') {
      return deserialize<_ir3401rk.VerificationException>(data['data']);
    }
    if (dataClassName == 'VerificationRecord') {
      return deserialize<_iimqsqho.VerificationRecord>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('hopalong', this);
    _iacs.Protocol().registerHostProtocol('hopalong', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ibkuwmgx.RideRequest:
        return _ibkuwmgx.RideRequest.t;
      case _itixp0ed.RideRequestBatch:
        return _itixp0ed.RideRequestBatch.t;
      case _iett3sjy.CircleMembership:
        return _iett3sjy.CircleMembership.t;
      case _ii8pub81.CommunityCircle:
        return _ii8pub81.CommunityCircle.t;
      case _iortcm8x.ReferralRedemption:
        return _iortcm8x.ReferralRedemption.t;
      case _iosl8b9k.UserHabitProfile:
        return _iosl8b9k.UserHabitProfile.t;
      case _i1r6ffr6.OfferedRoute:
        return _i1r6ffr6.OfferedRoute.t;
      case _iefp6b0w.RecurringRidePlan:
        return _iefp6b0w.RecurringRidePlan.t;
      case _i6pijv0f.RelaySeatHold:
        return _i6pijv0f.RelaySeatHold.t;
      case _ikdjdm04.RouteSegment:
        return _ikdjdm04.RouteSegment.t;
      case _iiw8pz2m.WaitlistEntry:
        return _iiw8pz2m.WaitlistEntry.t;
      case _iaao5ap5.CostSplitSettlement:
        return _iaao5ap5.CostSplitSettlement.t;
      case _ia9eey38.DriverCancellationEvent:
        return _ia9eey38.DriverCancellationEvent.t;
      case _isebeltq.FareDispute:
        return _isebeltq.FareDispute.t;
      case _iujlptpl.SafetyAlert:
        return _iujlptpl.SafetyAlert.t;
      case _ix6y8xkm.TripChatMessage:
        return _ix6y8xkm.TripChatMessage.t;
      case _i2oz3wwa.TripSession:
        return _i2oz3wwa.TripSession.t;
      case _iczy18ft.AppUser:
        return _iczy18ft.AppUser.t;
      case _i90lu3vu.OtpSession:
        return _i90lu3vu.OtpSession.t;
      case _iimqsqho.VerificationRecord:
        return _iimqsqho.VerificationRecord.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'hopalong';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
