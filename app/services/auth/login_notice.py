"""WhatsApp and email after login, signup, approval, or a completed job. Never fails the action."""

from __future__ import annotations

import asyncio
import html
import os
from datetime import datetime
from uuid import UUID
from zoneinfo import ZoneInfo

import asyncpg
import httpx

from app.config.settings import load_settings
from app.constants.application.application_constants import ROLE_BUSINESS, ROLE_WORKER
from app.constants.auth.auth_route_strings import (
    APITXT_TIMEOUT_SECONDS,
    LOGIN_NOTICE_TIMEOUT_SECONDS,
)
from app.db.pool import get_pool
from app.observability.logging import get_logger, log_extra
from app.schemas.users.user_schemas import MeResponse
from app.services.auth.login_notice_copy import (
    CLOSER,
    GREETING,
    HYPE,
    JOB_FALLBACK,
    LABELS,
    UNNAMED_GREETING,
    VOICE,
    age_band,
    line,
    message,
)

log = get_logger(__name__)

_IST = ZoneInfo("Asia/Kolkata")
_EVENTS = (
    "login",
    "signup",
    "order_complete",
    "account_approved",
    "account_rejected",
    "account_on_hold",
    "account_deleted",
)

_LOOKUP = """
SELECT subject, body
FROM customer_messages
WHERE event = $1 AND language_code = $2 AND channel = $3 AND is_active
  AND audience IN ($4, 'all')
ORDER BY CASE WHEN audience = $4 THEN 0 ELSE 1 END
LIMIT 1
"""

_AGE = "SELECT age FROM worker_profiles WHERE user_id = $1"


def signed_in_role(me: MeResponse) -> str | None:
    """Business or Worker for this sign-in. Admin-only accounts get nothing."""
    if me.active_role in (ROLE_BUSINESS, ROLE_WORKER):
        return me.active_role
    for role in me.roles:
        if role in (ROLE_BUSINESS, ROLE_WORKER):
            return role
    return None


def language_of(code: str | None) -> str:
    lowered = (code or "").strip().lower()
    return lowered if lowered in LABELS else "en"


def _fill(template: str, fields: dict[str, str]) -> str:
    class _Safe(dict[str, str]):
        def __missing__(self, key: str) -> str:
            return ""

    return template.format_map(_Safe(fields))


def _fallback(event: str, language: str, role: str, channel: str) -> tuple[str, str]:
    return message(language, event, role, channel)


def _fields(
    me_name: str,
    role: str | None,
    language: str,
    support: str,
    job: str,
    age: int | None,
    event: str,
    reason: str = "",
) -> dict[str, str]:
    business, worker, fallback = LABELS[language]
    display_name = me_name.strip()
    name = display_name or fallback
    label = business if role == ROLE_BUSINESS else worker
    clock = datetime.now(_IST)
    spoken = f"{clock.day} {clock.strftime('%b %Y')}, {clock.strftime('%I:%M %p').lstrip('0')}"
    band = age_band(age)
    greeting_template = line(GREETING, language, band)
    greeting = (
        _fill(greeting_template, {"name": display_name})
        if display_name
        else UNNAMED_GREETING[language]
    )
    hype_table = HYPE.get(event) or HYPE["login"]
    closer_table = CLOSER.get(event) or CLOSER["login"]
    return {
        "name": name,
        "role": label,
        "when": spoken,
        "support": support,
        "job": job.strip() or JOB_FALLBACK.get(language, JOB_FALLBACK["en"]),
        "greeting": greeting,
        "hype": line(hype_table, language, band),
        "voice": line(VOICE, language, band),
        "closer": line(closer_table, language, band),
        "reason": reason.strip(),
    }


async def _stored(event: str, language: str, channel: str, role: str) -> tuple[str, str] | None:
    try:
        pool = get_pool()
    except RuntimeError:
        return None
    try:
        async with pool.acquire() as conn:
            row = await conn.fetchrow(_LOOKUP, event, language, channel, role)
    except (asyncpg.PostgresError, OSError) as exc:
        log.warning("login notice lookup failed", extra=log_extra(error=type(exc).__name__))
        return None
    if row is None:
        return None
    return str(row["subject"] or ""), str(row["body"] or "")


