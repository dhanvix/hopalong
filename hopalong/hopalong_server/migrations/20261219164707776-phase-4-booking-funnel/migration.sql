BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "ride_request_batch"
    ADD CONSTRAINT "ride_request_batch_fk_0"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261219164707776-phase-4-booking-funnel', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219164707776-phase-4-booking-funnel', "timestamp" = now();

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
