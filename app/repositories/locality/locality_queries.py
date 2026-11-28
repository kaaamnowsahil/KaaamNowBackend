"""SQL for the locality posting gate."""

from __future__ import annotations

GET_LOCALITY_POSTING_SETTINGS = "SELECT * FROM locality_posting_settings WHERE singleton"

# Home address or a shared location, whichever falls inside the radius.
# $1/$2 lat/lng, $3 radius km, $4/$5 bounding-box deltas.
COUNT_REGISTERED_WORKERS_NEAR = """
SELECT count(*)::int
FROM worker_profiles wp
JOIN users u ON u.id = wp.user_id AND u.is_active
JOIN user_roles r ON r.user_id = u.id AND r.role = 'worker' AND r.status = 'active'
LEFT JOIN worker_locations wl ON wl.worker_profile_id = wp.id
WHERE wp.banned_at IS NULL
  AND wp.verification_status <> 'rejected'
  AND (
    (
      wp.latitude IS NOT NULL
      AND wp.longitude IS NOT NULL
      AND wp.latitude BETWEEN $1::float8 - $4::float8 AND $1::float8 + $4::float8
      AND wp.longitude BETWEEN $2::float8 - $5::float8 AND $2::float8 + $5::float8
      AND kn_haversine_km($1::float8, $2::float8, wp.latitude, wp.longitude) <= $3::float8
    )
    OR (
      wl.latitude IS NOT NULL
      AND wl.longitude IS NOT NULL
      AND wl.latitude BETWEEN $1::float8 - $4::float8 AND $1::float8 + $4::float8
      AND wl.longitude BETWEEN $2::float8 - $5::float8 AND $2::float8 + $5::float8
      AND kn_haversine_km($1::float8, $2::float8, wl.latitude, wl.longitude) <= $3::float8
    )
  )
"""
