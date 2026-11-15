"""Slug-based lookup tables (work categories, business types): public reads, admin writes."""

from __future__ import annotations

from uuid import UUID

import asyncpg

from app.constants.lookups.lookup_route_strings import (
    ERR_LOOKUP_EMPTY_UPDATE,
    ERR_SUFFIX_NOT_FOUND,
    ERR_SUFFIX_SLUG_TAKEN,
    MSG_LOOKUP_EMPTY_UPDATE,
    MSG_LOOKUP_NOT_FOUND,
    MSG_LOOKUP_SLUG_TAKEN,
    NAME_MAX_LENGTH,
    LookupResource,
)
from app.db.pool import get_pool
from app.exceptions.api_errors import ApiError, bad_request, conflict, not_found
from app.repositories.lookups import lookup_repository
from app.schemas.lookups.lookup_schemas import LookupCreate, LookupItem, LookupUpdate

CATEGORY_LANGUAGES = frozenset({"hi", "ta", "te", "kn", "ml", "mr", "bn", "gu", "pa", "or", "ur"})


def _to_model(row: asyncpg.Record, names: dict[str, str] | None = None, lang: str | None = None) -> LookupItem:
    data = dict(row)
    translated = names or {}
    data["names"] = translated
    if lang and lang in translated:
        data["name"] = translated[lang]
    return LookupItem.model_validate(data)


def _clean_names(names: dict[str, str] | None) -> dict[str, str] | None:
    if names is None:
        return None
    unknown = sorted(set(names) - CATEGORY_LANGUAGES)
    if unknown:
        raise bad_request(
            "lookup_unknown_language",
            "Language must be one of: " + ", ".join(sorted(CATEGORY_LANGUAGES)) + ".",
        )
    cleaned: dict[str, str] = {}
    for code, name in names.items():
        value = name.strip()
        if len(value) > NAME_MAX_LENGTH:
            raise bad_request(
                "lookup_name_too_long",
                "Each language name must be 120 characters or fewer.",
            )
        cleaned[code] = value
    return cleaned


def _not_found(resource: LookupResource) -> ApiError:
    return not_found(
        resource.error_prefix + ERR_SUFFIX_NOT_FOUND,
        MSG_LOOKUP_NOT_FOUND.format(label=resource.label),
    )


def _slug_taken(resource: LookupResource) -> ApiError:
    return conflict(
        resource.error_prefix + ERR_SUFFIX_SLUG_TAKEN,
        MSG_LOOKUP_SLUG_TAKEN.format(label=resource.label),
    )


def _clean(value: str | None) -> str | None:
    return value.strip() if value is not None else None


async def _names_for(
    conn: asyncpg.Connection, resource: LookupResource, rows: list[asyncpg.Record]
) -> dict[UUID, dict[str, str]]:
    if resource.table != "work_categories" or not rows:
        return {}
    grouped: dict[UUID, dict[str, str]] = {}
    translations = await lookup_repository.list_category_translations(
        conn, [row["id"] for row in rows]
    )
    for translation in translations:
        grouped.setdefault(translation["category_id"], {})[translation["language_code"]] = translation["name"]
    return grouped


async def list_items(
    resource: LookupResource, *, include_inactive: bool, q: str | None, lang: str | None = None
) -> list[LookupItem]:
    async with get_pool().acquire() as conn:
        rows = await lookup_repository.list_items(
            conn, resource.table, include_inactive=include_inactive, q=q or None
        )
        names = await _names_for(conn, resource, rows)
    return [_to_model(row, names.get(row["id"]), lang) for row in rows]


async def get_item(
    resource: LookupResource, item_id: UUID, *, include_inactive: bool, lang: str | None = None
) -> LookupItem:
    async with get_pool().acquire() as conn:
        row = await lookup_repository.get_item(conn, resource.table, item_id)
        names = await _names_for(conn, resource, [row] if row is not None else [])
    if row is None or not (include_inactive or row["is_active"]):
        raise _not_found(resource)
    return _to_model(row, names.get(row["id"]), lang)


async def create_item(resource: LookupResource, body: LookupCreate) -> LookupItem:
    names = _clean_names(body.names)
    async with get_pool().acquire() as conn:
        try:
            row = await lookup_repository.insert_item(
                conn,
                resource.table,
                slug=body.slug,
                name=body.name.strip(),
                icon=body.icon.strip(),
                sort_order=body.sort_order,
                is_active=body.is_active,
            )
        except asyncpg.UniqueViolationError as exc:
            raise _slug_taken(resource) from exc
        if names is not None and resource.table == "work_categories":
            await lookup_repository.save_category_translations(conn, row["id"], names)
        attached = await _names_for(conn, resource, [row])
    return _to_model(row, attached.get(row["id"]))


async def update_item(resource: LookupResource, item_id: UUID, body: LookupUpdate) -> LookupItem:
    if not body.model_fields_set:
        raise bad_request(ERR_LOOKUP_EMPTY_UPDATE, MSG_LOOKUP_EMPTY_UPDATE)
    names = _clean_names(body.names)
    async with get_pool().acquire() as conn:
        try:
            row = await lookup_repository.update_item(
                conn,
                resource.table,
                item_id,
                slug=body.slug,
                name=_clean(body.name),
                icon=_clean(body.icon),
                sort_order=body.sort_order,
                is_active=body.is_active,
            )
        except asyncpg.UniqueViolationError as exc:
            raise _slug_taken(resource) from exc
        if row is None:
            raise _not_found(resource)
        if names is not None and resource.table == "work_categories":
            await lookup_repository.save_category_translations(conn, item_id, names)
        attached = await _names_for(conn, resource, [row])
    return _to_model(row, attached.get(row["id"]))


async def delete_item(resource: LookupResource, item_id: UUID) -> None:
    async with get_pool().acquire() as conn:
        found = await lookup_repository.deactivate_item(conn, resource.table, item_id)
    if not found:
        raise _not_found(resource)
