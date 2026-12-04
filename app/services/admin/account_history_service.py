"""Account timeline for the admin: apply, approval, strikes, and holds."""

from __future__ import annotations

from datetime import datetime
from decimal import Decimal
from typing import Literal
from uuid import UUID

from pydantic import BaseModel

from app.db.pool import get_pool
from app.exceptions.api_errors import not_found

AccountRole = Literal["worker", "business"]

_STRIKE_REASONS = {
    "cancel": "Late cancellation",
    "no_show": "Missed the shift",
    "walk_off": "Left during the shift",
    "unfilled": "Shift went unfilled",
}


class AccountHistoryEvent(BaseModel):
    at: datetime | None
    title: str
    detail: str
    actor: str


class CompletedWorkItem(BaseModel):
    at: datetime | None
    job_title: str
    category: str
    shift_type: str
    business_name: str
    worker_name: str
    earned_minor: int | None
    hourly_rate_minor: int
    stars: int | None
    review: str
    minutes: int | None


class AccountHistory(BaseModel):
    events: list[AccountHistoryEvent]
    work: list[CompletedWorkItem] = []


_EVENT_TITLES = {
    "hold": "Put on hold",
    "unhold": "Hold lifted",
    "suspended": "Suspended",
    "reactivated": "Reactivated",
}


async def insert_account_event(
    conn,
    user_id: UUID,
    role: AccountRole,
    event_type: str,
    reason: str,
    actor_user_id: UUID | None,
) -> None:
    await conn.execute(
        """
        INSERT INTO account_events (user_id, role, event_type, reason, actor_user_id)
        VALUES ($1, $2, $3, $4, $5)
        """,
        user_id,
        role,
        event_type,
        reason.strip(),
        actor_user_id,
    )


async def preserve_open_hold(conn, user_id: UUID, role: AccountRole) -> bool:
    """Copy the current hold into history before it is cleared. Returns whether one is open."""
    if role == "worker":
        row = await conn.fetchrow(
            """
            SELECT banned_at AS held_at, hold_reason, held_by_user_id
            FROM worker_profiles WHERE user_id = $1 AND banned_at IS NOT NULL
            """,
            user_id,
        )
    else:
        row = await conn.fetchrow(
            """
            SELECT held_at, hold_reason, held_by_user_id
            FROM business_profiles
            WHERE user_id = $1 AND held_at IS NOT NULL
            ORDER BY is_primary DESC, created_at
            LIMIT 1
            """,
            user_id,
        )
    if row is None:
        return False
    await conn.execute(
        """
        INSERT INTO account_events (user_id, role, event_type, reason, actor_user_id, created_at)
        SELECT $1, $2::varchar, 'hold', $3, $4, $5
        WHERE NOT EXISTS (
            SELECT 1 FROM account_events
            WHERE user_id = $1 AND role = $2::varchar AND event_type = 'hold'
              AND created_at >= $5::timestamptz - interval '5 seconds'
              AND created_at <= $5::timestamptz + interval '5 seconds'
        )
        """,
        user_id,
        role,
        (row["hold_reason"] or "").strip() or "Held automatically after strikes reached the limit.",
        row["held_by_user_id"],
        row["held_at"],
    )
    return True


def _weight(value: Decimal) -> str:
    text = f"{value:f}".rstrip("0").rstrip(".")
    return text or "0"


def _strike_reason(code: str) -> str:
    return _STRIKE_REASONS.get(code, code.replace("_", " "))


def _named(name: str | None, fallback: str) -> str:
    cleaned = (name or "").strip()
    return cleaned or fallback


def _person(name: str | None, email: str | None, fallback: str) -> str:
    """The real person: their email, or their name when it is not the generic Admin label."""
    cleaned_email = (email or "").strip()
    cleaned_name = (name or "").strip()
    if cleaned_name.lower() == "admin":
        cleaned_name = ""
    if cleaned_name and cleaned_email and cleaned_name.lower() != cleaned_email.lower():
        return f"{cleaned_name} · {cleaned_email}"
    return cleaned_email or cleaned_name or fallback


