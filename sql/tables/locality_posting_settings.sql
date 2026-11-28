-- How many registered workers must be within radius_km before a business can post
-- a shift or Live Work. Single row; edited through the audited admin resource.
-- With no row the API uses LOCALITY_MIN_REGISTERED_WORKERS and LOCALITY_RADIUS_KM.
CREATE TABLE IF NOT EXISTS locality_posting_settings (
    id                       UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    singleton                BOOLEAN NOT NULL DEFAULT true,
    min_registered_workers   INTEGER NOT NULL,
    radius_km                NUMERIC(5, 1) NOT NULL,
    notes                    VARCHAR(300) NOT NULL DEFAULT '',
    created_at               TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT locality_posting_settings_singleton_chk CHECK (singleton),
    CONSTRAINT locality_posting_settings_singleton_uid UNIQUE (singleton),
    CONSTRAINT locality_posting_settings_workers_chk
        CHECK (min_registered_workers BETWEEN 1 AND 100),
    CONSTRAINT locality_posting_settings_radius_chk
        CHECK (radius_km BETWEEN 0.5 AND 100)
);
