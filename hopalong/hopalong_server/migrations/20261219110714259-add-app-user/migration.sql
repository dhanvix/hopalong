BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_user" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "phone" text NOT NULL,
    "email" text NOT NULL,
    "orgName" text NOT NULL,
    "rolePreference" text NOT NULL,
    "avatarInitials" text NOT NULL,
    "genuinityScore" bigint NOT NULL DEFAULT 15,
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
-- MIGRATION VERSION FOR hopalong
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('hopalong', '20261219110714259-add-app-user', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219110714259-add-app-user', "timestamp" = now();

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
