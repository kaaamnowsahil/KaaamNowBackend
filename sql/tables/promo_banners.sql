CREATE TABLE IF NOT EXISTS promo_banners (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    surface    VARCHAR(16) NOT NULL,
    title      VARCHAR(80) NOT NULL,
    message    VARCHAR(240) NOT NULL,
    link_url   VARCHAR(300),
    is_active  BOOLEAN NOT NULL DEFAULT true,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT promo_banners_surface_chk CHECK (surface IN ('landing', 'web', 'app'))
);

CREATE INDEX IF NOT EXISTS promo_banners_surface_idx
    ON promo_banners (surface, sort_order);

INSERT INTO promo_banners (surface, title, message, sort_order)
SELECT surface, 'Workers use KaaamNow free',
       'The platform charge for workers is ₹0. You keep the pay on the job. Cancellation fines still follow the rules.',
       0
FROM (VALUES ('landing'), ('web'), ('app')) AS surfaces(surface)
WHERE NOT EXISTS (SELECT 1 FROM promo_banners);