async def account_history(user_id: UUID, role: AccountRole) -> AccountHistory:
    async with get_pool().acquire() as conn:
        if role == "worker":
            events = await _worker_history(conn, user_id)
            work = await _worker_work(conn, user_id)
        else:
            events = await _business_history(conn, user_id)
            work = await _business_work(conn, user_id)
        events.extend(await _stored_events(conn, user_id))
    events.sort(key=lambda event: (event.at is None, event.at.timestamp() if event.at else 0))
    return AccountHistory(events=events, work=work)


async def _worker_history(conn, user_id: UUID) -> list[AccountHistoryEvent]:
    profile = await conn.fetchrow(
        """
        SELECT wp.id, u.full_name, u.email, wp.created_at, wp.verification_status, wp.verification_note,
               wp.verified_at, wp.updated_at,
               verifier.full_name AS verified_by_name, verifier.email AS verified_by_email,
               wp.banned_at, wp.hold_reason,
               holder.full_name AS held_by_name, holder.email AS held_by_email,
               wp.feed_limited_until
        FROM worker_profiles wp
        JOIN users u ON u.id = wp.user_id
        LEFT JOIN users verifier ON verifier.id = wp.verified_by_user_id
        LEFT JOIN users holder ON holder.id = wp.held_by_user_id
        WHERE wp.user_id = $1
        """,
        user_id,
    )
    if profile is None:
        raise not_found("profile_not_found", "That profile was not found.")
    events = _profile_events(profile, "worker")
    legacy = await _legacy_hold(conn, user_id, profile)
    if legacy is not None:
        events.append(legacy)
    strikes = await conn.fetch(
        """
        SELECT s.created_at, s.weight, s.reason, s.voided_at, s.void_reason,
               vu.full_name AS voided_by_name, vu.email AS voided_by_email, sh.job_title
        FROM worker_strikes s
        LEFT JOIN users vu ON vu.id = s.voided_by_user_id
        LEFT JOIN shift_assignments a ON a.id = s.assignment_id
        LEFT JOIN shifts sh ON sh.id = a.shift_id
        WHERE s.worker_profile_id = $1
        ORDER BY s.created_at
        """,
        profile["id"],
    )
    for strike in strikes:
        job = (strike["job_title"] or "").strip() or "No shift linked"
        events.append(
            AccountHistoryEvent(
                at=strike["created_at"],
                title=f"{_weight(strike['weight'])} strike",
                detail=f"{_strike_reason(strike['reason'])}. {job}.",
                actor="System",
            )
        )
        if strike["voided_at"] is not None:
            why = (strike["void_reason"] or "").strip()
            events.append(
                AccountHistoryEvent(
                    at=strike["voided_at"],
                    title="Strike cleared",
                    detail=why or "The strike was cleared.",
                    actor=_person(strike["voided_by_name"], strike["voided_by_email"], "Not recorded"),
                )
            )
    return events


async def _business_history(conn, user_id: UUID) -> list[AccountHistoryEvent]:
    profiles = await conn.fetch(
        """
        SELECT u.full_name, u.email, bp.business_name, bp.created_at, bp.verification_status,
               bp.verification_note, bp.verified_at, bp.updated_at,
               verifier.full_name AS verified_by_name, verifier.email AS verified_by_email,
               bp.held_at AS banned_at, bp.hold_reason,
               holder.full_name AS held_by_name, holder.email AS held_by_email,
               NULL::timestamptz AS feed_limited_until
        FROM business_profiles bp
        JOIN users u ON u.id = bp.user_id
        LEFT JOIN users verifier ON verifier.id = bp.verified_by_user_id
        LEFT JOIN users holder ON holder.id = bp.held_by_user_id
        WHERE bp.user_id = $1
        ORDER BY bp.is_primary DESC, bp.created_at
        """,
        user_id,
    )
    if not profiles:
        raise not_found("profile_not_found", "That profile was not found.")
    many = len(profiles) > 1
    events: list[AccountHistoryEvent] = []
    for profile in profiles:
        events.extend(_profile_events(profile, "business", profile["business_name"] if many else ""))
        legacy = await _legacy_hold(conn, user_id, profile, profile["business_name"] if many else "")
        if legacy is not None:
            events.append(legacy)
    return events


