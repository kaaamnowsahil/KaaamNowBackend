"""Admin Payments & Worker transfers (`/admin/route`) path constants."""

from __future__ import annotations

from typing import Final

from app.constants.application.application_common import API_V1, SEGMENT_ADMIN

ADMIN_ROUTE_LEDGER_PREFIX: Final[str] = f"{API_V1}{SEGMENT_ADMIN}/route"
OPENAPI_TAG_ADMIN_ROUTE: Final[str] = "admin - payments & transfers"

PATH_CONFIG: Final[str] = "/config"
PATH_OVERVIEW: Final[str] = "/overview"
PATH_PAYMENTS: Final[str] = "/payments"
PATH_TRANSFERS: Final[str] = "/transfers"
PATH_REFUNDS: Final[str] = "/refunds"
PATH_LINKED_ACCOUNTS: Final[str] = "/linked-accounts"
PATH_RECONCILIATIONS: Final[str] = "/reconciliations"
PATH_EXPORT: Final[str] = "/export"
PATH_PAYMENT_REFUND: Final[str] = "/payments/{payment_id}/refunds"
PATH_TRANSFER_ACTION: Final[str] = "/transfers/{transfer_id}/{action}"
PATH_REFUND_APPROVE: Final[str] = "/refunds/{refund_id}/approve"
PATH_REFUND_REJECT: Final[str] = "/refunds/{refund_id}/reject"
PATH_LINKED_REFRESH: Final[str] = "/linked-accounts/{account_id}/refresh"
PATH_RECONCILE_RESOLVE: Final[str] = "/reconciliations/{item_id}/resolve"

MSG_ROUTE_ACTION_UNAVAILABLE: Final[str] = (
    "This Razorpay Route action is not available yet. "
    "Use Workspace → Payments and Payouts to track charges and withdrawals."
)
ERR_ROUTE_ACTION_UNAVAILABLE: Final[str] = "route_action_unavailable"

# Withdrawal status → transfer status shown in the admin UI.
WITHDRAWAL_TO_TRANSFER: Final[dict[str, str]] = {
    "initiated": "pending",
    "processing": "processing",
    "paid": "processed",
    "failed": "failed",
}
TRANSFER_TO_WITHDRAWAL: Final[dict[str, str]] = {
    value: key for key, value in WITHDRAWAL_TO_TRANSFER.items()
}
