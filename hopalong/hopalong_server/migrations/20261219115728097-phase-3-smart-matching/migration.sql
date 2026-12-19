BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "offered_route"
    ADD CONSTRAINT "offered_route_fk_0"
    FOREIGN KEY("driverUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "recurring_ride_plan"
    ADD CONSTRAINT "recurring_ride_plan_fk_0"
    FOREIGN KEY("riderUserId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "route_segment"
    ADD CONSTRAINT "route_segment_fk_0"
    FOREIGN KEY("routeId")
    REFERENCES "offered_route"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "waitlist_entry"
    ADD CONSTRAINT "waitlist_entry_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261219115728097-phase-3-smart-matching', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219115728097-phase-3-smart-matching', "timestamp" = now();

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