def _profile_events(profile, role: str, label: str = "") -> list[AccountHistoryEvent]:
    prefix = f"{label} · " if label else ""
    who = "worker" if role == "worker" else "business"
    events = [
        AccountHistoryEvent(
            at=profile["created_at"],
            title=f"{prefix}Applied",
            detail=f"The {who} profile was submitted for review.",
            actor=_person(profile["full_name"] or label, profile["email"], "The account"),
        )
    ]
    status = profile["verification_status"]
    note = (profile["verification_note"] or "").strip()
    reviewer = _person(profile["verified_by_name"], profile["verified_by_email"], "Not recorded")
    if status == "verified" and profile["verified_at"] is not None:
        events.append(
            AccountHistoryEvent(
                at=profile["verified_at"],
                title=f"{prefix}Approved",
                detail=note or "The profile was approved.",
                actor=reviewer,
            )
        )
    elif status == "rejected":
        events.append(
            AccountHistoryEvent(
                at=profile["updated_at"],
                title=f"{prefix}Rejected",
                detail=note or "The profile was rejected.",
                actor=reviewer,
            )
        )
    elif status == "pending":
        events.append(
            AccountHistoryEvent(
                at=None,
                title=f"{prefix}Waiting for approval",
                detail="The profile has not been approved yet.",
                actor="—",
            )
        )
    if profile["feed_limited_until"] is not None:
        events.append(
            AccountHistoryEvent(
                at=profile["feed_limited_until"],
                title=f"{prefix}Fewer shifts until this time",
                detail="Strikes limited how many shifts they can see.",
                actor="System",
            )
        )
    return events


async def _legacy_hold(conn, user_id: UUID, profile, label: str = "") -> AccountHistoryEvent | None:
    """Show a hold that is still open and was saved before history was kept."""
    if profile["banned_at"] is None:
        return None
    saved = await conn.fetchval(
        """
        SELECT 1 FROM account_events
        WHERE user_id = $1 AND event_type = 'hold'
          AND created_at >= $2::timestamptz - interval '5 seconds'
          AND created_at <= $2::timestamptz + interval '5 seconds'
        """,
        user_id,
        profile["banned_at"],
    )
    if saved:
        return None
    prefix = f"{label} · " if label else ""
    reason = (profile["hold_reason"] or "").strip()
    if profile["held_by_name"] or profile["held_by_email"]:
        actor = _person(profile["held_by_name"], profile["held_by_email"], "Not recorded")
        detail = reason or "An admin put this account on hold."
    else:
        actor = "System"
        detail = reason or "Held automatically after strikes reached the limit."
    return AccountHistoryEvent(
        at=profile["banned_at"],
        title=f"{prefix}Put on hold",
        detail=detail,
        actor=actor,
    )


async def _stored_events(conn, user_id: UUID) -> list[AccountHistoryEvent]:
    rows = await conn.fetch(
        """
        SELECT e.created_at, e.event_type, e.reason,
               actor.full_name AS actor_name, actor.email AS actor_email
        FROM account_events e
        LEFT JOIN users actor ON actor.id = e.actor_user_id
        WHERE e.user_id = $1
        ORDER BY e.created_at
        """,
        user_id,
    )
    events = []
    for row in rows:
        reason = (row["reason"] or "").strip()
        events.append(
            AccountHistoryEvent(
                at=row["created_at"],
                title=_EVENT_TITLES.get(row["event_type"], row["event_type"]),
                detail=reason or "No reason was written.",
                actor=_person(
                    row["actor_name"],
                    row["actor_email"],
                    "System" if row["event_type"] == "hold" else "Not recorded",
                ),
            )
        )
    return events


