"""SQL for otp_challenges and refresh_tokens."""

from __future__ import annotations

COUNT_OTP_SENDS_SINCE = """
SELECT count(*) AS sends, max(created_at) AS last_sent_at
FROM otp_challenges
WHERE phone = $1 AND created_at >= $2
"""

CONSUME_OPEN_OTP_CHALLENGES = """
UPDATE otp_challenges SET consumed_at = $2
WHERE phone = $1 AND consumed_at IS NULL
"""

INSERT_OTP_CHALLENGE = """
INSERT INTO otp_challenges (phone, purpose, code_hash, expires_at, request_ip)
VALUES ($1, $2, $3, $4, $5)
RETURNING id, expires_at
"""

LOCK_LATEST_OPEN_OTP_CHALLENGE = """
SELECT id, code_hash, expires_at, attempts
FROM otp_challenges
WHERE phone = $1 AND purpose = $2 AND consumed_at IS NULL
ORDER BY created_at DESC
LIMIT 1
FOR UPDATE
"""

RECORD_OTP_ATTEMPT = """
UPDATE otp_challenges
SET attempts = attempts + 1,
    consumed_at = CASE WHEN $2 THEN $3 ELSE consumed_at END
WHERE id = $1
"""

INSERT_REFRESH_TOKEN = """
INSERT INTO refresh_tokens (user_id, family_id, token_hash, expires_at, session_id)
VALUES ($1, $2, $3, $4, $5)
RETURNING id
"""

LOCK_REFRESH_TOKEN_BY_HASH = """
SELECT id, user_id, family_id, session_id, expires_at, revoked_at, replaced_by_id
FROM refresh_tokens
WHERE token_hash = $1
FOR UPDATE
"""

INSERT_AUTH_SESSION = """
INSERT INTO auth_sessions (user_id, user_agent)
VALUES ($1, $2)
RETURNING id
"""

HAS_OTHER_AUTH_SESSION = """
SELECT id FROM auth_sessions
WHERE user_id = $1 AND revoked_at IS NULL
LIMIT 1
"""

HAS_OTHER_LIVE_REFRESH = """
SELECT id FROM refresh_tokens
WHERE user_id = $1
  AND token_hash <> $2
  AND revoked_at IS NULL
  AND expires_at > $3
LIMIT 1
"""

REVOKE_AUTH_SESSIONS_FOR_USER = """
UPDATE auth_sessions SET revoked_at = COALESCE(revoked_at, $2)
WHERE user_id = $1 AND revoked_at IS NULL
"""

AUTH_SESSION_IS_LIVE = """
SELECT revoked_at IS NULL AS live FROM auth_sessions WHERE id = $1
"""

INSERT_LOGIN_TICKET = """
INSERT INTO auth_login_tickets (
    user_id, phone, ticket_hash, is_new_user, needs_role_selection, expires_at
)
VALUES ($1, $2, $3, $4, $5, $6)
"""

CONSUME_LOGIN_TICKET = """
UPDATE auth_login_tickets
SET consumed_at = $3
WHERE ticket_hash = $1 AND consumed_at IS NULL AND expires_at > $2
RETURNING user_id, phone, is_new_user, needs_role_selection
"""

MARK_REFRESH_TOKEN_ROTATED = """
UPDATE refresh_tokens SET revoked_at = $2, replaced_by_id = $3 WHERE id = $1
"""

REVOKE_REFRESH_TOKEN_FAMILY = """
UPDATE refresh_tokens SET revoked_at = COALESCE(revoked_at, $2) WHERE family_id = $1
"""

REVOKE_REFRESH_TOKEN_BY_HASH = """
UPDATE refresh_tokens SET revoked_at = COALESCE(revoked_at, $2)
WHERE token_hash = $1 AND user_id = $3
"""

REVOKE_REFRESH_TOKENS_BY_USER = """
UPDATE refresh_tokens SET revoked_at = COALESCE(revoked_at, $2)
WHERE user_id = $1 AND revoked_at IS NULL
"""

REVOKE_WEBSITE_REFRESH_TOKENS = """
UPDATE refresh_tokens SET revoked_at = COALESCE(revoked_at, $2)
WHERE user_id = $1 AND session_id IS NOT NULL AND revoked_at IS NULL
"""
