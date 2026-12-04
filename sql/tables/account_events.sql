-- Append-only account history. A hold stays here after it is lifted.
CREATE TABLE IF NOT EXISTS account_events (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id       UUID NOT NULL,
    role          VARCHAR(16) NOT NULL,
    event_type    VARCHAR(32) NOT NULL,
    reason        VARCHAR(500) NOT NULL DEFAULT '',
    actor_user_id UUID,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT account_events_role_chk CHECK (role IN ('worker', 'business')),
    CONSTRAINT account_events_type_chk CHECK (event_type IN (
        'hold', 'unhold', 'suspended', 'reactivated'
    ))
);

CREATE INDEX IF NOT EXISTS account_events_user_idx
    ON account_events (user_id, created_at);
