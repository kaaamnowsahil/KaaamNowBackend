"""Business side of shifts: create, edit draft, publish, cancel, dashboard, live search."""

from __future__ import annotations

from datetime import datetime, timedelta
from typing import Any
from uuid import UUID

import asyncpg

from app.config.settings import load_settings
from app.constants.application.application_constants import ROLE_BUSINESS
from app.constants.notifications.notification_route_strings import (
    KIND_SHIFT_CANCELLED,
    KIND_SHIFT_NEARBY,
)
from app.constants.shifts.shift_route_strings import (
    APP_REJECTED,
    ASG_BOOKED_STATUSES,
    ASG_CHECKED_IN,
    CHECK_IN_CODE_LENGTH,
    DASHBOARD_GROUP_COMPLETED,
    DASHBOARD_GROUP_EXPIRED,
    DASHBOARD_GROUPS,
    DASHBOARD_NEXT_SCHEDULED_LIMIT,
    MSG_CONVERT_NOT_ALLOWED,
    MSG_RETRY_NOT_ALLOWED,
    MSG_SHIFT_CANCELLATION_CUTOFF,
    MSG_SHIFT_LOCATION_REQUIRED,
    MSG_SHIFT_NOT_CANCELLABLE,
    MSG_SHIFT_NOT_DRAFT,
    MSG_SHIFT_NOT_FOUND,
    PRICING_HOURLY,
    PRICING_TASK,
    SCHEDULED_NOTIFY_BATCH_SIZE,
    SHIFT_AWAITING_PAYMENT,
    SHIFT_CANCELLABLE_STATUSES,
    SHIFT_CANCELLED,
    SHIFT_DRAFT,
    SHIFT_EXPIRED,
    SHIFT_GROUPS,
    SHIFT_LIVE,
    SHIFT_OPEN,
    SHIFT_SCHEDULED,
    SHIFT_SEARCHING,
)
from app.db.pool import get_pool
from app.exceptions.api_errors import ApiError, bad_request, conflict, not_found
from app.pagination import clamp_page_limit
from app.repositories.profiles import profile_repository
from app.repositories.shifts import (
    application_repository,
    assignment_repository,
    dispatch_repository,
    shift_repository,
)
from app.schemas.shifts.shift_schemas import (
    MSG_HOURLY_RATE_REQUIRED,
    MSG_TASK_PRICE_REQUIRED,
    BusinessShiftItem,
    ConvertToScheduledRequest,
    DashboardGroup,
    DashboardResponse,
    DashboardShift,
    DashboardSummary,
    LiveSearchStatus,
    ShiftBulkCreate,
    ShiftBulkItem,
    ShiftBulkPublish,
    ShiftBulkResponse,
    ShiftCancelPreview,
    ShiftCancelRequest,
    ShiftCostEstimate,
    ShiftCreate,
    ShiftEstimateRequest,
    ShiftGroupCount,
    ShiftPage,
    ShiftPatch,
    ShiftResponse,
)
from app.security.authenticated_user import AuthenticatedUser
from app.services.billing import invoice_service
from app.services.cancellations import cancellation_service
from app.services.cancellations.cancellation_rules import (
    EVENT_CANCEL,
    PARTY_BUSINESS,
    SeatQuote,
)
from app.services.catalog import catalog_service
from app.services.live_work import live_work_hooks
from app.services.locality.locality_posting_service import require_workers_nearby
from app.services.notifications.notification_service import notify_many
from app.services.profiles.profile_lookup import (
    business_scope,
    ensure_postable,
    require_postable_business,
)
from app.services.promos import promo_service
from app.services.promos.promo_rules import BOOKING_SHIFT, Promo
from app.services.shifts import live_dispatch_service
from app.services.shifts.domain.shift_mappers import (
    live_search_state,
    shift_response,
)
from app.services.shifts.domain.shift_rules import (
    dashboard_group,
    estimate_cost,
    is_late_cancellation,
    is_task,
    paid_minutes,
    resolve_window,
    seat_pay_minor,
    task_window_end,
    validate_window,
)
from app.services.users import terms_service
from app.utils.clock import minutes_between, utc_now
from app.utils.geo import bounding_box_deltas
from app.utils.money import FeeRates
from app.utils.references import new_numeric_code

# --- helpers ---------------------------------------------------------------------------


