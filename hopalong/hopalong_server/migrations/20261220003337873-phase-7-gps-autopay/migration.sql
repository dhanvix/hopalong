BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "cost_split_settlement" ADD COLUMN "paymentMethod" text;
ALTER TABLE "cost_split_settlement" ADD COLUMN "gatewayOrderId" text;
ALTER TABLE "cost_split_settlement" ADD COLUMN "gatewayPaymentId" text;
ALTER TABLE "cost_split_settlement" ADD COLUMN "gatewayStatus" text;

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
