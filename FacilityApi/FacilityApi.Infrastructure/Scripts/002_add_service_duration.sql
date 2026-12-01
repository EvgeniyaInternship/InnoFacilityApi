ALTER TABLE "Services"
    ADD COLUMN IF NOT EXISTS "DurationMinutes" integer;

UPDATE "Services"
SET "DurationMinutes" = 30
WHERE "DurationMinutes" IS NULL;

ALTER TABLE "Services"
    ALTER COLUMN "DurationMinutes" SET NOT NULL;