def _rupees_row(amount: int | None) -> int | None:
    return None if amount is None else int(amount)


async def _worker_work(conn, user_id: UUID) -> list[CompletedWorkItem]:
    rows = await conn.fetch(
        """
        SELECT COALESCE(sh.completed_at, att.checked_out_at, att.approved_at, a.updated_at) AS at,
               sh.job_title, wc.name AS category, sh.shift_type,
               bp.business_name, u.full_name AS worker_name,
               a.hourly_rate_minor,
               att.approved_minutes, att.recorded_minutes,
               r.stars, r.review,
               (
                   SELECT SUM(e.amount_minor) FROM earning_ledger_entries e
                   WHERE e.assignment_id = a.id AND e.entry_type = 'shift_earning'
               ) AS earned_minor
        FROM shift_assignments a
        JOIN worker_profiles wp ON wp.id = a.worker_profile_id
        JOIN users u ON u.id = wp.user_id
        JOIN shifts sh ON sh.id = a.shift_id
        JOIN work_categories wc ON wc.id = sh.category_id
        JOIN business_profiles bp ON bp.id = sh.business_profile_id
        LEFT JOIN attendance_records att ON att.assignment_id = a.id
        LEFT JOIN ratings r ON r.assignment_id = a.id AND r.direction = 'business_to_worker'
        WHERE wp.user_id = $1
          AND a.status IN ('checked_out', 'approved')
        ORDER BY 1 DESC
        """,
        user_id,
    )
    return [_work_item(row) for row in rows]


async def _business_work(conn, user_id: UUID) -> list[CompletedWorkItem]:
    rows = await conn.fetch(
        """
        SELECT COALESCE(sh.completed_at, att.checked_out_at, att.approved_at, a.updated_at) AS at,
               sh.job_title, wc.name AS category, sh.shift_type,
               bp.business_name, u.full_name AS worker_name,
               a.hourly_rate_minor,
               att.approved_minutes, att.recorded_minutes,
               r.stars, r.review,
               (
                   SELECT SUM(e.amount_minor) FROM earning_ledger_entries e
                   WHERE e.assignment_id = a.id AND e.entry_type = 'shift_earning'
               ) AS earned_minor
        FROM business_profiles bp
        JOIN shifts sh ON sh.business_profile_id = bp.id
        JOIN work_categories wc ON wc.id = sh.category_id
        JOIN shift_assignments a ON a.shift_id = sh.id AND a.status IN ('checked_out', 'approved')
        JOIN worker_profiles wp ON wp.id = a.worker_profile_id
        JOIN users u ON u.id = wp.user_id
        LEFT JOIN attendance_records att ON att.assignment_id = a.id
        LEFT JOIN ratings r ON r.assignment_id = a.id AND r.direction = 'business_to_worker'
        WHERE bp.user_id = $1
        ORDER BY 1 DESC
        """,
        user_id,
    )
    return [_work_item(row) for row in rows]


def _work_item(row) -> CompletedWorkItem:
    minutes = row["approved_minutes"] if row["approved_minutes"] is not None else row["recorded_minutes"]
    return CompletedWorkItem(
        at=row["at"],
        job_title=row["job_title"],
        category=row["category"] or "",
        shift_type=row["shift_type"],
        business_name=row["business_name"] or "",
        worker_name=row["worker_name"] or "",
        earned_minor=_rupees_row(row["earned_minor"]),
        hourly_rate_minor=int(row["hourly_rate_minor"]),
        stars=row["stars"],
        review=(row["review"] or "").strip(),
        minutes=minutes,
    )
