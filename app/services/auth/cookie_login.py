"""One account stays signed in on one place: the website, Android, or iOS."""

from __future__ import annotations

import asyncio
import hashlib
import secrets
from datetime import timedelta
from typing import cast

import asyncpg
from fastapi import Request, Response

from app.config.settings import load_settings
from app.db.pool import get_pool
from app.exceptions.api_errors import AuthenticationError
from app.observability.logging import get_logger, log_extra
from app.repositories.auth import auth_repository
from app.repositories.users import user_repository
from app.schemas.auth.auth_schemas import OtpVerifyResponse
from app.security.auth_cookies import (
    is_admin_cookie_scope,
    is_cookie_auth_mode,
    set_auth_cookies,
)
from app.security.jwt_tokens import hash_refresh_token, verify_access_token
from app.services.auth.domain.token_issuer import issue_token_pair
from app.services.auth.login_notice import notify_signed_in
from app.services.users import user_service
from app.utils.clock import utc_now

log = get_logger(__name__)


def _send_login_notice(me, event: str) -> None:
    """Queue the localized email and WhatsApp notices after a successful sign-in."""

    async def _run() -> None:
        try:
            await notify_signed_in(me, event)
        except Exception as exc:  # noqa: BLE001 — notice failures stay off the sign-in path
            log.warning("login notice task failed", extra=log_extra(error=type(exc).__name__))

    asyncio.create_task(_run(), name="kaaamnow-login-notice")


def _ticket_hash(ticket: str) -> str:
    return hashlib.sha256(ticket.encode()).hexdigest()


_TICKET_TTL = timedelta(minutes=10)


async def finish_cookie_login(request: Request, response: Response, result: OtpVerifyResponse) -> OtpVerifyResponse:
    """Set signed_in on a fresh login. If it is already true, ask with the on-screen modal."""
    settings = load_settings()
    cookie = is_cookie_auth_mode(request.headers)
    admin = is_admin_cookie_scope(request.headers)
    user = verify_access_token(result.tokens.access_token, settings)
    now = utc_now()
    user_agent = (request.headers.get("user-agent") or "")[:200] or None
    async with get_pool().acquire() as acquired:
        conn = cast(asyncpg.Connection, acquired)
        async with conn.transaction():
            await auth_repository.revoke_refresh_token(
                conn,
                hash_refresh_token(result.tokens.refresh_token),
                user_id=user.user_id,
                now=now,
            )
            await user_repository.lock_user(conn, user.user_id)
            if await user_repository.is_signed_in(conn, user.user_id):
                ticket = secrets.token_urlsafe(32)
                await auth_repository.insert_login_ticket(
                    conn,
                    user_id=user.user_id,
                    phone=user.phone,
                    ticket_hash=_ticket_hash(ticket),
                    is_new_user=result.is_new_user,
                    needs_role_selection=result.needs_role_selection,
                    expires_at=now + _TICKET_TTL,
                )
                return result.model_copy(
                    update={
                        "other_device": True,
                        "login_ticket": ticket,
                        "tokens": result.tokens.model_copy(update={"access_token": "", "refresh_token": ""}),
                    }
                )
            await user_repository.set_signed_in(conn, user.user_id, True)
            await auth_repository.revoke_refresh_tokens_for_user(conn, user.user_id, now)
            await auth_repository.revoke_auth_sessions_for_user(conn, user.user_id, now)
            session_id = await auth_repository.insert_auth_session(
                conn, user_id=user.user_id, user_agent=user_agent
            )
            tokens, _ = await issue_token_pair(
                conn, user_id=user.user_id, phone=user.phone, session_id=session_id
            )
    if cookie:
        set_auth_cookies(
            response,
            settings,
            access_token=tokens.access_token,
            refresh_token=tokens.refresh_token,
            access_seconds=tokens.expires_in,
            admin=admin,
        )
        tokens = tokens.model_copy(update={"refresh_token": ""})
    signed_in = result.model_copy(update={"tokens": tokens})
    _send_login_notice(signed_in.me, "signup" if signed_in.is_new_user else "login")
    return signed_in


async def confirm_other_device(request: Request, response: Response, ticket: str) -> OtpVerifyResponse:
    """Older clients can still replace the open session. The flag stays true."""
    settings = load_settings()
    cookie = is_cookie_auth_mode(request.headers)
    admin = is_admin_cookie_scope(request.headers)
    now = utc_now()
    user_agent = (request.headers.get("user-agent") or "")[:200] or None
    async with get_pool().acquire() as acquired:
        conn = cast(asyncpg.Connection, acquired)
        async with conn.transaction():
            row = await auth_repository.consume_login_ticket(conn, _ticket_hash(ticket), now)
            if row is None:
                raise AuthenticationError(
                    "That sign-in confirmation expired.", code="login_ticket_invalid"
                )
            await auth_repository.revoke_refresh_tokens_for_user(conn, row["user_id"], now)
            await auth_repository.revoke_auth_sessions_for_user(conn, row["user_id"], now)
            await user_repository.set_signed_in(conn, row["user_id"], True)
            session_id = await auth_repository.insert_auth_session(
                conn, user_id=row["user_id"], user_agent=user_agent
            )
            tokens, _ = await issue_token_pair(
                conn, user_id=row["user_id"], phone=row["phone"], session_id=session_id
            )
            me = await user_service.build_me(conn, row["user_id"])
    if cookie:
        set_auth_cookies(
            response,
            settings,
            access_token=tokens.access_token,
            refresh_token=tokens.refresh_token,
            access_seconds=tokens.expires_in,
            admin=admin,
        )
        tokens = tokens.model_copy(update={"refresh_token": ""})
    _send_login_notice(me, "signup" if row["is_new_user"] else "login")
    return OtpVerifyResponse(
        tokens=tokens,
        is_new_user=row["is_new_user"],
        needs_role_selection=row["needs_role_selection"],
        me=me,
    )
