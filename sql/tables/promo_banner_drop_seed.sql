-- Banners come from the admin only. Remove the old built-in "Workers use KaaamNow free" rows.
DELETE FROM promo_banners
WHERE title = 'Workers use KaaamNow free'
  AND image_url IS NULL;
