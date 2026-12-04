-- Figma worker "Profile" / "Edit profile". Home location drives scheduled-shift alerts.
CREATE TABLE IF NOT EXISTS worker_profiles (
    id                      UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id                 UUID NOT NULL,
    address_text            VARCHAR(500) NOT NULL DEFAULT '',
    locality                VARCHAR(160) NOT NULL DEFAULT '',
    latitude                DOUBLE PRECISION,
    longitude               DOUBLE PRECISION,
    verification_status     VARCHAR(16) NOT NULL DEFAULT 'pending',
    verification_note       VARCHAR(500),
    verified_at             TIMESTAMPTZ,
    verified_by_user_id     UUID,
    is_available            BOOLEAN NOT NULL DEFAULT true,
    availability_changed_at TIMESTAMPTZ,
    rating_avg              NUMERIC(3, 2) NOT NULL DEFAULT 0,
    rating_count            INTEGER NOT NULL DEFAULT 0,
    completed_shift_count   INTEGER NOT NULL DEFAULT 0,
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT worker_profiles_user_id_uid UNIQUE (user_id),
    CONSTRAINT worker_profiles_verification_chk
        CHECK (verification_status IN ('pending', 'verified', 'rejected'))
);

-- App signup "Age" (Figma worker step 2).
ALTER TABLE worker_profiles ADD COLUMN IF NOT EXISTS age SMALLINT
    CONSTRAINT worker_profiles_age_chk CHECK (age IS NULL OR age BETWEEN 18 AND 70);

-- Strikes: fewer shifts in the feed until feed_limited_until; banned_at blocks applying.
ALTER TABLE worker_profiles
    ADD COLUMN IF NOT EXISTS feed_limited_until TIMESTAMPTZ,
    ADD COLUMN IF NOT EXISTS banned_at TIMESTAMPTZ;
ALTER TABLE worker_profiles
    ADD COLUMN IF NOT EXISTS hold_reason VARCHAR(500) NOT NULL DEFAULT '';
ALTER TABLE worker_profiles
    ADD COLUMN IF NOT EXISTS held_by_user_id UUID;

CREATE INDEX IF NOT EXISTS worker_profiles_home_geo_idx
    ON worker_profiles (latitude, longitude) WHERE verification_status = 'verified';

-- Registration is the opt-in. Existing rows stay available; a ban is the off switch.
ALTER TABLE worker_profiles ALTER COLUMN is_available SET DEFAULT true;

UPDATE worker_profiles
SET is_available = true,
    availability_changed_at = COALESCE(availability_changed_at, now())
WHERE is_available = false
  AND banned_at IS NULL;

-- Structured address. address_text stays the full line shown around the app.
ALTER TABLE worker_profiles
    ADD COLUMN IF NOT EXISTS city VARCHAR(120) NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS state VARCHAR(80) NOT NULL DEFAULT '',
    ADD COLUMN IF NOT EXISTS pin_code VARCHAR(12) NOT NULL DEFAULT '';
