-- Optional participant email + per-event custom answers (e.g. "attend Day 2").
-- Both columns are nullable, so existing rows and clients that don't send them are unaffected.
-- Email is intentionally NOT unique: duplicates are still detected by phone number per event.

-- AlterTable
ALTER TABLE "events_eventparticipation"
ADD COLUMN IF NOT EXISTS "email" VARCHAR(254),
ADD COLUMN IF NOT EXISTS "responses" JSONB;
