"""Registered workers near a workplace, and the admin posting rule."""

from __future__ import annotations

import asyncpg

from app.repositories.locality.locality_queries import (
    COUNT_REGISTERED_WORKERS_NEAR,
    GET_LOCALITY_POSTING_SETTINGS,
)


async def get_settings(conn: asyncpg.Connection) -> asyncpg.Record | None:
    return await conn.fetchrow(GET_LOCALITY_POSTING_SETTINGS)


async def count_registered_near(
    conn: asyncpg.Connection,
    *,
    latitude: float,
    longitude: float,
    radius_km: float,
    lat_delta: float,
    lng_delta: float,
) -> int:
    count = await conn.fetchval(
        COUNT_REGISTERED_WORKERS_NEAR,
        latitude,
        longitude,
        radius_km,
        lat_delta,
        lng_delta,
    )
    return int(count or 0)