async def _known_age(user_id: UUID | None) -> int | None:
    """Age the person already saved on a worker profile. Never guessed."""
    if user_id is None:
        return None
    try:
        pool = get_pool()
    except RuntimeError:
        return None
    try:
        async with pool.acquire() as conn:
            value = await conn.fetchval(_AGE, user_id)
    except (asyncpg.PostgresError, OSError) as exc:
        log.warning("login notice age lookup failed", extra=log_extra(error=type(exc).__name__))
        return None
    return int(value) if value is not None else None


async def _text(
    event: str, language: str, channel: str, role: str, fields: dict[str, str]
) -> tuple[str, str]:
    stored = await _stored(event, language, channel, role)
    if stored is None and language != "en":
        stored = await _stored(event, "en", channel, role)
    subject, body = stored if stored is not None else _fallback(event, language, role, channel)
    return _fill(subject, fields), _fill(body, fields)


_NAME_MARK = (
    '<span style="color:#f8fafc">Kaaam</span><span style="color:#8b5cf6">Now</span>'
)
_HEART_MARK = f'{_NAME_MARK} <span style="color:#fb7185">❤️</span>'


def _paint_brand(escaped: str) -> str:
    """Kaaam stays light and Now stays purple wherever the name appears."""
    return escaped.replace("KaaamNow ❤️", _HEART_MARK).replace("KaaamNow", _NAME_MARK)


def email_html(text: str) -> str:
    """Dark KaaamNow letter. Lighter type so it stays readable. WhatsApp stays plain text."""
    blocks = [block.strip() for block in text.split("\n\n") if block.strip()]
    paragraphs: list[str] = []
    for index, block in enumerate(blocks):
        safe = _paint_brand(html.escape(block).replace(chr(10), "<br>"))
        stretched = "loveeeeee" in block
        if index == 0:
            style = "margin:0 0 12px;font-size:22px;line-height:1.35;font-weight:600;color:#f8fafc"
        elif stretched:
            style = "margin:0 0 12px;font-size:18px;line-height:1.45;font-weight:600;letter-spacing:0.08em;color:#f8fafc"
        else:
            style = "margin:0 0 12px;font-size:16px;line-height:1.6;font-weight:500;color:#e2e8f0"
        paragraphs.append(f"<p style=\"{style}\">{safe}</p>")
    body = "".join(paragraphs)
    font = "Montserrat,Arial,Helvetica,sans-serif"
    # White + the dark ground color, so both colors still show on the purple bar.
    banner_name = (
        '<span style="color:#ffffff">Kaaam</span>'
        '<span style="color:#0b1020">Now</span>'
    )
    return (
        "<!DOCTYPE html><html><body style=\"margin:0;padding:0;background:#0b1020\">"
        "<table role=\"presentation\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" "
        "style=\"background:#0b1020;padding:24px 12px\"><tr><td align=\"center\">"
        "<table role=\"presentation\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" "
        "style=\"max-width:560px;background:#171f35;border-radius:24px;overflow:hidden;"
        "border:1px solid #29334b\">"
        "<tr><td style=\"background:#8b5cf6;padding:22px 24px;"
        f"font-family:{font};color:#ffffff\">"
        "<div style=\"font-size:13px;font-weight:600;letter-spacing:0.16em\">"
        f"🚀 {banner_name} 🔥</div>"
        "<div style=\"margin-top:8px;font-size:22px;line-height:1.25;font-weight:600\">"
        "More than a message 🎉💪❤️</div>"
        "<div style=\"margin-top:10px;font-size:18px;letter-spacing:0.08em\">👀 ✨ 🚀 🏆 ❤️</div>"
        "</td></tr>"
        "<tr><td style=\"padding:24px 24px 16px;"
        f"font-family:{font};background:#171f35\">"
        f"{body}"
        "</td></tr></table></td></tr></table></body></html>"
    )


def _support_address(raw: str) -> str:
    """Customer mail always points at support, even when another address is listed first."""
    for part in raw.split(","):
        address = part.strip()
        if address.lower() == "support@kaaamnow.in":
            return address
    return "support@kaaamnow.in"


def _provider_note(response: httpx.Response) -> str:
    try:
        body = response.json()
    except ValueError:
        return ""
    if not isinstance(body, dict):
        return ""
    message = body.get("message") or body.get("error") or ""
    return str(message)[:160]


def _accepted(response: httpx.Response) -> bool:
    if response.status_code not in {200, 201}:
        return False
    try:
        body = response.json()
    except ValueError:
        return False
    if not isinstance(body, dict):
        return False
    # Resend returns {"id": "..."} with no status field.
    if body.get("id") and not body.get("error"):
        return True
    status = str(body.get("status", "")).lower()
    message = str(body.get("message", "")).lower()
    return status in {"success", "200"} or message == "success"


