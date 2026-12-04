"""Admin hold and delete. Each one stores the reason and emails the person."""

from __future__ import annotations

from typing import Literal
from uuid import UUID

from pydantic import BaseModel, Field

from app.db.pool import get_pool
from app.exceptions.api_errors import bad_request, forbidden, not_found
from app.repositories.users import user_repository
from app.security.authenticated_user import AuthenticatedUser
from app.services.auth.login_notice import notify_account_deleted, notify_account_on_hold

AccountRole = Literal["worker", "business"]


class AccountAction(BaseModel):
    role: AccountRole
    reason: str = Field(min_length=5, max_length=500)


def _reason(body: AccountAction) -> str:
    reason = body.reason.strip()
    if len(reason) < 5:
        raise bad_request("reason_required", "Write at least 5 characters.")
    return reason


def _not_self(admin: AuthenticatedUser, user_id: UUID) -> None:
    if admin.user_id == user_id:
        raise forbidden("cannot_act_on_self", "You can't do this to your own account.")


async def hold_account(admin: AuthenticatedUser, user_id: UUID, body: AccountAction) -> None:
    _not_self(admin, user_id)
    reason = _reason(body)
    async with get_pool().acquire() as conn:
        exists = await conn.fetchval("SELECT 1 FROM users WHERE id = $1", user_id)
        if exists is None:
            raise not_found("user_not_found", "Account not found.")
        if body.role == "worker":
            updated = await conn.fetchval(
                """
                UPDATE worker_profiles
                SET banned_at = COALESCE(banned_at, now()),
                    hold_reason = $2,
                    is_available = false,
                    updated_at = now()
                WHERE user_id = $1
                RETURNING id
                """,
                user_id,
                reason,
            )
        else:
            updated = await conn.fetchval(
                """
                UPDATE business_profiles
                SET held_at = COALESCE(held_at, now()),
                    hold_reason = $2,
                    updated_at = now()
                WHERE user_id = $1
                RETURNING id
                """,
                user_id,
                reason,
            )
        if updated is None:
            raise not_found("profile_not_found", "That profile was not found.")
    await notify_account_on_hold(user_id, body.role, reason)


async def release_account(admin: AuthenticatedUser, user_id: UUID, role: AccountRole) -> None:
    _not_self(admin, user_id)
    async with get_pool().acquire() as conn:
        if role == "worker":
            updated = await conn.fetchval(
                """
                UPDATE worker_profiles
                SET banned_at = NULL, hold_reason = '', updated_at = now()
                WHERE user_id = $1
                RETURNING id
                """,
                user_id,
            )
        else:
            updated = await conn.fetchval(
                """
                UPDATE business_profiles
                SET held_at = NULL, hold_reason = '', updated_at = now()
                WHERE user_id = $1
                RETURNING id
                """,
                user_id,
            )
        if updated is None:
            raise not_found("profile_not_found", "That profile was not found.")


async def delete_account(admin: AuthenticatedUser, user_id: UUID, body: AccountAction) -> None:
    _not_self(admin, user_id)
    reason = _reason(body)
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            updated = await conn.fetchval(
                """
                UPDATE users
                SET is_active = false,
                    deleted_at = COALESCE(deleted_at, now()),
                    deleted_reason = $2,
                    updated_at = now()
                WHERE id = $1
                RETURNING id
                """,
                user_id,
                reason,
            )
            if updated is None:
                raise not_found("user_not_found", "Account not found.")
            await user_repository.deactivate_devices(conn, user_id)
    await notify_account_deleted(user_id, body.role, reason)
