"""Admin: hold or delete an account, with a reason and an email."""

from __future__ import annotations

from uuid import UUID

from fastapi import APIRouter, Query

from app.constants.application.application_common import SWAGGER_ROLE_ADMIN, swagger_summary
from app.constants.profiles.profile_route_strings import ADMIN_ROUTE_PREFIX, OPENAPI_TAG_ADMIN
from app.dependencies import RequireVerificationRead, RequireVerificationWrite
from app.services.admin.account_history_service import AccountHistory, account_history
from app.services.admin.account_action_service import (
    AccountAction,
    AccountRole,
    delete_account,
    hold_account,
    reactivate_account,
    release_account,
    suspend_account,
)

router = APIRouter(prefix=ADMIN_ROUTE_PREFIX, tags=[OPENAPI_TAG_ADMIN])


@router.get(
    "/accounts/{user_id}/history",
    response_model=AccountHistory,
    summary=swagger_summary("Account history", SWAGGER_ROLE_ADMIN),
)
async def read_account_history(
    user_id: UUID,
    admin: RequireVerificationRead,
    role: AccountRole = Query(),
) -> AccountHistory:
    del admin
    return await account_history(user_id, role)


@router.post(
    "/accounts/{user_id}/hold",
    summary=swagger_summary("Hold an account", SWAGGER_ROLE_ADMIN),
)
async def hold_user_account(
    user_id: UUID, body: AccountAction, admin: RequireVerificationWrite
) -> dict[str, bool]:
    await hold_account(admin, user_id, body)
    return {"ok": True}


@router.post(
    "/accounts/{user_id}/release",
    summary=swagger_summary("Lift an account hold", SWAGGER_ROLE_ADMIN),
)
async def release_user_account(
    user_id: UUID, role: AccountRole, admin: RequireVerificationWrite
) -> dict[str, bool]:
    await release_account(admin, user_id, role)
    return {"ok": True}


@router.post(
    "/accounts/{user_id}/suspend",
    summary=swagger_summary("Suspend an account", SWAGGER_ROLE_ADMIN),
)
async def suspend_user_account(
    user_id: UUID, body: AccountAction, admin: RequireVerificationWrite
) -> dict[str, bool]:
    await suspend_account(admin, user_id, body)
    return {"ok": True}


@router.post(
    "/accounts/{user_id}/reactivate",
    summary=swagger_summary("Reactivate an account", SWAGGER_ROLE_ADMIN),
)
async def reactivate_user_account(
    user_id: UUID, body: AccountAction, admin: RequireVerificationWrite
) -> dict[str, bool]:
    await reactivate_account(admin, user_id, body)
    return {"ok": True}


@router.post(
    "/accounts/{user_id}/delete",
    summary=swagger_summary("Delete an account", SWAGGER_ROLE_ADMIN),
)
async def delete_user_account(
    user_id: UUID, body: AccountAction, admin: RequireVerificationWrite
) -> dict[str, bool]:
    await delete_account(admin, user_id, body)
    return {"ok": True}