async def _estimate_for(
    conn: asyncpg.Connection,
    row: asyncpg.Record,
    default_rates: FeeRates | None = None,
) -> ShiftCostEstimate:
    rates = catalog_service.shift_rates(row, default_rates)
    if rates is None:
        rates = await catalog_service.active_rates(conn)
    task = is_task(row)
    return estimate_cost(
        hourly_rate_minor=row["hourly_rate_minor"],
        workers_required=row["workers_required"],
        minutes_per_worker=(
            0 if task else paid_minutes(row["starts_at"], row["ends_at"], row["break_minutes"])
        ),
        rates=rates,
        currency=row["currency"],
        promo=await promo_service.preview_promo(conn, row),
        pricing_mode=row["pricing_mode"],
        task_price_minor=row["task_price_minor"],
    )


async def _load_owned(
    conn: asyncpg.Connection, scope: list[UUID], shift_id: UUID
) -> asyncpg.Record:
    row = await shift_repository.get_business_shift(conn, shift_id, scope)
    if row is None:
        raise not_found("shift_not_found", MSG_SHIFT_NOT_FOUND)
    return row


async def _lock_owned(
    conn: asyncpg.Connection, scope: list[UUID], shift_id: UUID
) -> asyncpg.Record:
    row = await shift_repository.lock_shift(conn, shift_id)
    if row is None or row["business_profile_id"] not in scope:
        raise not_found("shift_not_found", MSG_SHIFT_NOT_FOUND)
    return row


async def build_shift_response(
    conn: asyncpg.Connection, scope: list[UUID], shift_id: UUID
) -> ShiftResponse:
    row = await _load_owned(conn, scope, shift_id)
    return shift_response(row, await _estimate_for(conn, row), utc_now())


def _merged_values(
    base: dict[str, Any], body: ShiftCreate | ShiftPatch | ShiftBulkItem, business: asyncpg.Record
) -> dict[str, Any]:
    patch = body.model_dump(exclude_unset=True)
    values = dict(base)
    for key in (
        "job_title",
        "responsibilities",
        "requirements",
        "workers_required",
        "pricing_mode",
        "hourly_rate_minor",
        "task_price_minor",
        "break_minutes",
        "workplace_name",
        "address_text",
        "latitude",
        "longitude",
        "arrival_instructions",
        "site_contact_name",
        "cancellation_cutoff_hours",
    ):
        if key in patch and patch[key] is not None:
            values[key] = patch[key]
    if not values.get("address_text"):
        values["address_text"] = business["address_text"] or business["locality"]
    if values.get("latitude") is None:
        values["latitude"], values["longitude"] = business["latitude"], business["longitude"]
    if not values.get("workplace_name"):
        values["workplace_name"] = business["business_name"]
    return _normalise_pricing(values)


def _normalise_pricing(values: dict[str, Any]) -> dict[str, Any]:
    """Task pricing: fixed price, no hourly rate or break. Hourly: a rate, no task price."""
    if values.get("pricing_mode") == PRICING_TASK:
        if not values.get("task_price_minor"):
            raise bad_request("task_price_required", MSG_TASK_PRICE_REQUIRED)
        values["hourly_rate_minor"] = 0
        values["break_minutes"] = 0
    else:
        values["pricing_mode"] = PRICING_HOURLY
        values["task_price_minor"] = None
        if not values.get("hourly_rate_minor"):
            raise bad_request("hourly_rate_required", MSG_HOURLY_RATE_REQUIRED)
    return values


async def _notify_nearby_scheduled(conn: asyncpg.Connection, shift: asyncpg.Record) -> None:
    settings = load_settings()
    radius = (await catalog_service.search_radii(conn)).scheduled_notify_km
    lat_delta, lng_delta = bounding_box_deltas(shift["latitude"], radius)
    business = await profile_repository.get_business_profile(conn, shift["business_profile_id"])
    user_ids = await dispatch_repository.list_workers_near_scheduled(
        conn,
        shift=shift,
        radius_km=radius,
        require_verified=settings.require_verified_workers,
        lat_delta=lat_delta,
        lng_delta=lng_delta,
        business_user_id=business["user_id"],
        limit=SCHEDULED_NOTIFY_BATCH_SIZE,
    )
    await notify_many(
        conn,
        user_ids,
        KIND_SHIFT_NEARBY,
        f"New shift near you: {shift['job_title']}",
        f"{business['business_name']} · apply now",
        {"shift_id": shift["id"]},
    )


