BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
    "upiRefLast4" text,
    "markedPaidAt" timestamp without time zone,
    "confirmedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "cost_split_settlement_trip_idx" ON "cost_split_settlement" USING btree ("tripId");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "user_habit_profile"
    ADD CONSTRAINT "user_habit_profile_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261219231510548-phase-6-split-trust-growth', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219231510548-phase-6-split-trust-growth', "timestamp" = now();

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
