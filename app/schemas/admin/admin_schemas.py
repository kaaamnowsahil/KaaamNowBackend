"""Admin dashboard: resource metadata, generic record pages, metrics overview."""

from __future__ import annotations

from typing import Any, Literal

from pydantic import BaseModel, Field

AdminRecord = dict[str, Any]


class AdminColumn(BaseModel):
    name: str
    data_type: str = Field(examples=["character varying"])
    udt_name: str = Field(examples=["varchar"])
    nullable: bool
    has_default: bool
    max_length: int | None = None
    primary_key: bool
    read_only: bool
    writable_on_create: bool
    writable_on_update: bool
    searchable: bool
    filterable: bool
    sortable: bool


class AdminResourceInfo(BaseModel):
    name: str = Field(examples=["work_categories"])
    table: str
    primary_key: list[str]
    operations: list[str] = Field(description="Allowed writes (read is always allowed).")
    delete_mode: str | None = Field(description="soft | hard | null when delete is disabled.")
    default_sort: str
    columns: list[AdminColumn]


class AdminResourceList(BaseModel):
    items: list[AdminResourceInfo]


class AdminRecordPage(BaseModel):
    items: list[AdminRecord]
    total: int
    limit: int
    offset: int


class AdminCount(BaseModel):
    key: str
    count: int


class AdminMonth(BaseModel):
    month: str = Field(description="Calendar month in India, YYYY-MM.", examples=["2026-12"])
    workers: int = Field(description="Worker profiles created in that month.")
    businesses: int = Field(default=0, description="Business profiles created in that month.")
    cancellations: int = Field(default=0, description="Shifts cancelled in that month.")
    work_completed: int = Field(default=0, description="Shifts completed in that month.")
    work_pending: int = Field(default=0, description="Shifts still open that were created in that month.")
    payments_minor: int = Field(description="Succeeded payments collected in that month, in paise.")
    payments_succeeded: int = Field(default=0, description="Succeeded payments in that month.")
    payments_cancelled: int = Field(default=0, description="Cancelled payments in that month.")
    payments_pending: int = Field(default=0, description="Pending payments in that month.")
    tickets_open: int = Field(default=0, description="Support tickets opened that month and still open.")
    tickets_in_progress: int = Field(default=0, description="Support tickets still in progress from that month.")
    tickets_closed: int = Field(default=0, description="Support tickets closed that month.")


class AdminDay(BaseModel):
    day: str = Field(description="Calendar day in India, YYYY-MM-DD.")
    posted: int = Field(default=0, description="Shifts posted that day.")
    live: int = Field(default=0, description="Live shifts that started that day.")
    workers: int = Field(default=0, description="Worker profiles created that day.")
    businesses: int = Field(default=0, description="Business profiles created that day.")
    cancellations: int = Field(default=0, description="Shifts cancelled that day.")
    work_completed: int = Field(default=0, description="Shifts completed that day.")
    work_pending: int = Field(default=0, description="Shifts still open that were created that day.")
    payments_succeeded: int = Field(default=0, description="Succeeded payments that day.")
    payments_cancelled: int = Field(default=0, description="Cancelled payments that day.")
    payments_pending: int = Field(default=0, description="Pending payments that day.")
    tickets_open: int = Field(default=0, description="Support tickets opened that day and still open.")
    tickets_in_progress: int = Field(default=0, description="Support tickets still in progress from that day.")
    tickets_closed: int = Field(default=0, description="Support tickets closed that day.")


class AdminMetricsOverview(BaseModel):
    users_total: int
    users_active: int
    workers_total: int
    workers_by_verification: list[AdminCount]
    businesses_total: int
    businesses_by_verification: list[AdminCount]
    shifts_total: int
    shifts_by_status: list[AdminCount]
    open_support_tickets: int
    pending_withdrawals: int
    pending_withdrawals_minor: int
    total_paid_out_minor: int = Field(description="Sum of paid withdrawals (paise).")
    invoiced_paid_minor: int = Field(description="Sum of paid invoice totals (paise).")
    platform_fees_minor: int = Field(description="Platform fee revenue on paid invoices.")
    payments_succeeded_minor: int
    monthly: list[AdminMonth] = Field(default_factory=list)
    daily: list[AdminDay] = Field(default_factory=list)
    currency: str = "INR"


class AdminSearchRadius(BaseModel):
    """Search distances in effect now; ``source`` = ``default`` until an admin saves them."""

    live_initial_radius_km: float
    live_max_radius_km: float
    scheduled_notify_radius_km: float
    feed_radius_km: float
    worker_max_shift_distance_km: float
    source: Literal["admin", "default"]


class AdminLocalityPosting(BaseModel):
    """Workers required nearby before a business can post. ``source`` is ``default`` until saved."""

    min_registered_workers: int
    radius_km: float
    source: Literal["admin", "default"]


class AdminPayoutSettings(BaseModel):
    """Withdrawal rules in effect now; ``source`` = ``default`` until an admin saves them."""

    min_withdrawal_minor: int
    source: Literal["admin", "default"]