async def _require_local_workers(conn: asyncpg.Connection, shift: asyncpg.Record) -> None:
    latitude, longitude = shift["latitude"], shift["longitude"]
    if latitude is None or longitude is None:
        business = await profile_repository.get_business_profile(
            conn, shift["business_profile_id"]
        )
        if business is not None:
            latitude, longitude = business["latitude"], business["longitude"]
    await require_workers_nearby(
        conn,
        None if latitude is None else float(latitude),
        None if longitude is None else float(longitude),
    )


async def _publish_locked(
    conn: asyncpg.Connection, shift: asyncpg.Record, actor: AuthenticatedUser, now: datetime
) -> None:
    settings = load_settings()
    if shift["status"] != SHIFT_DRAFT:
        raise conflict("shift_not_draft", MSG_SHIFT_NOT_DRAFT)
    await _require_local_workers(conn, shift)
    await terms_service.require_accepted(conn, actor.user_id, ROLE_BUSINESS)
    await promo_service.reserve_for_shift(conn, shift, actor.user_id, now)
    starts_at, ends_at = shift["starts_at"], shift["ends_at"]
    if shift["shift_type"] == SHIFT_LIVE:
        duration = ends_at - starts_at
        starts_at, ends_at = now, now + duration
        await shift_repository.set_window(conn, shift["id"], starts_at=starts_at, ends_at=ends_at)
    validate_window(
        shift_type=shift["shift_type"],
        starts_at=starts_at,
        ends_at=ends_at,
        break_minutes=shift["break_minutes"],
        now=now,
        min_lead_hours=settings.scheduled_min_lead_hours,
    )
    policy = await catalog_service.require_active_fee_policy(conn)
    if shift["shift_type"] == SHIFT_LIVE:
        radii = await catalog_service.search_radii(conn)
        await shift_repository.publish_live(
            conn,
            shift["id"],
            now=now,
            fee_policy_version=policy["version"],
            rates=catalog_service.policy_rates(policy),
            radius_km=radii.live_initial_km,
            max_radius_km=radii.live_max_km,
            expires_at=now + timedelta(seconds=settings.live_search_timeout_seconds),
        )
        await shift_repository.record_history(
            conn, shift["id"], SHIFT_DRAFT, SHIFT_SEARCHING, actor.user_id, "published"
        )
        await live_dispatch_service.dispatch_round(
            conn, await shift_repository.lock_shift(conn, shift["id"]), now
        )
    else:
        rates = catalog_service.policy_rates(policy)
        await shift_repository.publish_scheduled(
            conn,
            shift["id"],
            now=now,
            fee_policy_version=policy["version"],
            rates=rates,
        )
        await shift_repository.record_history(
            conn, shift["id"], SHIFT_DRAFT, SHIFT_AWAITING_PAYMENT, actor.user_id, "published"
        )
        await invoice_service.create_deposit_invoice(
            conn, await shift_repository.lock_shift(conn, shift["id"]), rates, now
        )


async def activate_paid_shift(conn: asyncpg.Connection, shift_id: UUID, now: datetime) -> None:
    """Deposit paid: the shift opens for booking and nearby workers are notified."""
    shift = await shift_repository.lock_shift(conn, shift_id)
    if shift is None or shift["status"] != SHIFT_AWAITING_PAYMENT:
        return
    await shift_repository.set_status(
        conn,
        shift_id,
        from_status=SHIFT_AWAITING_PAYMENT,
        to_status=SHIFT_OPEN,
        now=now,
        reason="deposit_paid",
    )
    await _notify_nearby_scheduled(conn, await shift_repository.lock_shift(conn, shift_id))


# --- public API ------------------------------------------------------------------------


