-- A banner is for workers, for businesses, or for the landing page.
-- Worker and business banners show on both the signed-in website and the phone app.

ALTER TABLE promo_banners DROP CONSTRAINT IF EXISTS promo_banners_surface_chk;

UPDATE promo_banners SET surface = 'worker' WHERE surface IN ('web', 'app');

DELETE FROM promo_banners AS duplicate
USING promo_banners AS kept
WHERE duplicate.surface = kept.surface
  AND duplicate.title = kept.title
  AND duplicate.message = kept.message
  AND duplicate.id <> kept.id
  AND (
      duplicate.created_at > kept.created_at
      OR (duplicate.created_at = kept.created_at AND duplicate.id > kept.id)
  );

ALTER TABLE promo_banners
    ADD CONSTRAINT promo_banners_surface_chk
    CHECK (surface IN ('landing', 'worker', 'business'));