async def _post(url: str, *, json_body: dict, headers: dict[str, str]) -> httpx.Response:
    async with httpx.AsyncClient(timeout=APITXT_TIMEOUT_SECONDS) as client:
        return await client.post(url, json=json_body, headers=headers)


def _digits_e164_india(phone: str) -> str:
    """Strip non-digits; bare 10-digit Indian mobiles get 91 prepended."""
    digits = "".join(ch for ch in phone if ch.isdigit())
    if len(digits) == 10:
        return f"91{digits}"
    return digits


async def _send_whatsapp(phone: str, text: str) -> None:
    # Local/dev only via env — not a Settings field (no prod gateway yet).
    base = os.getenv("WHATSAPP_GATEWAY_URL", "").strip().rstrip("/")
    if not text.strip():
        return
    if not base:
        log.warning(
            "login whatsapp skipped",
            extra=log_extra(missing="WHATSAPP_GATEWAY_URL"),
        )
        return
    to = _digits_e164_india(phone)
    if not to:
        log.warning("login whatsapp skipped", extra=log_extra(missing="phone"))
        return
    headers: dict[str, str] = {"Content-Type": "application/json"}
    token = os.getenv("WHATSAPP_GATEWAY_TOKEN", "").strip()
    if token:
        headers["Authorization"] = f"Bearer {token}"
    try:
        response = await _post(
            f"{base}/send",
            json_body={"to": to, "text": text},
            headers=headers,
        )
    except httpx.HTTPError as exc:
        log.warning(
            "login whatsapp gateway request failed",
            extra=log_extra(error=str(exc)[:160]),
        )
        return
    if response.status_code < 200 or response.status_code >= 300:
        log.warning(
            "login whatsapp was not accepted",
            extra=log_extra(http_status=response.status_code, provider=_provider_note(response)),
        )


async def _send_email(email: str, subject: str, body: str) -> None:
    settings = load_settings()
    key = settings.login_email_api_key.strip()
    address = email.strip()
    if not address or not body.strip():
        return
    if not key:
        log.warning("login email skipped", extra=log_extra(missing="LOGIN_EMAIL_API_KEY"))
        return
    support = _support_address(settings.support_email)
    sender = settings.login_email_from.strip() or f"KaaamNow <{support}>"
    response = await _post(
        settings.login_email_api_url,
        json_body={
            "from": sender,
            "to": [address],
            "subject": subject or "KaaamNow",
            "text": body,
            "html": email_html(body),
        },
        headers={"Authorization": f"Bearer {key}"},
    )
    if not _accepted(response):
        log.warning(
            "login email was not accepted",
            extra=log_extra(http_status=response.status_code, provider=_provider_note(response)),
        )


async def _deliver(
    *,
    event: str,
    phone: str,
    email: str,
    name: str,
    role: str | None,
    language_code: str | None,
    job: str = "",
    reason: str = "",
    user_id: UUID | None = None,
) -> None:
    if event not in _EVENTS or role not in (ROLE_BUSINESS, ROLE_WORKER):
        return
    settings = load_settings()
    language = language_of(language_code)
    fields = _fields(
        name,
        role,
        language,
        _support_address(settings.support_email),
        job,
        await _known_age(user_id),
        event,
        reason,
    )
    _whatsapp_subject, whatsapp_body = await _text(event, language, "whatsapp", role, fields)
    email_subject, email_body = await _text(event, language, "email", role, fields)
    text = whatsapp_body or email_body
    try:
        results = await asyncio.wait_for(
            asyncio.gather(
                _send_whatsapp(phone, text),
                _send_email(email, email_subject, email_body),
                return_exceptions=True,
            ),
            LOGIN_NOTICE_TIMEOUT_SECONDS,
        )
    except Exception as exc:
        log.warning("login notice failed", extra=log_extra(error=type(exc).__name__))
        return
    for result in results:
        if isinstance(result, Exception):
            log.warning("login notice failed", extra=log_extra(error=type(result).__name__))


async def notify_signed_in(me: MeResponse, event: str = "login") -> None:
    """Tell the person they signed in or just created the account."""
    role = signed_in_role(me)
    if role is None:
        return
    await _deliver(
        event="signup" if event == "signup" else "login",
        phone=me.phone,
        email=me.email or "",
        name=me.full_name,
        role=role,
        language_code=me.language_code,
        user_id=me.id,
    )