async def estimate(user: AuthenticatedUser, body: ShiftEstimateRequest) -> ShiftCostEstimate:
    now = utc_now()
    task = body.pricing_mode == PRICING_TASK
    if task:
        minutes = 0
    else:
        starts_at, ends_at = resolve_window(
            shift_type=SHIFT_LIVE,
            starts_at=body.starts_at,
            ends_at=body.ends_at,
            duration_minutes=body.duration_minutes,
            now=now,
        )
        minutes = paid_minutes(starts_at, ends_at, body.break_minutes)
    hourly_rate = 0 if task else body.hourly_rate_minor or 0
    pay_per_worker = seat_pay_minor(
        pricing_mode=body.pricing_mode,
        hourly_rate_minor=hourly_rate,
        task_price_minor=body.task_price_minor,
        minutes=minutes,
    )
    async with get_pool().acquire() as conn:
        policy = await catalog_service.require_active_fee_policy(conn)
        promo = None
        if body.promo_code:
            promo = Promo.from_row(
                await promo_service.usable(
                    conn,
                    body.promo_code,
                    role=ROLE_BUSINESS,
                    user_id=user.user_id,
                    now=now,
                    booking_type=BOOKING_SHIFT,
                    amount_minor=pay_per_worker * body.workers_required,
                )
            )
    return estimate_cost(
        hourly_rate_minor=hourly_rate,
        workers_required=body.workers_required,
        minutes_per_worker=minutes,
        rates=catalog_service.policy_rates(policy),
        currency=load_settings().default_currency,
        promo=promo,
        pricing_mode=body.pricing_mode,
        task_price_minor=body.task_price_minor if task else None,
    )


async def _insert_shift(
    conn: asyncpg.Connection,
    business: asyncpg.Record,
    body: ShiftCreate | ShiftBulkItem,
    shift_type: str,
    now: datetime,
) -> UUID:
    settings = load_settings()
    task = body.pricing_mode == PRICING_TASK
    starts_at, ends_at = resolve_window(
        shift_type=shift_type,
        starts_at=body.starts_at,
        ends_at=None if task else body.ends_at,
        duration_minutes=settings.task_window_minutes if task else body.duration_minutes,
        now=now,
    )
    base = {
        "category_id": await catalog_service.resolve_category_id(conn, body.category_slug),
        "responsibilities": "",
        "requirements": "",
        "break_minutes": 0,
        "workplace_name": "",
        "address_text": "",
        "latitude": None,
        "longitude": None,
        "arrival_instructions": "",
        "site_contact_name": "",
        "cancellation_cutoff_hours": settings.default_cancellation_cutoff_hours,
        "starts_at": starts_at,
        "ends_at": ends_at,
    }
    values = _merged_values(base, body, business)
    if values["latitude"] is None or values["longitude"] is None or not values["address_text"]:
        raise bad_request("shift_location_required", MSG_SHIFT_LOCATION_REQUIRED)
    validate_window(
        shift_type=shift_type,
        starts_at=starts_at,
        ends_at=ends_at,
        break_minutes=values["break_minutes"],
        now=now,
        min_lead_hours=settings.scheduled_min_lead_hours,
    )
    return await shift_repository.insert_shift(
        conn,
        business_profile_id=business["id"],
        shift_type=shift_type,
        currency=settings.default_currency,
        check_in_code=new_numeric_code(CHECK_IN_CODE_LENGTH),
        values=values,
    )


def _with_index(exc: ApiError, index: int, shift_id: UUID | None = None) -> ApiError:
    details = {"index": index}
    if shift_id is not None:
        details["shift_id"] = str(shift_id)
    if isinstance(exc.details, dict):
        details = {**exc.details, **details}
    return ApiError(exc.status_code, exc.code, exc.message, details)


async def create_shift(user: AuthenticatedUser, body: ShiftCreate) -> ShiftResponse:
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            business = await require_postable_business(conn, user.user_id, body.business_profile_id)
            shift_id = await _insert_shift(conn, business, body, body.shift_type, now)
            if body.promo_code:
                await promo_service.attach_business_code(
                    conn,
                    await shift_repository.lock_shift(conn, shift_id),
                    body.promo_code,
                    user.user_id,
                )
            if body.publish:
                await _publish_locked(
                    conn, await shift_repository.lock_shift(conn, shift_id), user, now
                )
            return await build_shift_response(conn, [business["id"]], shift_id)


