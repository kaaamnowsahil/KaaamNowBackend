"""asyncpg persistence for otp_challenges and refresh_tokens."""

from __future__ import annotations

from datetime import datetime
from uuid import UUID

import asyncpg

from app.repositories.auth.auth_queries import (
    CONSUME_OPEN_OTP_CHALLENGES,
    COUNT_OTP_SENDS_SINCE,
    INSERT_OTP_CHALLENGE,
    AUTH_SESSION_IS_LIVE,
    CONSUME_LOGIN_TICKET,
    HAS_OTHER_AUTH_SESSION,
    HAS_OTHER_LIVE_REFRESH,
    INSERT_AUTH_SESSION,
    INSERT_LOGIN_TICKET,
    INSERT_REFRESH_TOKEN,
    REVOKE_AUTH_SESSIONS_FOR_USER,
    LOCK_LATEST_OPEN_OTP_CHALLENGE,
    LOCK_REFRESH_TOKEN_BY_HASH,
    MARK_REFRESH_TOKEN_ROTATED,
    RECORD_OTP_ATTEMPT,
    REVOKE_REFRESH_TOKEN_BY_HASH,
    REVOKE_REFRESH_TOKEN_FAMILY,
    REVOKE_REFRESH_TOKENS_BY_USER,
    REVOKE_WEBSITE_REFRESH_TOKENS,
)


async def count_otp_sends_since(
    conn: asyncpg.Connection, phone: str, since: datetime
) -> asyncpg.Record:
    return await conn.fetchrow(COUNT_OTP_SENDS_SINCE, phone, since)


async def replace_otp_challenge(
    conn: asyncpg.Connection,
    *,
    phone: str,
    purpose: str,
    code_hash: str,
    expires_at: datetime,
    request_ip: str | None,
    now: datetime,
) -> asyncpg.Record:
    await conn.execute(CONSUME_OPEN_OTP_CHALLENGES, phone, now)
    return await conn.fetchrow(
        INSERT_OTP_CHALLENGE, phone, purpose, code_hash, expires_at, request_ip
    )


async def lock_latest_open_otp_challenge(
    conn: asyncpg.Connection, phone: str, purpose: str
) -> asyncpg.Record | None:
    return await conn.fetchrow(LOCK_LATEST_OPEN_OTP_CHALLENGE, phone, purpose)


async def record_otp_attempt(
    conn: asyncpg.Connection, challenge_id: UUID, *, matched: bool, now: datetime
) -> None:
    await conn.execute(RECORD_OTP_ATTEMPT, challenge_id, matched, now)


async def insert_refresh_token(
    conn: asyncpg.Connection,
    *,
    user_id: UUID,
    family_id: UUID,
    token_hash: str,
    expires_at: datetime,
    session_id: UUID | None = None,
) -> UUID:
    return await conn.fetchval(
        INSERT_REFRESH_TOKEN, user_id, family_id, token_hash, expires_at, session_id
    )


async def lock_refresh_token(conn: asyncpg.Connection, token_hash: str) -> asyncpg.Record | None:
    return await conn.fetchrow(LOCK_REFRESH_TOKEN_BY_HASH, token_hash)


async def mark_refresh_token_rotated(
    conn: asyncpg.Connection, token_id: UUID, *, replaced_by_id: UUID, now: datetime
) -> None:
    await conn.execute(MARK_REFRESH_TOKEN_ROTATED, token_id, now, replaced_by_id)


async def revoke_refresh_token_family(
    conn: asyncpg.Connection, family_id: UUID, now: datetime
) -> None:
    await conn.execute(REVOKE_REFRESH_TOKEN_FAMILY, family_id, now)


async def revoke_refresh_token(
    conn: asyncpg.Connection, token_hash: str, *, user_id: UUID, now: datetime
) -> None:
    await conn.execute(REVOKE_REFRESH_TOKEN_BY_HASH, token_hash, now, user_id)


async def revoke_refresh_tokens_for_user(
    conn: asyncpg.Connection, user_id: UUID, now: datetime
) -> None:
    await conn.execute(REVOKE_REFRESH_TOKENS_BY_USER, user_id, now)


async def revoke_website_sessions(
    conn: asyncpg.Connection, user_id: UUID, now: datetime
) -> None:
    """End previous website logins. App refresh tokens have no session and stay valid."""
    await conn.execute(REVOKE_AUTH_SESSIONS_FOR_USER, user_id, now)
    await conn.execute(REVOKE_WEBSITE_REFRESH_TOKENS, user_id, now)


async def insert_auth_session(
    conn: asyncpg.Connection, *, user_id: UUID, user_agent: str | None
) -> UUID:
    return await conn.fetchval(INSERT_AUTH_SESSION, user_id, user_agent)


async def has_live_auth_session(conn: asyncpg.Connection, user_id: UUID) -> bool:
    return await conn.fetchval(HAS_OTHER_AUTH_SESSION, user_id) is not None


async def has_other_live_refresh(
    conn: asyncpg.Connection, user_id: UUID, token_hash: str, now: datetime
) -> bool:
    return await conn.fetchval(HAS_OTHER_LIVE_REFRESH, user_id, token_hash, now) is not None


async def auth_session_is_live(conn: asyncpg.Connection, session_id: UUID) -> bool:
    live = await conn.fetchval(AUTH_SESSION_IS_LIVE, session_id)
    return bool(live)


async def revoke_auth_sessions_for_user(
    conn: asyncpg.Connection, user_id: UUID, now: datetime
) -> None:
    await conn.execute(REVOKE_AUTH_SESSIONS_FOR_USER, user_id, now)


async def insert_login_ticket(
    conn: asyncpg.Connection,
    *,
    user_id: UUID,
    phone: str,
    ticket_hash: str,
    is_new_user: bool,
    needs_role_selection: bool,
    expires_at: datetime,
) -> None:
    await conn.execute(
        INSERT_LOGIN_TICKET,
        user_id,
        phone,
        ticket_hash,
        is_new_user,
        needs_role_selection,
        expires_at,
    )


async def consume_login_ticket(
    conn: asyncpg.Connection, ticket_hash: str, now: datetime
) -> asyncpg.Record | None:
    return await conn.fetchrow(CONSUME_LOGIN_TICKET, ticket_hash, now, now)