async def notify_order_completed(user_id: UUID, job_title: str) -> None:
    """Tell the worker their job is complete. A send failure stays off the completion."""
    try:
        pool = get_pool()
    except RuntimeError:
        return
    try:
        async with pool.acquire() as conn:
            row = await conn.fetchrow(
                """
                SELECT u.phone, u.full_name, u.email, u.language_code, u.active_role
                FROM users u
                WHERE u.id = $1
                """,
                user_id,
            )
    except (asyncpg.PostgresError, OSError) as exc:
        log.warning("order notice lookup failed", extra=log_extra(error=type(exc).__name__))
        return
    if row is None:
        return
    role = row["active_role"] if row["active_role"] in (ROLE_BUSINESS, ROLE_WORKER) else ROLE_WORKER
    await _deliver(
        event="order_complete",
        phone=row["phone"],
        email=row["email"] or "",
        name=row["full_name"] or "",
        role=role,
        language_code=row["language_code"],
        job=job_title,
        user_id=user_id,
    )


async def notify_account_approved(user_id: UUID, role: str) -> None:
    """Tell the person an admin approved their worker or business account."""
    if role not in (ROLE_BUSINESS, ROLE_WORKER):
        return
    try:
        pool = get_pool()
    except RuntimeError:
        return
    try:
        async with pool.acquire() as conn:
            row = await conn.fetchrow(
                """
                SELECT u.phone, u.full_name, u.email, u.language_code
                FROM users u
                WHERE u.id = $1
                """,
                user_id,
            )
    except (asyncpg.PostgresError, OSError) as exc:
        log.warning("approval notice lookup failed", extra=log_extra(error=type(exc).__name__))
        return
    if row is None:
        return
    await _deliver(
        event="account_approved",
        phone=row["phone"],
        email=row["email"] or "",
        name=row["full_name"] or "",
        role=role,
        language_code=row["language_code"],
        user_id=user_id,
    )


async def notify_account_rejected(user_id: UUID, role: str, reason: str) -> None:
    """Tell the person an admin rejected the account, and include the written reason."""
    if role not in (ROLE_BUSINESS, ROLE_WORKER):
        return
    try:
        pool = get_pool()
    except RuntimeError:
        return
    try:
        async with pool.acquire() as conn:
            row = await conn.fetchrow(
                """
                SELECT u.phone, u.full_name, u.email, u.language_code
                FROM users u
                WHERE u.id = $1
                """,
                user_id,
            )
    except (asyncpg.PostgresError, OSError) as exc:
        log.warning("rejection notice lookup failed", extra=log_extra(error=type(exc).__name__))
        return
    if row is None:
        return
    await _deliver(
        event="account_rejected",
        phone=row["phone"],
        email=row["email"] or "",
        name=row["full_name"] or "",
        role=role,
        language_code=row["language_code"],
        reason=reason,
        user_id=user_id,
    )


async def notify_account_on_hold(user_id: UUID, role: str, reason: str) -> None:
    await _notify_account_action(user_id, role, reason, "account_on_hold")


async def notify_account_deleted(user_id: UUID, role: str, reason: str) -> None:
    await _notify_account_action(user_id, role, reason, "account_deleted")


async def _notify_account_action(user_id: UUID, role: str, reason: str, event: str) -> None:
    try:
        async with get_pool().acquire() as conn:
            row = await conn.fetchrow(
                """
                SELECT phone, full_name, email, language_code
                FROM users
                WHERE id = $1
                """,
                user_id,
            )
    except (asyncpg.PostgresError, OSError) as exc:
        log.warning("account action notice lookup failed", extra=log_extra(error=type(exc).__name__))
        return
    if row is None:
        return
    await _deliver(
        event=event,
        phone=row["phone"],
        email=row["email"] or "",
        name=row["full_name"] or "",
        role=role,
        language_code=row["language_code"],
        reason=reason,
        user_id=user_id,
    )


async def notify_job_done(*user_ids: UUID, job_title: str) -> None:
    """Tell the worker and the business the job is done. Each person is told once."""
    seen: set[UUID] = set()
    for user_id in user_ids:
        if user_id in seen:
            continue
        seen.add(user_id)
        await notify_order_completed(user_id, job_title)
