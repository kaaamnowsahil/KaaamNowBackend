-- Admin-editable WhatsApp and email copy for login, signup, and a completed job.
-- audience: worker, business, or all (a shared row still covers both roles).
CREATE TABLE IF NOT EXISTS customer_messages (
    id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    event         VARCHAR(32) NOT NULL,
    language_code VARCHAR(8) NOT NULL,
    channel       VARCHAR(16) NOT NULL,
    audience      VARCHAR(16) NOT NULL DEFAULT 'all',
    subject       VARCHAR(160) NOT NULL DEFAULT '',
    body          TEXT NOT NULL,
    is_active     BOOLEAN NOT NULL DEFAULT true,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT customer_messages_event_chk
        CHECK (event IN ('login', 'signup', 'order_complete', 'account_approved', 'account_rejected', 'account_on_hold', 'account_deleted')),
    CONSTRAINT customer_messages_channel_chk
        CHECK (channel IN ('whatsapp', 'email')),
    CONSTRAINT customer_messages_audience_chk
        CHECK (audience IN ('worker', 'business', 'all')),
    CONSTRAINT customer_messages_event_lang_channel_audience_uid
        UNIQUE (event, language_code, channel, audience)
);

ALTER TABLE customer_messages
    ADD COLUMN IF NOT EXISTS audience VARCHAR(16) NOT NULL DEFAULT 'all';

ALTER TABLE customer_messages DROP CONSTRAINT IF EXISTS customer_messages_event_lang_channel_uid;
ALTER TABLE customer_messages DROP CONSTRAINT IF EXISTS customer_messages_audience_chk;
ALTER TABLE customer_messages
    ADD CONSTRAINT customer_messages_audience_chk
    CHECK (audience IN ('worker', 'business', 'all'));

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'customer_messages_event_lang_channel_audience_uid'
    ) THEN
        ALTER TABLE customer_messages
            ADD CONSTRAINT customer_messages_event_lang_channel_audience_uid
            UNIQUE (event, language_code, channel, audience);
    END IF;
END $$;

ALTER TABLE customer_messages DROP CONSTRAINT IF EXISTS customer_messages_event_chk;
ALTER TABLE customer_messages
    ADD CONSTRAINT customer_messages_event_chk
    CHECK (event IN ('login', 'signup', 'order_complete', 'account_approved', 'account_rejected', 'account_on_hold', 'account_deleted'));
