"""Terms, FAQ & Help and support ticket route constants."""

from __future__ import annotations

from typing import Final

from app.constants.application.application_common import API_V1, SEGMENT_CONTENT, SEGMENT_SUPPORT

CONTENT_ROUTE_PREFIX: Final[str] = f"{API_V1}{SEGMENT_CONTENT}"
SUPPORT_ROUTE_PREFIX: Final[str] = f"{API_V1}{SEGMENT_SUPPORT}"
OPENAPI_TAG_CONTENT: Final[str] = "content"
OPENAPI_TAG_SUPPORT: Final[str] = "support"

PATH_TERMS: Final[str] = "/terms"
PATH_FAQS: Final[str] = "/faqs"
PATH_PRESENCE: Final[str] = "/presence"
PATH_BANNERS: Final[str] = "/banners"
PATH_BANNER_IMAGE: Final[str] = "/banners/image"
PATH_BANNER_ID: Final[str] = "/banners/{banner_id}"
PATH_TICKETS: Final[str] = "/tickets"
PATH_EMERGENCY: Final[str] = "/emergency"
TOPIC_EMERGENCY: Final[str] = "emergency"
PRIORITY_URGENT: Final[str] = "urgent"

SLUG_TERMS: Final[str] = "terms"
AUDIENCE_ALL: Final[str] = "all"
FAQ_SEARCH_MAX_LENGTH: Final[int] = 100

ADMIN_CONTENT_ROUTE_PREFIX: Final[str] = f"{API_V1}/admin"
OPENAPI_TAG_ADMIN_CONTENT: Final[str] = "admin - content"
PATH_FAQ_ID: Final[str] = "/faqs/{faq_id}"
PATH_TERMS_AUDIENCE: Final[str] = "/terms/{audience}"

MSG_CONTENT_NOT_FOUND: Final[str] = "Content not found."
MSG_FAQ_NOT_FOUND: Final[str] = "FAQ not found."
MSG_BANNER_NOT_FOUND: Final[str] = "Banner not found."
MSG_FAQ_EXISTS: Final[str] = "This audience already has an FAQ with that question or slug."
MSG_SUPPORT_SHIFT_NOT_FOUND: Final[str] = "Shift not found."