async def create_shifts_bulk(user: AuthenticatedUser, body: ShiftBulkCreate) -> ShiftBulkResponse:
    """One transaction: a failing date rolls back every shift; error details carry its index."""
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            business = await require_postable_business(conn, user.user_id, body.business_profile_id)
            shift_ids: list[UUID] = []
            for index, item in enumerate(body.shifts):
                try:
                    shift_id = await _insert_shift(conn, business, item, SHIFT_SCHEDULED, now)
                    if body.promo_code:
                        await promo_service.attach_business_code(
                            conn,
                            await shift_repository.lock_shift(conn, shift_id),
                            body.promo_code,
                            user.user_id,
                        )
                    if body.publish:
                        await _publish_locked(
                            conn, await shift_repository.lock_shift(conn, shift_id), user, now
                        )
                except ApiError as exc:
                    raise _with_index(exc, index) from exc
                shift_ids.append(shift_id)
            scope = [business["id"]]
            return ShiftBulkResponse(
                items=[await build_shift_response(conn, scope, sid) for sid in shift_ids]
            )


async def publish_shifts_bulk(user: AuthenticatedUser, body: ShiftBulkPublish) -> ShiftBulkResponse:
    """Post saved drafts by id in one transaction: all go live, or none do."""
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            scope = await business_scope(conn, user.user_id)
            checked_businesses: set[UUID] = set()
            for index, shift_id in enumerate(body.shift_ids):
                try:
                    shift = await _lock_owned(conn, scope, shift_id)
                    if shift["business_profile_id"] not in checked_businesses:
                        ensure_postable(
                            await profile_repository.get_business_profile(
                                conn, shift["business_profile_id"]
                            )
                        )
                        checked_businesses.add(shift["business_profile_id"])
                    await _publish_locked(conn, shift, user, now)
                except ApiError as exc:
                    raise _with_index(exc, index, shift_id) from exc
            return ShiftBulkResponse(
                items=[await build_shift_response(conn, scope, sid) for sid in body.shift_ids]
            )


async def update_draft(user: AuthenticatedUser, shift_id: UUID, body: ShiftPatch) -> ShiftResponse:
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            scope = await business_scope(conn, user.user_id)
            shift = await _lock_owned(conn, scope, shift_id)
            if shift["status"] != SHIFT_DRAFT:
                raise conflict("shift_not_draft", MSG_SHIFT_NOT_DRAFT)
            business = await profile_repository.get_business_profile(
                conn, shift["business_profile_id"]
            )
            values = _merged_values({k: shift[k] for k in shift.keys()}, body, business)
            if body.category_slug:
                values["category_id"] = await catalog_service.resolve_category_id(
                    conn, body.category_slug
                )
            if values["pricing_mode"] == PRICING_TASK:
                values["starts_at"] = body.starts_at or shift["starts_at"]
                values["ends_at"] = task_window_end(values["starts_at"])
            elif body.starts_at or body.ends_at or body.duration_minutes:
                duration = body.duration_minutes or minutes_between(
                    shift["starts_at"], shift["ends_at"]
                )
                values["starts_at"], values["ends_at"] = resolve_window(
                    shift_type=shift["shift_type"],
                    starts_at=body.starts_at or shift["starts_at"],
                    ends_at=body.ends_at,
                    duration_minutes=duration,
                    now=now,
                )
            if shift["shift_type"] == SHIFT_SCHEDULED:
                validate_window(
                    shift_type=shift["shift_type"],
                    starts_at=values["starts_at"],
                    ends_at=values["ends_at"],
                    break_minutes=values["break_minutes"],
                    now=now,
                    min_lead_hours=load_settings().scheduled_min_lead_hours,
                )
            await shift_repository.update_draft_shift(conn, shift_id, values)
            return await build_shift_response(conn, scope, shift_id)


async def publish(user: AuthenticatedUser, shift_id: UUID) -> ShiftResponse:
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            scope = await business_scope(conn, user.user_id)
            shift = await _lock_owned(conn, scope, shift_id)
            ensure_postable(
                await profile_repository.get_business_profile(conn, shift["business_profile_id"])
            )
            await _publish_locked(conn, shift, user, now)
            return await build_shift_response(conn, scope, shift_id)


async def _booked_seat_quotes(
    conn: asyncpg.Connection, shift: asyncpg.Record, now: datetime
) -> list[tuple[asyncpg.Record, SeatQuote]]:
    return [
        (
            seat,
            await cancellation_service.quote_assignment(
                conn,
                shift,
                seat["hourly_rate_minor"],
                party=PARTY_BUSINESS,
                event=EVENT_CANCEL,
                now=now,
            ),
        )
        for seat in await assignment_repository.list_shift_assignments(conn, shift["id"])
        if seat["status"] in ASG_BOOKED_STATUSES
    ]


