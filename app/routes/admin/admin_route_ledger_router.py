"""Admin Payments & Worker transfers — must register before admin CRUD ``/{resource}``."""

from __future__ import annotations

from typing import Literal
from uuid import UUID

from fastapi import APIRouter, Query, Response

from app.constants.admin.admin_route_ledger_strings import (
    ADMIN_ROUTE_LEDGER_PREFIX,
    OPENAPI_TAG_ADMIN_ROUTE,
    PATH_CONFIG,
    PATH_EXPORT,
    PATH_LINKED_ACCOUNTS,
    PATH_LINKED_REFRESH,
    PATH_OVERVIEW,
    PATH_PAYMENT_REFUND,
    PATH_PAYMENTS,
    PATH_RECONCILIATIONS,
    PATH_RECONCILE_RESOLVE,
    PATH_REFUND_APPROVE,
    PATH_REFUND_REJECT,
    PATH_REFUNDS,
    PATH_TRANSFER_ACTION,
    PATH_TRANSFERS,
)
from app.constants.application.application_common import SWAGGER_ROLE_ADMIN, swagger_summary
from app.dependencies import RequireVerificationRead, RequireVerificationWrite
from app.schemas.admin.admin_route_ledger_schemas import RouteConfig, RouteOverview, RoutePage
from app.services.admin import admin_route_ledger_service as ledger

router = APIRouter(prefix=ADMIN_ROUTE_LEDGER_PREFIX, tags=[OPENAPI_TAG_ADMIN_ROUTE])


@router.get(
    PATH_CONFIG,
    response_model=RouteConfig,
    summary=swagger_summary("Razorpay / payout setup flags", SWAGGER_ROLE_ADMIN),
)
async def route_config(_: RequireVerificationRead) -> RouteConfig:
    return ledger.config()


@router.get(
    PATH_OVERVIEW,
    response_model=RouteOverview,
    summary=swagger_summary("Payment and withdrawal totals", SWAGGER_ROLE_ADMIN),
)
async def route_overview(_: RequireVerificationRead) -> RouteOverview:
    return await ledger.overview()


@router.get(
    PATH_PAYMENTS,
    response_model=RoutePage,
    summary=swagger_summary(
        "List business payments (all statuses)", SWAGGER_ROLE_ADMIN
    ),
)
async def route_payments(
    _: RequireVerificationRead,
    status: str = Query(default=""),
    q: str = Query(default=""),
    limit: int = Query(default=50, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
) -> RoutePage:
    return await ledger.list_payments(status=status, q=q, limit=limit, offset=offset)


@router.get(
    PATH_TRANSFERS,
    response_model=RoutePage,
    summary=swagger_summary(
        "List worker withdrawals as transfer rows", SWAGGER_ROLE_ADMIN
    ),
)
async def route_transfers(
    _: RequireVerificationRead,
    status: str = Query(default=""),
    limit: int = Query(default=50, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
) -> RoutePage:
    return await ledger.list_transfers(status=status, limit=limit, offset=offset)


@router.get(
    PATH_REFUNDS,
    response_model=RoutePage,
    summary=swagger_summary("List refunds", SWAGGER_ROLE_ADMIN),
)
async def route_refunds(
    _: RequireVerificationRead,
    status: str = Query(default=""),
    limit: int = Query(default=50, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
) -> RoutePage:
    return await ledger.list_refunds(status=status, limit=limit, offset=offset)


@router.get(
    PATH_LINKED_ACCOUNTS,
    response_model=RoutePage,
    summary=swagger_summary("Linked accounts (Route)", SWAGGER_ROLE_ADMIN),
)
async def linked_accounts(
    _: RequireVerificationRead,
    status: str = Query(default=""),
    limit: int = Query(default=50, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
) -> RoutePage:
    return await ledger.list_linked_accounts(status=status, limit=limit, offset=offset)


@router.get(
    PATH_RECONCILIATIONS,
    response_model=RoutePage,
    summary=swagger_summary("Reconciliations", SWAGGER_ROLE_ADMIN),
)
async def reconciliations(
    _: RequireVerificationRead,
    status: str = Query(default=""),
    limit: int = Query(default=50, ge=1, le=200),
    offset: int = Query(default=0, ge=0),
) -> RoutePage:
    return await ledger.list_reconciliations(status=status, limit=limit, offset=offset)


@router.get(
    PATH_EXPORT,
    summary=swagger_summary("Export payments, withdrawals or refunds CSV", SWAGGER_ROLE_ADMIN),
)
async def export_csv(
    _: RequireVerificationRead,
    kind: Literal["transfers", "payments", "refunds"] = Query(...),
    status: str = Query(default=""),
) -> Response:
    name, content = await ledger.export_csv(kind=kind, status=status)
    return Response(
        content=content,
        media_type="text/csv; charset=utf-8",
        headers={"Content-Disposition": f'attachment; filename="{name}"'},
    )


@router.post(PATH_PAYMENT_REFUND, summary=swagger_summary("Request refund", SWAGGER_ROLE_ADMIN))
async def payment_refund(
    payment_id: UUID, _: RequireVerificationWrite
) -> None:
    ledger.refuse_action()


@router.post(
    PATH_TRANSFER_ACTION,
    summary=swagger_summary("Transfer approve / retry / sync / release", SWAGGER_ROLE_ADMIN),
)
async def transfer_action(
    transfer_id: UUID, action: str, _: RequireVerificationWrite
) -> None:
    _ = (transfer_id, action)
    ledger.refuse_action()


@router.post(PATH_REFUND_APPROVE, summary=swagger_summary("Approve refund", SWAGGER_ROLE_ADMIN))
async def refund_approve(refund_id: UUID, _: RequireVerificationWrite) -> None:
    _ = refund_id
    ledger.refuse_action()


@router.post(PATH_REFUND_REJECT, summary=swagger_summary("Reject refund", SWAGGER_ROLE_ADMIN))
async def refund_reject(refund_id: UUID, _: RequireVerificationWrite) -> None:
    _ = refund_id
    ledger.refuse_action()


@router.post(
    PATH_LINKED_REFRESH, summary=swagger_summary("Refresh linked account", SWAGGER_ROLE_ADMIN)
)
async def linked_refresh(account_id: UUID, _: RequireVerificationWrite) -> None:
    _ = account_id
    ledger.refuse_action()


@router.post(
    PATH_RECONCILE_RESOLVE, summary=swagger_summary("Resolve reconciliation", SWAGGER_ROLE_ADMIN)
)
async def reconcile_resolve(item_id: UUID, _: RequireVerificationWrite) -> None:
    _ = item_id
    ledger.refuse_action()
