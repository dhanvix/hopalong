BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261219184749368-phase-5-trip-safety', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219184749368-phase-5-trip-safety', "timestamp" = now();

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
