"""Admin dashboard overview counters computed from live tables."""

from __future__ import annotations

from collections.abc import Iterable

import asyncpg

from app.constants.admin.admin_route_strings import (
    INVOICE_STATUS_PAID,
    PAYMENT_STATUS_SUCCEEDED,
    SUPPORT_STATUS_OPEN,
    WITHDRAWAL_PENDING_STATUSES,
    WITHDRAWAL_STATUS_PAID,
)
from app.constants.billing.billing_route_strings import PROVIDER_RAZORPAY
from app.db.pool import get_pool
from app.repositories.admin import admin_repository
from app.schemas.admin.admin_schemas import AdminCount, AdminDay, AdminMetricsOverview, AdminMonth


def _counts(rows: Iterable[asyncpg.Record]) -> list[AdminCount]:
    return [AdminCount(key=r["key"], count=r["count"]) for r in rows]


async def overview() -> AdminMetricsOverview:
    async with get_pool().acquire() as conn:
        scalars = await admin_repository.metrics_scalars(
            conn,
            open_ticket_status=SUPPORT_STATUS_OPEN,
            pending_withdrawal_statuses=WITHDRAWAL_PENDING_STATUSES,
            paid_withdrawal_status=WITHDRAWAL_STATUS_PAID,
            paid_invoice_status=INVOICE_STATUS_PAID,
            succeeded_payment_status=PAYMENT_STATUS_SUCCEEDED,
            payment_provider=PROVIDER_RAZORPAY,
        )
        workers = await admin_repository.workers_by_verification(conn)
        businesses = await admin_repository.businesses_by_verification(conn)
        shifts = await admin_repository.shifts_by_status(conn)
        days = await admin_repository.daily_shifts(conn, payment_provider=PROVIDER_RAZORPAY)
        months = await admin_repository.monthly_activity(
            conn,
            succeeded_payment_status=PAYMENT_STATUS_SUCCEEDED,
            payment_provider=PROVIDER_RAZORPAY,
        )
    return AdminMetricsOverview(
        **{k: int(v) for k, v in dict(scalars).items()},
        workers_by_verification=_counts(workers),
        businesses_by_verification=_counts(businesses),
        shifts_by_status=_counts(shifts),
        daily=[
            AdminDay(
                day=row["day"],
                posted=int(row["posted"]),
                live=int(row["live"]),
                workers=int(row["workers"]),
                businesses=int(row["businesses"]),
                cancellations=int(row["cancellations"]),
                work_completed=int(row["work_completed"]),
                work_pending=int(row["work_pending"]),
                payments_succeeded=int(row["payments_succeeded"]),
                payments_cancelled=int(row["payments_cancelled"]),
                payments_pending=int(row["payments_pending"]),
                tickets_open=int(row["tickets_open"]),
                tickets_in_progress=int(row["tickets_in_progress"]),
                tickets_closed=int(row["tickets_closed"]),
            )
            for row in days
        ],
        monthly=[
            AdminMonth(
                month=row["month"],
                workers=int(row["workers"]),
                businesses=int(row["businesses"]),
                cancellations=int(row["cancellations"]),
                work_completed=int(row["work_completed"]),
                work_pending=int(row["work_pending"]),
                payments_minor=int(row["payments_minor"]),
                payments_succeeded=int(row["payments_succeeded"]),
                payments_cancelled=int(row["payments_cancelled"]),
                payments_pending=int(row["payments_pending"]),
                tickets_open=int(row["tickets_open"]),
                tickets_in_progress=int(row["tickets_in_progress"]),
                tickets_closed=int(row["tickets_closed"]),
            )
            for row in months
        ],
    )
