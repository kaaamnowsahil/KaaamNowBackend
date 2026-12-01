"""Website login asks before it replaces another open website session. The app stays signed in."""

from __future__ import annotations

import hashlib
import secrets
from datetime import timedelta

from fastapi import Request, Response

from app.config.settings import load_settings
from app.db.pool import get_pool
from app.exceptions.api_errors import AuthenticationError
from app.repositories.auth import auth_repository
from app.schemas.auth.auth_schemas import OtpVerifyResponse
from app.security.auth_cookies import (
    is_admin_cookie_scope,
    is_cookie_auth_mode,
    set_auth_cookies,
)
from app.security.jwt_tokens import hash_refresh_token, verify_access_token
from app.services.auth.domain.token_issuer import issue_token_pair
from app.services.users import user_service
from app.utils.clock import utc_now

def _ticket_hash(ticket: str) -> str:
    return hashlib.sha256(ticket.encode()).hexdigest()


_TICKET_TTL = timedelta(minutes=10)


async def finish_cookie_login(request: Request, response: Response, result: OtpVerifyResponse) -> OtpVerifyResponse:
    """Sign this browser in. If a website session is already open, wait for the on-screen confirm."""
    if not is_cookie_auth_mode(request.headers):
        return result
    settings = load_settings()
    admin = is_admin_cookie_scope(request.headers)
    user = verify_access_token(result.tokens.access_token, settings)
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            await auth_repository.revoke_refresh_token(
                conn, hash_refresh_token(result.tokens.refresh_token), user_id=user.user_id, now=now
            )
            if await auth_repository.has_live_auth_session(conn, user.user_id):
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
                        "tokens": result.tokens.model_copy(update={"refresh_token": ""}),
                    }
                )
            await auth_repository.revoke_website_sessions(conn, user.user_id, now)
            session_id = await auth_repository.insert_auth_session(
                conn,
                user_id=user.user_id,
                user_agent=(request.headers.get("user-agent") or "")[:200] or None,
            )
            tokens, _ = await issue_token_pair(
                conn, user_id=user.user_id, phone=user.phone, session_id=session_id
            )
    set_auth_cookies(
        response,
        settings,
        access_token=tokens.access_token,
        refresh_token=tokens.refresh_token,
        access_seconds=tokens.expires_in,
        admin=admin,
    )
    return result.model_copy(update={"tokens": tokens.model_copy(update={"refresh_token": ""})})


async def confirm_other_device(request: Request, response: Response, ticket: str) -> OtpVerifyResponse:
    settings = load_settings()
    admin = is_admin_cookie_scope(request.headers)
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            row = await auth_repository.consume_login_ticket(conn, _ticket_hash(ticket), now)
            if row is None:
                raise AuthenticationError("That sign-in confirmation expired.", code="login_ticket_invalid")
            await auth_repository.revoke_website_sessions(conn, row["user_id"], now)
            session_id = await auth_repository.insert_auth_session(
                conn,
                user_id=row["user_id"],
                user_agent=(request.headers.get("user-agent") or "")[:200] or None,
            )
            tokens, _ = await issue_token_pair(
                conn, user_id=row["user_id"], phone=row["phone"], session_id=session_id
            )
            me = await user_service.build_me(conn, row["user_id"])
    set_auth_cookies(
        response,
        settings,
        access_token=tokens.access_token,
        refresh_token=tokens.refresh_token,
        access_seconds=tokens.expires_in,
        admin=admin,
    )
    return OtpVerifyResponse(
        tokens=tokens.model_copy(update={"refresh_token": ""}),
        is_new_user=row["is_new_user"],
        needs_role_selection=row["needs_role_selection"],
        me=me,
    )
