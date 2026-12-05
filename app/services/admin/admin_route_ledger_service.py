"""Payments & Worker transfers ledger for the admin console.

The UI under Razorpay & transfers calls ``/admin/route/*``. Those paths were
missing, so FastAPI matched ``/admin/{resource}/{id}`` with resource=route and
returned "Unknown admin resource." This service lists real ``payments`` and
``withdrawals`` (all statuses) so admins can track succeeded, failed, cancelled,
pending, and paid/failed payouts.
"""

from __future__ import annotations

import csv
import io
from typing import Any
from uuid import UUID

from app.config.settings import load_settings
from app.constants.admin.admin_route_ledger_strings import (
    ERR_ROUTE_ACTION_UNAVAILABLE,
    MSG_ROUTE_ACTION_UNAVAILABLE,
    TRANSFER_TO_WITHDRAWAL,
    WITHDRAWAL_TO_TRANSFER,
)
from app.db.pool import get_pool
from app.exceptions.api_errors import bad_request
from app.schemas.admin.admin_route_ledger_schemas import (
    RouteConfig,
    RouteOverview,
    RoutePage,
    RoutePayment,
    RouteRefund,
    RouteTransfer,
    RouteTransferBucket,
)

_PAYMENT_STATUSES = frozenset({"pending", "succeeded", "failed", "expired", "cancelled"})


def _page(items: list[Any], total: int, limit: int, offset: int) -> RoutePage:
    return RoutePage(items=items, total=total, limit=limit, offset=offset)


def config() -> RouteConfig:
    settings = load_settings()
    key = (settings.razorpay_key_id or "").strip()
    mode: str = "test" if key.startswith("rzp_test") or not key else "live"
    return RouteConfig(
        route_enabled=False,
        razorpayx_payout_enabled=settings.payout_provider == "razorpayx",
        require_admin_approval=True,
        mode="live" if mode == "live" else "test",
        payment_provider=settings.payment_provider,
        payout_provider=settings.payout_provider,
        linked_account_category_set=False,
        webhook_secret_set=bool((settings.payment_webhook_secret or "").strip()),
    )


async def overview() -> RouteOverview:
    async with get_pool().acquire() as conn:
        captured = await conn.fetchrow(
            """
            SELECT COALESCE(sum(amount_minor), 0)::bigint AS minor, count(*)::int AS n
            FROM payments WHERE status = 'succeeded'
            """
        )
        refunded = await conn.fetchrow(
            """
            SELECT COALESCE(sum(amount_minor), 0)::bigint AS minor,
                   count(*) FILTER (WHERE status IN ('pending', 'failed'))::int AS awaiting
            FROM live_refunds
            """
        )
        buckets = await conn.fetch(
            """
            SELECT status, count(*)::int AS n, COALESCE(sum(amount_minor), 0)::bigint AS minor
            FROM withdrawals
            GROUP BY status
            """
        )
    transfers: dict[str, RouteTransferBucket] = {
        key: RouteTransferBucket(count=0, amount_minor=0)
        for key in (
            "pending",
            "processing",
            "processed",
            "failed",
            "reversed",
            "not_eligible",
        )
    }
    for row in buckets:
        mapped = WITHDRAWAL_TO_TRANSFER.get(row["status"])
        if not mapped:
            continue
        transfers[mapped] = RouteTransferBucket(
            count=int(row["n"]), amount_minor=int(row["minor"])
        )
    return RouteOverview(
        captured_minor=int(captured["minor"]),
        captured_count=int(captured["n"]),
        worker_gross_minor=0,
        worker_commission_minor=0,
        refunded_minor=int(refunded["minor"]),
        refunds_awaiting=int(refunded["awaiting"]),
        open_reconciliations=0,
        transfers=transfers,
    )