async def cancel_preview(user: AuthenticatedUser, shift_id: UUID) -> ShiftCancelPreview:
    now = utc_now()
    async with get_pool().acquire() as conn:
        scope = await business_scope(conn, user.user_id)
        shift = await shift_repository.get_business_shift(conn, shift_id, scope)
        if shift is None:
            raise not_found("shift_not_found", MSG_SHIFT_NOT_FOUND)
        if shift["status"] not in SHIFT_CANCELLABLE_STATUSES:
            raise conflict("shift_not_cancellable", MSG_SHIFT_NOT_CANCELLABLE)
        seats = (
            []
            if shift["shift_type"] == SHIFT_LIVE
            else [quote for _, quote in await _booked_seat_quotes(conn, shift, now)]
        )
        refundable = await cancellation_service.deposit_refundable(conn, shift_id)
    return ShiftCancelPreview(
        shift_id=shift_id,
        booked_workers=len(seats),
        fee_minor=sum(q.fee_minor for q in seats),
        worker_compensation_minor=sum(q.worker_compensation_minor for q in seats),
        business_refund_minor=max(refundable - sum(q.business_retained_minor for q in seats), 0),
        currency=shift["currency"],
        seats=[
            cancellation_service.quote_view(q, shift["currency"], seat_reopens=False) for q in seats
        ],
    )


async def cancel(
    user: AuthenticatedUser, shift_id: UUID, body: ShiftCancelRequest
) -> ShiftResponse:
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            scope = await business_scope(conn, user.user_id)
            shift = await _lock_owned(conn, scope, shift_id)
            await live_work_hooks.reject_generic_action(conn, shift_id)
            if shift["status"] not in SHIFT_CANCELLABLE_STATUSES:
                raise conflict("shift_not_cancellable", MSG_SHIFT_NOT_CANCELLABLE)
            if await assignment_repository.count_in(conn, shift_id, [ASG_CHECKED_IN]):
                raise conflict("shift_not_cancellable", MSG_SHIFT_NOT_CANCELLABLE)
            if shift["shift_type"] == SHIFT_LIVE:
                late = is_late_cancellation(
                    shift["starts_at"], shift["cancellation_cutoff_hours"], now
                )
                if late:
                    raise conflict(
                        "shift_cancellation_cutoff",
                        MSG_SHIFT_CANCELLATION_CUTOFF.format(
                            hours=shift["cancellation_cutoff_hours"]
                        ),
                    )
                seats = []
            else:
                seats = await _booked_seat_quotes(conn, shift, now)
                late = any(quote.fee_minor for _, quote in seats)
            worker_ids = await assignment_repository.cancel_shift_assignments(
                conn,
                shift_id,
                now=now,
                actor_user_id=user.user_id,
                reason=body.reason or "shift_cancelled",
                late=late,
            )
            worker_ids += await dispatch_repository.withdraw_open_offers(conn, shift_id)
            worker_ids += await application_repository.close_open_applications(
                conn, shift_id, status=APP_REJECTED, now=now
            )
            for seat, quote in seats:
                await cancellation_service.apply_seat(
                    conn,
                    shift=shift,
                    assignment_id=seat["id"],
                    worker_profile_id=seat["worker_profile_id"],
                    worker_user_id=seat["worker_user_id"],
                    quote=quote,
                    actor_user_id=user.user_id,
                    now=now,
                )
            await shift_repository.cancel_shift(conn, shift_id, now=now, reason=body.reason)
            await invoice_service.settle_cancelled_deposit(conn, shift_id)
            await shift_repository.record_history(
                conn, shift_id, shift["status"], SHIFT_CANCELLED, user.user_id, body.reason
            )
            user_ids = await assignment_repository.user_ids_for_worker_profiles(
                conn, list(set(worker_ids))
            )
            await notify_many(
                conn,
                user_ids,
                KIND_SHIFT_CANCELLED,
                f"Shift cancelled: {shift['job_title']}",
                body.reason,
                {"shift_id": shift_id},
                audience="worker",
            )
            return await build_shift_response(conn, scope, shift_id)


