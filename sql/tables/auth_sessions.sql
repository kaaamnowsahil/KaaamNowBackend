-- One live browser session per user. A new confirmed login revokes the previous row.
CREATE TABLE IF NOT EXISTS auth_sessions (
    id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id    UUID NOT NULL,
    user_agent VARCHAR(200),
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    revoked_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS auth_sessions_user_id_idx ON auth_sessions (user_id);

CREATE TABLE IF NOT EXISTS auth_login_tickets (
    id                    UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id               UUID NOT NULL,
    phone                 VARCHAR(16) NOT NULL,
    ticket_hash           VARCHAR(128) NOT NULL,
    is_new_user           BOOLEAN NOT NULL,
    needs_role_selection  BOOLEAN NOT NULL,
    expires_at            TIMESTAMPTZ NOT NULL,
    consumed_at           TIMESTAMPTZ,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT auth_login_tickets_ticket_hash_uid UNIQUE (ticket_hash)
);

ALTER TABLE refresh_tokens ADD COLUMN IF NOT EXISTS session_id UUID;