async def list_payments(
    *, status: str = "", q: str = "", limit: int = 50, offset: int = 0
) -> RoutePage:
    limit = max(1, min(limit, 200))
    offset = max(0, offset)
    status = status.strip().lower()
    if status and status not in _PAYMENT_STATUSES:
        raise bad_request("invalid_status", f"Unknown payment status: {status}")
    q = q.strip()
    clauses = ["TRUE"]
    args: list[Any] = []
    if status:
        args.append(status)
        clauses.append(f"p.status = ${len(args)}")
    if q:
        args.append(f"%{q}%")
        i = len(args)
        clauses.append(
            f"(p.reference ILIKE ${i} OR COALESCE(p.provider_order_id, '') ILIKE ${i} "
            f"OR COALESCE(p.provider_payment_id, '') ILIKE ${i})"
        )
    where = " AND ".join(clauses)
    args.extend([limit, offset])
    limit_i, offset_i = len(args) - 1, len(args)
    async with get_pool().acquire() as conn:
        total = int(
            await conn.fetchval(
                f"SELECT count(*) FROM payments p WHERE {where}", *args[:-2]
            )
            or 0
        )
        rows = await conn.fetch(
            f"""
            SELECT p.id, p.reference, p.status, p.provider, p.method, p.amount_minor,
                   p.currency, p.provider_order_id, p.provider_payment_id, p.invoice_id,
                   p.paid_at, p.created_at,
                   COALESCE(i.invoice_kind, 'final') AS invoice_kind,
                   COALESCE(i.reference, '') AS invoice_reference,
                   COALESCE(b.business_name, '') AS business_name,
                   COALESCE(s.job_title, '') AS job_title,
                   COALESCE((
                     SELECT sum(r.amount_minor) FROM live_refunds r
                     WHERE r.payment_id = p.id AND r.status = 'processed'
                   ), 0)::bigint AS refunded_minor
            FROM payments p
            LEFT JOIN shift_invoices i ON i.id = p.invoice_id
            LEFT JOIN business_profiles b ON b.id = p.business_profile_id
            LEFT JOIN shifts s ON s.id = i.shift_id
            WHERE {where}
            ORDER BY p.created_at DESC
            LIMIT ${limit_i} OFFSET ${offset_i}
            """,
            *args,
        )
    items = [
        RoutePayment(
            id=row["id"],
            reference=row["reference"],
            status=row["status"],
            gateway_status=row["status"],
            provider=row["provider"],
            method=row["method"],
            amount_minor=int(row["amount_minor"]),
            refunded_minor=int(row["refunded_minor"]),
            transferred_minor=0,
            currency=row["currency"],
            provider_order_id=row["provider_order_id"],
            provider_payment_id=row["provider_payment_id"],
            invoice_id=row["invoice_id"],
            invoice_kind=row["invoice_kind"],
            invoice_reference=row["invoice_reference"],
            business_name=row["business_name"] or "Unknown business",
            job_title=row["job_title"] or "—",
            paid_at=row["paid_at"],
            created_at=row["created_at"],
        )
        for row in rows
    ]
    return _page(items, total, limit, offset)


async def list_transfers(
    *, status: str = "", limit: int = 50, offset: int = 0
) -> RoutePage:
    """Worker withdrawals surfaced in the transfers tab (all payout statuses)."""
    limit = max(1, min(limit, 200))
    offset = max(0, offset)
    status = status.strip().lower()
    withdrawal_status = TRANSFER_TO_WITHDRAWAL.get(status) if status else None
    if status and withdrawal_status is None and status not in {"reversed", "not_eligible"}:
        raise bad_request("invalid_status", f"Unknown transfer status: {status}")
    clauses = ["TRUE"]
    args: list[Any] = []
    if withdrawal_status:
        args.append(withdrawal_status)
        clauses.append(f"w.status = ${len(args)}")
    elif status in {"reversed", "not_eligible"}:
        # No Razorpay Route rows yet — these buckets stay empty.
        return _page([], 0, limit, offset)
    where = " AND ".join(clauses)
    args.extend([limit, offset])
    limit_i, offset_i = len(args) - 1, len(args)
    async with get_pool().acquire() as conn:
        total = int(
            await conn.fetchval(
                f"SELECT count(*) FROM withdrawals w WHERE {where}", *args[:-2]
            )
            or 0
        )
        rows = await conn.fetch(
            f"""
            SELECT w.id, w.status, w.worker_profile_id, w.amount_minor, w.currency,
                   w.failure_reason, w.initiated_at, w.completed_at, w.created_at,
                   w.provider_payout_id, w.reference,
                   COALESCE(u.full_name, '') AS worker_name
            FROM withdrawals w
            JOIN worker_profiles wp ON wp.id = w.worker_profile_id
            JOIN users u ON u.id = wp.user_id
            WHERE {where}
            ORDER BY w.created_at DESC
            LIMIT ${limit_i} OFFSET ${offset_i}
            """,
            *args,
        )
    items = [
        RouteTransfer(
            id=row["id"],
            status=WITHDRAWAL_TO_TRANSFER.get(row["status"], row["status"]),
            worker_profile_id=row["worker_profile_id"],
            worker_name=row["worker_name"] or "Unknown worker",
            job_title=f"Withdrawal {row['reference']}",
            razorpay_transfer_id=row["provider_payout_id"],
            gross_minor=int(row["amount_minor"]),
            amount_minor=int(row["amount_minor"]),
            currency=row["currency"],
            failure_reason=row["failure_reason"],
            initiated_at=row["initiated_at"],
            processed_at=row["completed_at"],
            created_at=row["created_at"],
        )
        for row in rows
    ]
    return _page(items, total, limit, offset)


