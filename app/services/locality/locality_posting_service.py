"""Block shift and Live Work posts until enough workers are registered nearby."""

from __future__ import annotations

import asyncpg

from uuid import UUID

from app.config.settings import load_settings
from app.db.pool import get_pool
from app.exceptions.api_errors import conflict
from app.repositories.locality import locality_repository
from app.schemas.admin.admin_schemas import AdminLocalityPosting
from app.schemas.locality_schemas import LocalityPostingGate
from app.security.authenticated_user import AuthenticatedUser
from app.services.profiles.profile_lookup import require_postable_business
from app.utils.geo import bounding_box_deltas

CODE_LOCAL_WORKERS_REQUIRED = "local_workers_required"


def blocked_message(required: int, radius_km: float) -> str:
    radius = f"{radius_km:g}"
    if required == 1:
        return (
            "In your locality, a worker has to register first. "
            f"Once a worker is available within {radius} km, you can post a shift or Live Work."
        )
    return (
        f"In your locality, {required} workers have to register first. "
        f"Once {required} workers are available within {radius} km, "
        "you can post a shift or Live Work."
    )


def missing_location_message(radius_km: float) -> str:
    return (
        "Add your work location first. "
        f"We look for registered workers within {radius_km:g} km of that place before you can post."
    )


async def rule(conn: asyncpg.Connection) -> tuple[int, float, str]:
    """→ (minimum workers, radius km, source)."""
    row = await locality_repository.get_settings(conn)
    if row is None:
        settings = load_settings()
        return settings.locality_min_registered_workers, settings.locality_radius_km, "default"
    return int(row["min_registered_workers"]), float(row["radius_km"]), "admin"


async def effective_settings() -> AdminLocalityPosting:
    async with get_pool().acquire() as conn:
        minimum, radius, source = await rule(conn)
    return AdminLocalityPosting(
        min_registered_workers=minimum,
        radius_km=radius,
        source="admin" if source == "admin" else "default",
    )


async def evaluate(
    conn: asyncpg.Connection, latitude: float | None, longitude: float | None
) -> LocalityPostingGate:
    required, radius, _source = await rule(conn)
    if required <= 0:
        return LocalityPostingGate(
            allowed=True,
            registered_workers=0,
            required_workers=0,
            radius_km=radius,
        )
    if latitude is None or longitude is None:
        return LocalityPostingGate(
            allowed=False,
            registered_workers=0,
            required_workers=required,
            radius_km=radius,
            message=missing_location_message(radius),
        )
    lat_delta, lng_delta = bounding_box_deltas(latitude, radius)
    found = await locality_repository.count_registered_near(
        conn,
        latitude=latitude,
        longitude=longitude,
        radius_km=radius,
        lat_delta=lat_delta,
        lng_delta=lng_delta,
    )
    allowed = found >= required
    return LocalityPostingGate(
        allowed=allowed,
        registered_workers=found,
        required_workers=required,
        radius_km=radius,
        message=None if allowed else blocked_message(required, radius),
    )


async def gate_for_business(
    user: AuthenticatedUser,
    *,
    latitude: float | None,
    longitude: float | None,
    business_profile_id: UUID | None,
) -> LocalityPostingGate:
    async with get_pool().acquire() as conn:
        business = await require_postable_business(conn, user.user_id, business_profile_id)
        lat = latitude if latitude is not None else business["latitude"]
        lng = longitude if longitude is not None else business["longitude"]
        return await evaluate(
            conn,
            None if lat is None else float(lat),
            None if lng is None else float(lng),
        )


async def require_workers_nearby(
    conn: asyncpg.Connection, latitude: float | None, longitude: float | None
) -> None:
    gate = await evaluate(conn, latitude, longitude)
    if gate.allowed:
        return
    raise conflict(
        CODE_LOCAL_WORKERS_REQUIRED,
        gate.message or blocked_message(gate.required_workers, gate.radius_km),
        {
            "registered_workers": gate.registered_workers,
            "required_workers": gate.required_workers,
            "radius_km": gate.radius_km,
        },
    )
