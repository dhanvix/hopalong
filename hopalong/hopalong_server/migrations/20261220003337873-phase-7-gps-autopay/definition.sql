BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class AppUser as table app_user
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "phone" text NOT NULL,
    "email" text NOT NULL,
    "orgName" text NOT NULL,
    "rolePreference" text NOT NULL,
    "avatarInitials" text NOT NULL,
    "reliabilityScore" bigint NOT NULL DEFAULT 100,
    "womenOnlyPreference" boolean NOT NULL DEFAULT false,
    "streakCount" bigint NOT NULL DEFAULT 0,
    "points" bigint NOT NULL DEFAULT 0,
    "referralCode" text NOT NULL,
    "emergencyContactName" text NOT NULL,
    "emergencyContactPhone" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "app_user__email__unique_idx" ON "app_user" USING btree ("email");

--
-- Class CircleMembership as table circle_membership
--
CREATE TABLE "circle_membership" (
    "id" bigserial PRIMARY KEY,
    "circleId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "roleLabel" text NOT NULL DEFAULT 'member'::text,
    "referralCode" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "circle_membership__referralCode__unique_idx" ON "circle_membership" USING btree ("referralCode");
CREATE UNIQUE INDEX "circle_membership_user_circle_idx" ON "circle_membership" USING btree ("userId", "circleId");

--
-- Class CommunityCircle as table community_circle
--
CREATE TABLE "community_circle" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "domainSuffix" text NOT NULL,
    "circleType" text NOT NULL,
    "totalRides" bigint NOT NULL DEFAULT 0,
    "estimatedCo2SavedKg" double precision NOT NULL DEFAULT 0.0,
    "verifiedMemberCount" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "community_circle__domainSuffix__unique_idx" ON "community_circle" USING btree ("domainSuffix");

--
-- Class CostSplitSettlement as table cost_split_settlement
--
CREATE TABLE "cost_split_settlement" (
    "id" bigserial PRIMARY KEY,
    "tripId" bigint NOT NULL,
    "requestId" bigint NOT NULL,
    "driverUserId" bigint NOT NULL,
    "riderUserId" bigint NOT NULL,
    "vehicleType" text NOT NULL,
    "bikeCategory" text,
    "distanceKm" double precision NOT NULL,
    "passengerCount" bigint NOT NULL,
    "totalPeople" bigint NOT NULL,
    "vehicleCostPerKm" double precision NOT NULL,
    "baseCostPerKm" double precision NOT NULL,
    "platformFeePerKm" double precision NOT NULL,
    "totalPerPassengerPerKm" double precision NOT NULL,
    "totalTripFarePerPassenger" double precision NOT NULL,
    "totalPlatformFee" double precision NOT NULL,
    "totalDriverPayout" double precision NOT NULL,
    "nextPassengerPreviewFare" double precision,
    "upiIdDemo" text NOT NULL,
    "upiPayUri" text NOT NULL,
    "paymentStatus" text NOT NULL DEFAULT 'pending'::text,
    "paymentMethod" text,
    "gatewayOrderId" text,
    "gatewayPaymentId" text,
    "gatewayStatus" text,
    "upiRefLast4" text,
    "markedPaidAt" timestamp without time zone,
    "confirmedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "cost_split_settlement_trip_idx" ON "cost_split_settlement" USING btree ("tripId");

--
-- Class DriverCancellationEvent as table driver_cancellation_event
--
CREATE TABLE "driver_cancellation_event" (
    "id" bigserial PRIMARY KEY,
    "tripId" bigint,
    "requestId" bigint NOT NULL,
    "cancelledDriverId" bigint NOT NULL,
    "riderUserId" bigint NOT NULL,
    "reason" text NOT NULL,
    "isLateCancel" boolean NOT NULL DEFAULT true,
    "reliabilityDelta" bigint NOT NULL DEFAULT -5,
    "backupRouteId" bigint,
    "backupDriverName" text,
    "backupStatus" text NOT NULL DEFAULT 'none'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "driver_cancel_trip_idx" ON "driver_cancellation_event" USING btree ("tripId");

--
-- Class FareDispute as table fare_dispute
--
CREATE TABLE "fare_dispute" (
    "id" bigserial PRIMARY KEY,
    "settlementId" bigint NOT NULL,
    "tripId" bigint NOT NULL,
    "raisedByUserId" bigint NOT NULL,
    "reason" text NOT NULL,
    "plannedDistanceKm" double precision NOT NULL,
    "actualDistanceKm" double precision NOT NULL,
    "gpsCheckPassed" boolean NOT NULL,
    "status" text NOT NULL DEFAULT 'open'::text,
    "adjustedFare" double precision,
    "resolutionNote" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "fare_dispute_settlement_idx" ON "fare_dispute" USING btree ("settlementId");

--
-- Class OfferedRoute as table offered_route
--
CREATE TABLE "offered_route" (
    "id" bigserial PRIMARY KEY,
    "driverUserId" bigint NOT NULL,
    "title" text NOT NULL,
    "vehicleType" text NOT NULL,
    "departureTimeLabel" text NOT NULL,
    "departureMinutes" bigint NOT NULL,
    "repeatDays" text NOT NULL,
    "totalSeats" bigint NOT NULL,
    "estimatedBaseFarePerKm" double precision NOT NULL,
    "womenOnlyOnly" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE INDEX "offered_route_driver_idx" ON "offered_route" USING btree ("driverUserId");

--
-- Class OtpSession as table otp_session
--
CREATE TABLE "otp_session" (
    "id" bigserial PRIMARY KEY,
    "identifier" text NOT NULL,
    "otpCode" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "isUsed" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE INDEX "otp_session_identifier_idx" ON "otp_session" USING btree ("identifier");

--
-- Class RecurringRidePlan as table recurring_ride_plan
--
CREATE TABLE "recurring_ride_plan" (
    "id" bigserial PRIMARY KEY,
    "riderUserId" bigint NOT NULL,
    "fromStop" text NOT NULL,
    "toStop" text NOT NULL,
    "preferredMinutes" bigint NOT NULL,
    "flexMinutes" bigint NOT NULL DEFAULT 15,
    "repeatDays" text NOT NULL,
    "vehiclePref" text NOT NULL DEFAULT 'any'::text,
    "womenOnlyOnly" boolean NOT NULL DEFAULT false,
    "lastActionStatus" text NOT NULL DEFAULT 'pending'::text,
    "lastActionDate" text,
    "isActive" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE INDEX "recurring_ride_plan_rider_idx" ON "recurring_ride_plan" USING btree ("riderUserId");

--
-- Class ReferralRedemption as table referral_redemption
--
CREATE TABLE "referral_redemption" (
    "id" bigserial PRIMARY KEY,
    "referrerUserId" bigint NOT NULL,
    "referredUserId" bigint NOT NULL,
    "circleId" bigint NOT NULL,
    "codeUsed" text NOT NULL,
    "bonusPoints" bigint NOT NULL DEFAULT 50,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "referral_redemption_referred_idx" ON "referral_redemption" USING btree ("referredUserId");

--
-- Class RelaySeatHold as table relay_seat_hold
--
CREATE TABLE "relay_seat_hold" (
    "id" bigserial PRIMARY KEY,
    "routeId" bigint NOT NULL,
    "riderUserId" bigint NOT NULL,
    "fromStop" text NOT NULL,
    "toStop" text NOT NULL,
    "startSegmentIndex" bigint NOT NULL,
    "endSegmentIndex" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'active'::text,
    "labelNote" text
);

-- Indexes
CREATE INDEX "relay_seat_hold_route_idx" ON "relay_seat_hold" USING btree ("routeId");

--
-- Class RideRequest as table ride_request
--
CREATE TABLE "ride_request" (
    "id" bigserial PRIMARY KEY,
    "batchId" bigint NOT NULL,
    "routeId" bigint NOT NULL,
    "driverUserId" bigint NOT NULL,
    "riderUserId" bigint NOT NULL,
    "matchTier" text NOT NULL,
    "pickupStop" text NOT NULL,
    "dropStop" text NOT NULL,
    "startSegmentIndex" bigint NOT NULL,
    "endSegmentIndex" bigint NOT NULL,
    "pickupTimeLabel" text NOT NULL,
    "estimatedFare" double precision NOT NULL,
    "meetPointNote" text,
    "acceptanceProbability" bigint NOT NULL,
    "acceptanceLabel" text NOT NULL,
    "acceptanceReason" text NOT NULL,
    "status" text NOT NULL DEFAULT 'sent'::text,
    "driverNote" text,
    "relaySeatHoldId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_request_batch_idx" ON "ride_request" USING btree ("batchId");
CREATE INDEX "ride_request_driver_idx" ON "ride_request" USING btree ("driverUserId");
CREATE INDEX "ride_request_rider_idx" ON "ride_request" USING btree ("riderUserId");

--
-- Class RideRequestBatch as table ride_request_batch
--
CREATE TABLE "ride_request_batch" (
    "id" bigserial PRIMARY KEY,
    "riderUserId" bigint NOT NULL,
    "fromStop" text NOT NULL,
    "toStop" text NOT NULL,
    "preferredMinutes" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'open'::text,
    "confirmedRequestId" bigint,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_request_batch_rider_idx" ON "ride_request_batch" USING btree ("riderUserId");

--
-- Class RouteSegment as table route_segment
--
CREATE TABLE "route_segment" (
    "id" bigserial PRIMARY KEY,
    "routeId" bigint NOT NULL,
    "sequenceIndex" bigint NOT NULL,
    "fromStop" text NOT NULL,
    "toStop" text NOT NULL,
    "distanceKm" double precision NOT NULL,
    "estimatedMinutes" bigint NOT NULL,
    "availableSeats" bigint NOT NULL,
    "totalSeats" bigint NOT NULL,
    "segmentFareEstimate" double precision NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "route_segment_route_seq_idx" ON "route_segment" USING btree ("routeId", "sequenceIndex");

--
-- Class SafetyAlert as table safety_alert
--
CREATE TABLE "safety_alert" (
    "id" bigserial PRIMARY KEY,
    "tripId" bigint NOT NULL,
    "triggeredByUserId" bigint NOT NULL,
    "alertType" text NOT NULL DEFAULT 'sos'::text,
    "lat" double precision NOT NULL,
    "lng" double precision NOT NULL,
    "nearestStop" text NOT NULL,
    "trustedContactName" text,
    "trustedContactMasked" text,
    "note" text,
    "status" text NOT NULL DEFAULT 'active'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "resolvedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "safety_alert_trip_idx" ON "safety_alert" USING btree ("tripId");

--
-- Class TripChatMessage as table trip_chat_message
--
CREATE TABLE "trip_chat_message" (
    "id" bigserial PRIMARY KEY,
    "tripId" bigint NOT NULL,
    "senderUserId" bigint NOT NULL,
    "senderRole" text NOT NULL,
    "body" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "trip_chat_message_trip_idx" ON "trip_chat_message" USING btree ("tripId");

--
-- Class TripSession as table trip_session
--
CREATE TABLE "trip_session" (
    "id" bigserial PRIMARY KEY,
    "requestId" bigint NOT NULL,
    "batchId" bigint NOT NULL,
    "routeId" bigint NOT NULL,
    "driverUserId" bigint NOT NULL,
    "riderUserId" bigint NOT NULL,
    "pickupStop" text NOT NULL,
    "dropStop" text NOT NULL,
    "vehicleLabel" text NOT NULL,
    "vehiclePlateMasked" text,
    "tripStatus" text NOT NULL DEFAULT 'awaiting_pickup'::text,
    "pickupQrSecret" text,
    "currentStopIndex" bigint NOT NULL DEFAULT 0,
    "driverLat" double precision NOT NULL,
    "driverLng" double precision NOT NULL,
    "riderLat" double precision NOT NULL,
    "riderLng" double precision NOT NULL,
    "estimatedEtaMinutes" bigint NOT NULL DEFAULT 0,
    "maskedLineDisplay" text NOT NULL,
    "maskedLineActive" boolean NOT NULL DEFAULT true,
    "chatActive" boolean NOT NULL DEFAULT true,
    "gpsCheckPassed" boolean NOT NULL DEFAULT false,
    "pickupVerifiedAt" timestamp without time zone,
    "startedAt" timestamp without time zone,
    "completedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "trip_session_request_id_idx" ON "trip_session" USING btree ("requestId");
CREATE INDEX "trip_session_driver_idx" ON "trip_session" USING btree ("driverUserId");
CREATE INDEX "trip_session_rider_idx" ON "trip_session" USING btree ("riderUserId");

--
-- Class UserHabitProfile as table user_habit_profile
--
CREATE TABLE "user_habit_profile" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "currentWeekdayStreak" bigint NOT NULL DEFAULT 0,
    "longestWeekdayStreak" bigint NOT NULL DEFAULT 0,
    "totalCompletedRides" bigint NOT NULL DEFAULT 0,
    "totalPoints" bigint NOT NULL DEFAULT 0,
    "estimatedCo2SavedKg" double precision NOT NULL DEFAULT 0.0,
    "badgesCsv" text NOT NULL DEFAULT ''::text,
    "lastCompletedTripId" bigint,
    "lastRideDateKey" text,
    "repeatReminderEnabled" boolean NOT NULL DEFAULT true,
    "repeatRouteLabel" text,
    "repeatTimeLabel" text,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_habit_profile_user_idx" ON "user_habit_profile" USING btree ("userId");

--
-- Class VerificationRecord as table verification_record
--
CREATE TABLE "verification_record" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "verificationMethod" text NOT NULL DEFAULT 'none'::text,
    "phoneVerified" boolean NOT NULL DEFAULT false,
    "emailVerified" boolean NOT NULL DEFAULT false,
    "selfieVerified" boolean NOT NULL DEFAULT false,
    "aadhaarStatus" text NOT NULL DEFAULT 'none'::text,
    "maskedAadhaarLast4" text,
    "dlStatus" text NOT NULL DEFAULT 'none'::text,
    "dlNumberMasked" text,
    "rcStatus" text NOT NULL DEFAULT 'none'::text,
    "rcNumberMasked" text,
    "orgDomain" text,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "verification_record_user_id_idx" ON "verification_record" USING btree ("userId");

--
-- Class WaitlistEntry as table waitlist_entry
--
CREATE TABLE "waitlist_entry" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "fromStop" text NOT NULL,
    "toStop" text NOT NULL,
    "corridorTag" text NOT NULL,
    "preferredMinutes" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "waitlist_user_corridor_idx" ON "waitlist_entry" USING btree ("userId", "corridorTag");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "circle_membership" table
--
ALTER TABLE ONLY "circle_membership"
    ADD CONSTRAINT "circle_membership_fk_0"
    FOREIGN KEY("circleId")
    REFERENCES "community_circle"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "circle_membership"
    ADD CONSTRAINT "circle_membership_fk_1"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "cost_split_settlement" table
--
ALTER TABLE ONLY "cost_split_settlement"
    ADD CONSTRAINT "cost_split_settlement_fk_0"
    FOREIGN KEY("tripId")
    REFERENCES "trip_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "cost_split_settlement"
    ADD CONSTRAINT "cost_split_settlement_fk_1"
    FOREIGN KEY("requestId")
    REFERENCES "ride_request"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "cost_split_settlement"
    ADD CONSTRAINT "cost_split_settlement_fk_2"
    FOREIGN KEY("driverUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "cost_split_settlement"
    ADD CONSTRAINT "cost_split_settlement_fk_3"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "driver_cancellation_event" table
--
ALTER TABLE ONLY "driver_cancellation_event"
    ADD CONSTRAINT "driver_cancellation_event_fk_0"
    FOREIGN KEY("cancelledDriverId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "driver_cancellation_event"
    ADD CONSTRAINT "driver_cancellation_event_fk_1"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "fare_dispute" table
--
ALTER TABLE ONLY "fare_dispute"
    ADD CONSTRAINT "fare_dispute_fk_0"
    FOREIGN KEY("settlementId")
    REFERENCES "cost_split_settlement"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "fare_dispute"
    ADD CONSTRAINT "fare_dispute_fk_1"
    FOREIGN KEY("tripId")
    REFERENCES "trip_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "fare_dispute"
    ADD CONSTRAINT "fare_dispute_fk_2"
    FOREIGN KEY("raisedByUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "offered_route" table
--
ALTER TABLE ONLY "offered_route"
    ADD CONSTRAINT "offered_route_fk_0"
    FOREIGN KEY("driverUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "recurring_ride_plan" table
--
ALTER TABLE ONLY "recurring_ride_plan"
    ADD CONSTRAINT "recurring_ride_plan_fk_0"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "referral_redemption" table
--
ALTER TABLE ONLY "referral_redemption"
    ADD CONSTRAINT "referral_redemption_fk_0"
    FOREIGN KEY("referrerUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "referral_redemption"
    ADD CONSTRAINT "referral_redemption_fk_1"
    FOREIGN KEY("referredUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "referral_redemption"
    ADD CONSTRAINT "referral_redemption_fk_2"
    FOREIGN KEY("circleId")
    REFERENCES "community_circle"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "relay_seat_hold" table
--
ALTER TABLE ONLY "relay_seat_hold"
    ADD CONSTRAINT "relay_seat_hold_fk_0"
    FOREIGN KEY("routeId")
    REFERENCES "offered_route"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "relay_seat_hold"
    ADD CONSTRAINT "relay_seat_hold_fk_1"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_request" table
--
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_0"
    FOREIGN KEY("batchId")
    REFERENCES "ride_request_batch"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_1"
    FOREIGN KEY("routeId")
    REFERENCES "offered_route"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_2"
    FOREIGN KEY("driverUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "ride_request"
    ADD CONSTRAINT "ride_request_fk_3"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "ride_request_batch" table
--
ALTER TABLE ONLY "ride_request_batch"
    ADD CONSTRAINT "ride_request_batch_fk_0"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "route_segment" table
--
ALTER TABLE ONLY "route_segment"
    ADD CONSTRAINT "route_segment_fk_0"
    FOREIGN KEY("routeId")
    REFERENCES "offered_route"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "safety_alert" table
--
ALTER TABLE ONLY "safety_alert"
    ADD CONSTRAINT "safety_alert_fk_0"
    FOREIGN KEY("tripId")
    REFERENCES "trip_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "safety_alert"
    ADD CONSTRAINT "safety_alert_fk_1"
    FOREIGN KEY("triggeredByUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "trip_chat_message" table
--
ALTER TABLE ONLY "trip_chat_message"
    ADD CONSTRAINT "trip_chat_message_fk_0"
    FOREIGN KEY("tripId")
    REFERENCES "trip_session"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "trip_chat_message"
    ADD CONSTRAINT "trip_chat_message_fk_1"
    FOREIGN KEY("senderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "trip_session" table
--
ALTER TABLE ONLY "trip_session"
    ADD CONSTRAINT "trip_session_fk_0"
    FOREIGN KEY("requestId")
    REFERENCES "ride_request"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "trip_session"
    ADD CONSTRAINT "trip_session_fk_1"
    FOREIGN KEY("batchId")
    REFERENCES "ride_request_batch"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "trip_session"
    ADD CONSTRAINT "trip_session_fk_2"
    FOREIGN KEY("routeId")
    REFERENCES "offered_route"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "trip_session"
    ADD CONSTRAINT "trip_session_fk_3"
    FOREIGN KEY("driverUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "trip_session"
    ADD CONSTRAINT "trip_session_fk_4"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "user_habit_profile" table
--
ALTER TABLE ONLY "user_habit_profile"
    ADD CONSTRAINT "user_habit_profile_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "verification_record" table
--
ALTER TABLE ONLY "verification_record"
    ADD CONSTRAINT "verification_record_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "waitlist_entry" table
--
ALTER TABLE ONLY "waitlist_entry"
    ADD CONSTRAINT "waitlist_entry_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261220003337873-phase-7-gps-autopay', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261220003337873-phase-7-gps-autopay', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
