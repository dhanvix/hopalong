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
import 'package:hopalong_client/src/protocol/bookings/driver_incoming_request_view.dart'
    as _ij3d7mkg;
import 'package:hopalong_client/src/protocol/bookings/ride_request_target_input.dart'
    as _ii73xzzi;
import 'package:hopalong_client/src/protocol/rides/driver_route_view.dart'
    as _in5z45h5;
import 'package:hopalong_client/src/protocol/rides/route_stop.dart'
    as _icxlrkqn;
import 'package:hopalong_client/src/protocol/trips/trip_chat_message.dart'
    as _ia4adgrl;
import 'package:hopalong_client/src/protocol/users/app_user.dart' as _i0969ntb;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_in9pa99p.DriverIncomingRequestView>,
          _isc.getType<_izui0z8t.DriverRequestsSnapshot>,
          _isc.getType<_iinxgpe4.FunnelRequestItemView>,
          _isc.getType<_ihu34pe1.FunnelUpdateView>,
          _isc.getType<_ibkuwmgx.RideRequest>,
          _isc.getType<_itixp0ed.RideRequestBatch>,
          _isc.getType<_io305cse.RideRequestTargetInput>,
          _isc.getType<_iett3sjy.CircleMembership>,
          _isc.getType<_iywdsyka.CirclesOverviewView>,
          _isc.getType<_ii8pub81.CommunityCircle>,
          _isc.getType<_iubf8uc1.LeaderboardRow>,
          _isc.getType<_iortcm8x.ReferralRedemption>,
          _isc.getType<_iosl8b9k.UserHabitProfile>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i4iguv6r.DriverRouteView>,
          _isc.getType<_i3rzaa82.MatchSearchResult>,
          _isc.getType<_ihpbxkvw.MorningAutopilotView>,
          _isc.getType<_i1r6ffr6.OfferedRoute>,
          _isc.getType<_iefp6b0w.RecurringRidePlan>,
          _isc.getType<_i6pijv0f.RelaySeatHold>,
          _isc.getType<_ia6gjjqz.RideMatchItem>,
          _isc.getType<_ikdjdm04.RouteSegment>,
          _isc.getType<_iije0fd0.RouteStop>,
          _isc.getType<_ir40jvm9.SegmentDisplayInfo>,
          _isc.getType<_iiw8pz2m.WaitlistEntry>,
          _isc.getType<_icb1vjjk.BackupSwapView>,
          _isc.getType<_iaao5ap5.CostSplitSettlement>,
          _isc.getType<_ir3gs379.CostSplitView>,
          _isc.getType<_ioxyrpom.DemoCheckoutOrderView>,
          _isc.getType<_ia9eey38.DriverCancellationEvent>,
          _isc.getType<_isebeltq.FareDispute>,
          _isc.getType<_i97gew9y.MaskedCallResult>,
          _isc.getType<_ilw2yza6.PickupQrView>,
          _isc.getType<_iujlptpl.SafetyAlert>,
          _isc.getType<_i2gjgytw.SosAlertResponse>,
          _isc.getType<_ix6y8xkm.TripChatMessage>,
          _isc.getType<_icrprucn.TripChatSnapshot>,
          _isc.getType<_i2oz3wwa.TripSession>,
          _isc.getType<_ikiu9wi1.TripSessionView>,
          _isc.getType<_iczy18ft.AppUser>,
          _isc.getType<_idk4o8fw.DocumentBadgeItem>,
          _isc.getType<_ini1oq6e.OtpRequestResponse>,
          _isc.getType<_i90lu3vu.OtpSession>,
          _isc.getType<_inoib9gs.UserTrustProfile>,
          _isc.getType<_ir3401rk.VerificationException>,
          _isc.getType<_iimqsqho.VerificationRecord>,
          _isc.getType<_in9pa99p.DriverIncomingRequestView?>,
          _isc.getType<_izui0z8t.DriverRequestsSnapshot?>,
          _isc.getType<_iinxgpe4.FunnelRequestItemView?>,
          _isc.getType<_ihu34pe1.FunnelUpdateView?>,
          _isc.getType<_ibkuwmgx.RideRequest?>,
          _isc.getType<_itixp0ed.RideRequestBatch?>,
          _isc.getType<_io305cse.RideRequestTargetInput?>,
          _isc.getType<_iett3sjy.CircleMembership?>,
          _isc.getType<_iywdsyka.CirclesOverviewView?>,
          _isc.getType<_ii8pub81.CommunityCircle?>,
          _isc.getType<_iubf8uc1.LeaderboardRow?>,
          _isc.getType<_iortcm8x.ReferralRedemption?>,
          _isc.getType<_iosl8b9k.UserHabitProfile?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i4iguv6r.DriverRouteView?>,
          _isc.getType<_i3rzaa82.MatchSearchResult?>,
          _isc.getType<_ihpbxkvw.MorningAutopilotView?>,
          _isc.getType<_i1r6ffr6.OfferedRoute?>,
          _isc.getType<_iefp6b0w.RecurringRidePlan?>,
          _isc.getType<_i6pijv0f.RelaySeatHold?>,
          _isc.getType<_ia6gjjqz.RideMatchItem?>,
          _isc.getType<_ikdjdm04.RouteSegment?>,
          _isc.getType<_iije0fd0.RouteStop?>,
          _isc.getType<_ir40jvm9.SegmentDisplayInfo?>,
          _isc.getType<_iiw8pz2m.WaitlistEntry?>,
          _isc.getType<_icb1vjjk.BackupSwapView?>,
          _isc.getType<_iaao5ap5.CostSplitSettlement?>,
          _isc.getType<_ir3gs379.CostSplitView?>,
          _isc.getType<_ioxyrpom.DemoCheckoutOrderView?>,
          _isc.getType<_ia9eey38.DriverCancellationEvent?>,
          _isc.getType<_isebeltq.FareDispute?>,
          _isc.getType<_i97gew9y.MaskedCallResult?>,
          _isc.getType<_ilw2yza6.PickupQrView?>,
          _isc.getType<_iujlptpl.SafetyAlert?>,
          _isc.getType<_i2gjgytw.SosAlertResponse?>,
          _isc.getType<_ix6y8xkm.TripChatMessage?>,
          _isc.getType<_icrprucn.TripChatSnapshot?>,
          _isc.getType<_i2oz3wwa.TripSession?>,
          _isc.getType<_ikiu9wi1.TripSessionView?>,
          _isc.getType<_iczy18ft.AppUser?>,
          _isc.getType<_idk4o8fw.DocumentBadgeItem?>,
          _isc.getType<_ini1oq6e.OtpRequestResponse?>,
          _isc.getType<_i90lu3vu.OtpSession?>,
          _isc.getType<_inoib9gs.UserTrustProfile?>,
          _isc.getType<_ir3401rk.VerificationException?>,
          _isc.getType<_iimqsqho.VerificationRecord?>,
          _isc.getType<List<_idk4o8fw.DocumentBadgeItem>>,
          _isc.getType<List<_in9pa99p.DriverIncomingRequestView>>,
          _isc.getType<List<_iinxgpe4.FunnelRequestItemView>>,
          _isc.getType<List<_ii8pub81.CommunityCircle>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iubf8uc1.LeaderboardRow>>,
          _isc.getType<List<_ir40jvm9.SegmentDisplayInfo>>,
          _isc.getType<List<_ia6gjjqz.RideMatchItem>>,
          _isc.getType<List<_ix6y8xkm.TripChatMessage>>,
          _isc.getType<List<_iije0fd0.RouteStop>>,
          _isc.getType<List<_ii73xzzi.RideRequestTargetInput>>,
          _isc.getType<List<_ij3d7mkg.DriverIncomingRequestView>>,
          _isc.getType<List<_icxlrkqn.RouteStop>>,
          _isc.getType<List<_in5z45h5.DriverRouteView>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ia4adgrl.TripChatMessage>>,
          _isc.getType<List<_i0969ntb.AppUser>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_in9pa99p.DriverIncomingRequestView?>()) {
      return (data != null
              ? _in9pa99p.DriverIncomingRequestView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izui0z8t.DriverRequestsSnapshot?>()) {
      return (data != null
              ? _izui0z8t.DriverRequestsSnapshot.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iinxgpe4.FunnelRequestItemView?>()) {
      return (data != null
              ? _iinxgpe4.FunnelRequestItemView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihu34pe1.FunnelUpdateView?>()) {
      return (data != null ? _ihu34pe1.FunnelUpdateView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibkuwmgx.RideRequest?>()) {
      return (data != null ? _ibkuwmgx.RideRequest.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itixp0ed.RideRequestBatch?>()) {
      return (data != null ? _itixp0ed.RideRequestBatch.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_io305cse.RideRequestTargetInput?>()) {
      return (data != null
              ? _io305cse.RideRequestTargetInput.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iett3sjy.CircleMembership?>()) {
      return (data != null ? _iett3sjy.CircleMembership.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iywdsyka.CirclesOverviewView?>()) {
      return (data != null
              ? _iywdsyka.CirclesOverviewView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii8pub81.CommunityCircle?>()) {
      return (data != null ? _ii8pub81.CommunityCircle.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iubf8uc1.LeaderboardRow?>()) {
      return (data != null ? _iubf8uc1.LeaderboardRow.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iortcm8x.ReferralRedemption?>()) {
      return (data != null ? _iortcm8x.ReferralRedemption.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iosl8b9k.UserHabitProfile?>()) {
      return (data != null ? _iosl8b9k.UserHabitProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i4iguv6r.DriverRouteView?>()) {
      return (data != null ? _i4iguv6r.DriverRouteView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3rzaa82.MatchSearchResult?>()) {
      return (data != null ? _i3rzaa82.MatchSearchResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihpbxkvw.MorningAutopilotView?>()) {
      return (data != null
              ? _ihpbxkvw.MorningAutopilotView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i1r6ffr6.OfferedRoute?>()) {
      return (data != null ? _i1r6ffr6.OfferedRoute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iefp6b0w.RecurringRidePlan?>()) {
      return (data != null ? _iefp6b0w.RecurringRidePlan.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6pijv0f.RelaySeatHold?>()) {
      return (data != null ? _i6pijv0f.RelaySeatHold.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ia6gjjqz.RideMatchItem?>()) {
      return (data != null ? _ia6gjjqz.RideMatchItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikdjdm04.RouteSegment?>()) {
      return (data != null ? _ikdjdm04.RouteSegment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iije0fd0.RouteStop?>()) {
      return (data != null ? _iije0fd0.RouteStop.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir40jvm9.SegmentDisplayInfo?>()) {
      return (data != null ? _ir40jvm9.SegmentDisplayInfo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iiw8pz2m.WaitlistEntry?>()) {
      return (data != null ? _iiw8pz2m.WaitlistEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icb1vjjk.BackupSwapView?>()) {
      return (data != null ? _icb1vjjk.BackupSwapView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iaao5ap5.CostSplitSettlement?>()) {
      return (data != null
              ? _iaao5ap5.CostSplitSettlement.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ir3gs379.CostSplitView?>()) {
      return (data != null ? _ir3gs379.CostSplitView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioxyrpom.DemoCheckoutOrderView?>()) {
      return (data != null
              ? _ioxyrpom.DemoCheckoutOrderView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ia9eey38.DriverCancellationEvent?>()) {
      return (data != null
              ? _ia9eey38.DriverCancellationEvent.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isebeltq.FareDispute?>()) {
      return (data != null ? _isebeltq.FareDispute.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i97gew9y.MaskedCallResult?>()) {
      return (data != null ? _i97gew9y.MaskedCallResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilw2yza6.PickupQrView?>()) {
      return (data != null ? _ilw2yza6.PickupQrView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iujlptpl.SafetyAlert?>()) {
      return (data != null ? _iujlptpl.SafetyAlert.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2gjgytw.SosAlertResponse?>()) {
      return (data != null ? _i2gjgytw.SosAlertResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix6y8xkm.TripChatMessage?>()) {
      return (data != null ? _ix6y8xkm.TripChatMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icrprucn.TripChatSnapshot?>()) {
      return (data != null ? _icrprucn.TripChatSnapshot.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2oz3wwa.TripSession?>()) {
      return (data != null ? _i2oz3wwa.TripSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikiu9wi1.TripSessionView?>()) {
      return (data != null ? _ikiu9wi1.TripSessionView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iczy18ft.AppUser?>()) {
      return (data != null ? _iczy18ft.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idk4o8fw.DocumentBadgeItem?>()) {
      return (data != null ? _idk4o8fw.DocumentBadgeItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ini1oq6e.OtpRequestResponse?>()) {
      return (data != null ? _ini1oq6e.OtpRequestResponse.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i90lu3vu.OtpSession?>()) {
      return (data != null ? _i90lu3vu.OtpSession.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_inoib9gs.UserTrustProfile?>()) {
      return (data != null ? _inoib9gs.UserTrustProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir3401rk.VerificationException?>()) {
      return (data != null
              ? _ir3401rk.VerificationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iimqsqho.VerificationRecord?>()) {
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
    if (t == List<_ii73xzzi.RideRequestTargetInput>) {
      return (data as List)
              .map((e) => deserialize<_ii73xzzi.RideRequestTargetInput>(e))
              .toList()
          as T;
    }
    if (t == List<_ij3d7mkg.DriverIncomingRequestView>) {
      return (data as List)
              .map((e) => deserialize<_ij3d7mkg.DriverIncomingRequestView>(e))
              .toList()
          as T;
    }
    if (t == List<_icxlrkqn.RouteStop>) {
      return (data as List)
              .map((e) => deserialize<_icxlrkqn.RouteStop>(e))
              .toList()
          as T;
    }
    if (t == List<_in5z45h5.DriverRouteView>) {
      return (data as List)
              .map((e) => deserialize<_in5z45h5.DriverRouteView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ia4adgrl.TripChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ia4adgrl.TripChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_i0969ntb.AppUser>) {
      return (data as List)
              .map((e) => deserialize<_i0969ntb.AppUser>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('hopalong', this);
    _iacc.Protocol().registerHostProtocol('hopalong', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