async def convert_to_scheduled(
    user: AuthenticatedUser, shift_id: UUID, body: ConvertToScheduledRequest
) -> ShiftResponse:
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            scope = await business_scope(conn, user.user_id)
            shift = await _lock_owned(conn, scope, shift_id)
            await live_work_hooks.reject_generic_action(conn, shift_id)
            seats = await shift_repository.count_seats(conn, shift_id)
            allowed = shift["shift_type"] == SHIFT_LIVE and (
                shift["status"] == SHIFT_EXPIRED
                or (shift["status"] == SHIFT_SEARCHING and seats == 0)
            )
            if not allowed:
                raise conflict("convert_not_allowed", MSG_CONVERT_NOT_ALLOWED)
            starts_at, ends_at = resolve_window(
                shift_type=SHIFT_SCHEDULED,
                starts_at=body.starts_at,
                ends_at=body.ends_at,
                duration_minutes=body.duration_minutes
                or minutes_between(shift["starts_at"], shift["ends_at"]),
                now=now,
            )
            validate_window(
                shift_type=SHIFT_SCHEDULED,
                starts_at=starts_at,
                ends_at=ends_at,
                break_minutes=shift["break_minutes"],
                now=now,
                min_lead_hours=load_settings().scheduled_min_lead_hours,
            )
            await dispatch_repository.withdraw_open_offers(conn, shift_id)
            await shift_repository.convert_to_scheduled(
                conn, shift_id, starts_at=starts_at, ends_at=ends_at, now=now
            )
            await shift_repository.record_history(
                conn, shift_id, shift["status"], SHIFT_OPEN, user.user_id, "converted_to_scheduled"
            )
            await _notify_nearby_scheduled(conn, await shift_repository.lock_shift(conn, shift_id))
            return await build_shift_response(conn, scope, shift_id)


async def retry_live(user: AuthenticatedUser, shift_id: UUID) -> ShiftResponse:
    settings = load_settings()
    now = utc_now()
    async with get_pool().acquire() as conn:
        async with conn.transaction():
            scope = await business_scope(conn, user.user_id)
            shift = await _lock_owned(conn, scope, shift_id)
            await live_work_hooks.reject_generic_action(conn, shift_id)
            if shift["shift_type"] != SHIFT_LIVE or shift["status"] != SHIFT_EXPIRED:
                raise conflict("retry_not_allowed", MSG_RETRY_NOT_ALLOWED)
            duration = shift["ends_at"] - shift["starts_at"]
            await shift_repository.set_window(conn, shift_id, starts_at=now, ends_at=now + duration)
            await dispatch_repository.delete_unanswered(conn, shift_id)
            radii = await catalog_service.search_radii(conn)
            await shift_repository.publish_live(
                conn,
                shift_id,
                now=now,
                fee_policy_version=shift["fee_policy_version"],
                rates=catalog_service.shift_rates(shift)
                or await catalog_service.active_rates(conn),
                radius_km=radii.live_initial_km,
                max_radius_km=radii.live_max_km,
                expires_at=now + timedelta(seconds=settings.live_search_timeout_seconds),
            )
            await shift_repository.record_history(
                conn, shift_id, SHIFT_EXPIRED, SHIFT_SEARCHING, user.user_id, "retry_live"
            )
            await live_dispatch_service.dispatch_round(
                conn, await shift_repository.lock_shift(conn, shift_id), now
            )
            return await build_shift_response(conn, scope, shift_id)


async def get_shift(user: AuthenticatedUser, shift_id: UUID) -> ShiftResponse:
    async with get_pool().acquire() as conn:
        scope = await business_scope(conn, user.user_id)
        return await build_shift_response(conn, scope, shift_id)


