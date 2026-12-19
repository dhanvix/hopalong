BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "app_user" DROP COLUMN "genuinityScore";
--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "verification_record"
    ADD CONSTRAINT "verification_record_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "app_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261219112536874-phase-2-verification', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219112536874-phase-2-verification', "timestamp" = now();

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