async def list_refunds(
    *, status: str = "", limit: int = 50, offset: int = 0
) -> RoutePage:
    limit = max(1, min(limit, 200))
    offset = max(0, offset)
    status = status.strip().lower()
    clauses = ["TRUE"]
    args: list[Any] = []
    if status:
        # Map UI refund statuses onto live_refunds where possible.
        mapped = {
            "pending": "pending",
            "requested": "pending",
            "approved": "pending",
            "processed": "processed",
            "failed": "failed",
            "rejected": "failed",
        }.get(status, status)
        args.append(mapped)
        clauses.append(f"r.status = ${len(args)}")
    where = " AND ".join(clauses)
    args.extend([limit, offset])
    limit_i, offset_i = len(args) - 1, len(args)
    async with get_pool().acquire() as conn:
        total = int(
            await conn.fetchval(
                f"SELECT count(*) FROM live_refunds r WHERE {where}", *args[:-2]
            )
            or 0
        )
        rows = await conn.fetch(
            f"""
            SELECT r.id, r.payment_id, r.amount_minor, r.currency, r.reason, r.status,
                   r.provider_refund_id, r.failure_reason, r.attempts, r.processed_at,
                   r.created_at,
                   COALESCE(p.reference, '') AS payment_reference,
                   p.provider_payment_id,
                   COALESCE(b.business_name, '') AS business_name
            FROM live_refunds r
            LEFT JOIN payments p ON p.id = r.payment_id
            LEFT JOIN business_profiles b ON b.id = p.business_profile_id
            WHERE {where}
            ORDER BY r.created_at DESC
            LIMIT ${limit_i} OFFSET ${offset_i}
            """,
            *args,
        )
    items = [
        RouteRefund(
            id=row["id"],
            payment_id=row["payment_id"],
            payment_reference=row["payment_reference"] or "—",
            provider_payment_id=row["provider_payment_id"],
            business_name=row["business_name"] or "Unknown business",
            amount_minor=int(row["amount_minor"]),
            currency=row["currency"],
            reason=row["reason"],
            status=row["status"],
            provider_refund_id=row["provider_refund_id"],
            failure_reason=row["failure_reason"],
            attempts=int(row["attempts"]),
            processed_at=row["processed_at"],
            created_at=row["created_at"],
        )
        for row in rows
    ]
    return _page(items, total, limit, offset)


async def list_linked_accounts(
    *, status: str = "", limit: int = 50, offset: int = 0
) -> RoutePage:
    _ = status
    return _page([], 0, max(1, min(limit, 200)), max(0, offset))


async def list_reconciliations(
    *, status: str = "", limit: int = 50, offset: int = 0
) -> RoutePage:
    _ = status
    return _page([], 0, max(1, min(limit, 200)), max(0, offset))


def refuse_action() -> None:
    raise bad_request(ERR_ROUTE_ACTION_UNAVAILABLE, MSG_ROUTE_ACTION_UNAVAILABLE)


async def export_csv(*, kind: str, status: str = "") -> tuple[str, str]:
    kind = kind.strip().lower()
    if kind == "payments":
        page = await list_payments(status=status, limit=5000, offset=0)
        headers = [
            "id",
            "reference",
            "status",
            "amount_minor",
            "currency",
            "provider",
            "method",
            "provider_order_id",
            "provider_payment_id",
            "business_name",
            "job_title",
            "paid_at",
            "created_at",
        ]
        rows = [
            [
                str(item.id),
                item.reference,
                item.status,
                item.amount_minor,
                item.currency,
                item.provider,
                item.method,
                item.provider_order_id,
                item.provider_payment_id or "",
                item.business_name,
                item.job_title,
                item.paid_at.isoformat() if item.paid_at else "",
                item.created_at.isoformat(),
            ]
            for item in page.items
        ]
    elif kind == "transfers":
        page = await list_transfers(status=status, limit=5000, offset=0)
        headers = [
            "id",
            "status",
            "worker_name",
            "amount_minor",
            "currency",
            "failure_reason",
            "created_at",
        ]
        rows = [
            [
                str(item.id),
                item.status,
                item.worker_name,
                item.amount_minor,
                item.currency,
                item.failure_reason or "",
                item.created_at.isoformat(),
            ]
            for item in page.items
        ]
    elif kind == "refunds":
        page = await list_refunds(status=status, limit=5000, offset=0)
        headers = [
            "id",
            "payment_reference",
            "business_name",
            "amount_minor",
            "status",
            "reason",
            "created_at",
        ]
        rows = [
            [
                str(item.id),
                item.payment_reference,
                item.business_name,
                item.amount_minor,
                item.status,
                item.reason,
                item.created_at.isoformat(),
            ]
            for item in page.items
        ]
    else:
        raise bad_request("invalid_export", f"Unknown export kind: {kind}")
    buffer = io.StringIO()
    writer = csv.writer(buffer)
    writer.writerow(headers)
    writer.writerows(rows)
    return f"kaaamnow-{kind}.csv", buffer.getvalue()


async def request_refund(_payment_id: UUID, **_: Any) -> None:
    refuse_action()