async def list_shifts(
    user: AuthenticatedUser,
    *,
    shift_type: str | None,
    statuses: list[str] | None,
    limit: int | None,
    offset: int,
    business_profile_id: UUID | None = None,
    group: str | None = None,
) -> ShiftPage:
    page_limit = clamp_page_limit(limit)
    now = utc_now()
    async with get_pool().acquire() as conn:
        scope = await business_scope(conn, user.user_id, business_profile_id)
        rows = await shift_repository.list_business_shifts(
            conn,
            scope,
            shift_type=shift_type,
            statuses=statuses or None,
            group=group,
            now=now,
            limit=page_limit,
            offset=offset,
        )
        counts = await shift_repository.count_business_shift_groups(
            conn, scope, shift_type=shift_type, now=now
        )
        default_rates = None
        if any(row["fee_percentage"] is None for row in rows):
            default_rates = await catalog_service.active_rates(conn)
        items = []
        for row in rows:
            estimate = await _estimate_for(conn, row, default_rates)
            items.append(
                BusinessShiftItem.model_validate(
                    {
                        **dict(row),
                        "estimate": estimate,
                        "group": row["shift_group"],
                    }
                )
            )
    return ShiftPage(
        items=items,
        group_counts=[
            ShiftGroupCount(key=key, title=title, count=counts.get(key, 0))  # type: ignore[arg-type]
            for key, title in SHIFT_GROUPS
        ],
        limit=page_limit,
        offset=offset,
    )


async def dashboard(
    user: AuthenticatedUser, tab: str, business_profile_id: UUID | None = None
) -> DashboardResponse:
    now = utc_now()
    async with get_pool().acquire() as conn:
        scope = await business_scope(conn, user.user_id, business_profile_id)
        summary = await shift_repository.dashboard_summary(conn, scope)
        if tab == SHIFT_SCHEDULED:
            rows = await shift_repository.list_next_scheduled_shifts(
                conn, scope, now, DASHBOARD_NEXT_SCHEDULED_LIMIT
            )
        else:
            rows = await shift_repository.list_dashboard_shifts(conn, scope, tab, now)
        default_rates = None
        if any(row["fee_percentage"] is None for row in rows):
            default_rates = await catalog_service.active_rates(conn)
        rows_with_estimates = [(row, await _estimate_for(conn, row, default_rates)) for row in rows]
    buckets: dict[str, list[DashboardShift]] = {key: [] for key, _ in DASHBOARD_GROUPS}
    for row, estimate in rows_with_estimates:  # ordered by starts_at ascending
        group = dashboard_group(row["status"], row["ends_at"], now)
        buckets[group].append(
            DashboardShift.model_validate(
                {
                    **dict(row),
                    "estimate": estimate,
                    "dashboard_group": group,
                }
            )
        )
    for key in (DASHBOARD_GROUP_COMPLETED, DASHBOARD_GROUP_EXPIRED):
        buckets[key].reverse()
    groups = [
        DashboardGroup(key=key, title=title, shifts=buckets[key])  # type: ignore[arg-type]
        for key, title in DASHBOARD_GROUPS
    ]
    return DashboardResponse(
        tab=tab,  # type: ignore[arg-type]
        summary=DashboardSummary.model_validate(dict(summary)),
        groups=groups,
        shifts=[shift for group in groups for shift in group.shifts],
    )


async def live_search_status(user: AuthenticatedUser, shift_id: UUID) -> LiveSearchStatus:
    settings = load_settings()
    now = utc_now()
    async with get_pool().acquire() as conn:
        scope = await business_scope(conn, user.user_id)
        row = await _load_owned(conn, scope, shift_id)
        radius = (
            row["max_search_radius_km"] or (await catalog_service.search_radii(conn)).live_max_km
        )
        lat_delta, lng_delta = bounding_box_deltas(row["latitude"], radius)
        nearby = await shift_repository.count_active_workers_near(
            conn,
            latitude=row["latitude"],
            longitude=row["longitude"],
            radius_km=radius,
            require_verified=settings.require_verified_workers,
            fresh_since=now - timedelta(seconds=settings.location_freshness_seconds),
            lat_delta=lat_delta,
            lng_delta=lng_delta,
        )
        notified = await dispatch_repository.count_dispatches(conn, shift_id)
        booked = await assignment_repository.count_in(
            conn, shift_id, [*ASG_BOOKED_STATUSES, ASG_CHECKED_IN]
        )
    is_live = row["shift_type"] == SHIFT_LIVE
    return LiveSearchStatus(
        shift_id=shift_id,
        status=row["status"],
        workers_required=row["workers_required"],
        accepted_count=booked,
        notified_count=notified,
        active_workers_nearby=nearby,
        live_search=live_search_state(row, now),
        can_convert_to_scheduled=is_live
        and (row["status"] == SHIFT_EXPIRED or (row["status"] == SHIFT_SEARCHING and booked == 0)),
        can_retry=is_live and row["status"] == SHIFT_EXPIRED,
    )
