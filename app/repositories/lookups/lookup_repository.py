"""asyncpg access for lookup tables."""

from __future__ import annotations

from uuid import UUID

import asyncpg

from app.repositories.lookups import lookup_queries


async def list_items(
    conn: asyncpg.Connection, table: str, *, include_inactive: bool, q: str | None
) -> list[asyncpg.Record]:
    return await conn.fetch(lookup_queries.list_items(table), include_inactive, q)


async def get_item(conn: asyncpg.Connection, table: str, item_id: UUID) -> asyncpg.Record | None:
    return await conn.fetchrow(lookup_queries.get_item(table), item_id)


async def insert_item(
    conn: asyncpg.Connection,
    table: str,
    *,
    slug: str,
    name: str,
    icon: str,
    sort_order: int,
    is_active: bool,
) -> asyncpg.Record:
    return await conn.fetchrow(
        lookup_queries.insert_item(table), slug, name, icon, sort_order, is_active
    )


async def update_item(
    conn: asyncpg.Connection,
    table: str,
    item_id: UUID,
    *,
    slug: str | None,
    name: str | None,
    icon: str | None,
    sort_order: int | None,
    is_active: bool | None,
) -> asyncpg.Record | None:
    return await conn.fetchrow(
        lookup_queries.update_item(table), item_id, slug, name, icon, sort_order, is_active
    )


async def deactivate_item(conn: asyncpg.Connection, table: str, item_id: UUID) -> bool:
    return await conn.fetchval(lookup_queries.deactivate_item(table), item_id) is not None


async def list_category_translations(
    conn: asyncpg.Connection, category_ids: list[UUID]
) -> list[asyncpg.Record]:
    if not category_ids:
        return []
    return await conn.fetch(
        """
        SELECT category_id, language_code, name
        FROM work_category_translations
        WHERE category_id = ANY($1::uuid[])
        """,
        category_ids,
    )


async def save_category_translations(
    conn: asyncpg.Connection, category_id: UUID, names: dict[str, str]
) -> None:
    for code, name in names.items():
        cleaned = name.strip()
        if not cleaned:
            await conn.execute(
                """
                DELETE FROM work_category_translations
                WHERE category_id = $1 AND language_code = $2
                """,
                category_id,
                code,
            )
            continue
        await conn.execute(
            """
            INSERT INTO work_category_translations (category_id, language_code, name)
            VALUES ($1, $2, $3)
            ON CONFLICT (category_id, language_code)
            DO UPDATE SET name = EXCLUDED.name
            """,
            category_id,
            code,
            cleaned,
        )
