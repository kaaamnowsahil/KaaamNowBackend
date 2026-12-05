"""Response models for admin Payments & Worker transfers ledger."""

from __future__ import annotations

from datetime import datetime
from typing import Any, Literal
from uuid import UUID

from pydantic import BaseModel, Field


class RoutePage(BaseModel):
    items: list[Any]
    total: int
    limit: int
    offset: int


class RouteConfig(BaseModel):
    route_enabled: bool
    razorpayx_payout_enabled: bool
    require_admin_approval: bool
    mode: Literal["test", "live"]
    payment_provider: str
    payout_provider: str
    linked_account_category_set: bool
    webhook_secret_set: bool


class RouteTransferBucket(BaseModel):
    count: int
    amount_minor: int


class RouteOverview(BaseModel):
    captured_minor: int
    captured_count: int
    worker_gross_minor: int
    worker_commission_minor: int
    refunded_minor: int
    refunds_awaiting: int
    open_reconciliations: int
    transfers: dict[str, RouteTransferBucket]


class RoutePayment(BaseModel):
    id: UUID
    reference: str
    status: str
    gateway_status: str
    provider: str
    method: str
    amount_minor: int
    refunded_minor: int = 0
    transferred_minor: int = 0
    currency: str
    provider_order_id: str
    provider_payment_id: str | None
    invoice_id: UUID
    invoice_kind: str
    invoice_reference: str
    business_name: str
    job_title: str
    paid_at: datetime | None
    created_at: datetime


class RouteTransfer(BaseModel):
    id: UUID
    status: str
    invoice_id: str = ""
    assignment_id: str = ""
    worker_profile_id: UUID
    worker_name: str
    business_name: str = ""
    job_title: str = "Worker withdrawal"
    payment_id: str | None = None
    payment_reference: str | None = None
    razorpay_order_id: str | None = None
    razorpay_payment_id: str | None = None
    razorpay_transfer_id: str | None = None
    linked_account_id: str | None = None
    gross_minor: int
    commission_minor: int = 0
    amount_minor: int
    reversed_minor: int = 0
    currency: str
    failure_reason: str | None
    attempts: int = 0
    approved_at: datetime | None = None
    initiated_at: datetime | None
    processed_at: datetime | None
    released_at: datetime | None = None
    created_at: datetime


class RouteRefund(BaseModel):
    id: UUID
    payment_id: UUID
    payment_reference: str
    provider_payment_id: str | None = None
    business_name: str
    amount_minor: int
    currency: str
    reason: str
    reverse_transfers: bool = False
    reversed_minor: int = 0
    status: str
    provider_refund_id: str | None
    failure_reason: str | None
    attempts: int
    approved_at: datetime | None = None
    processed_at: datetime | None
    created_at: datetime


class LinkedAccount(BaseModel):
    id: UUID
    worker_profile_id: UUID
    worker_name: str
    worker_phone: str = ""
    razorpay_account_id: str | None = None
    product_id: str | None = None
    activation_status: str = "not_configured"
    account_status: str | None = None
    legal_name: str = ""
    bank_account_last4: str | None = None
    ifsc: str | None = None
    requirements: list[dict[str, Any]] = Field(default_factory=list)
    last_error: str | None = None
    activated_at: datetime | None = None
    updated_at: datetime


class Reconciliation(BaseModel):
    id: UUID
    kind: str
    subject_id: str
    razorpay_id: str | None = None
    local_status: str
    provider_status: str | None = None
    detail: str
    status: Literal["open", "resolved"]
    resolved_at: datetime | None = None
    created_at: datetime
