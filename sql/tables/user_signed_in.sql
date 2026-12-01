-- One account, one signed-in place. Login sets this true; logout sets it false.
ALTER TABLE users ADD COLUMN IF NOT EXISTS signed_in BOOLEAN NOT NULL DEFAULT false;

-- Keep the flag aligned with a live refresh token when the API boots.
UPDATE users AS u
SET signed_in = EXISTS (
    SELECT 1
    FROM refresh_tokens AS rt
    WHERE rt.user_id = u.id
      AND rt.revoked_at IS NULL
      AND rt.expires_at > now()
);
