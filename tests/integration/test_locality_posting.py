"""A business can register freely, but cannot post until enough workers are nearby."""

from __future__ import annotations

from datetime import UTC, datetime, timedelta

import pytest

from tests.integration.conftest import Actor
from tests.integration.test_admin_crud import _admin

pytestmark = pytest.mark.asyncio(loop_scope="session")

API = "/api/v1"
# Far from the shared Connaught Place fixtures, so other workers do not count.
LAT, LNG = 1.51, 75.51


def _shift(*, publish: bool) -> dict:
    start = datetime.now(UTC) + timedelta(days=3)
    return {
        "shift_type": "scheduled",
        "category_slug": "hospitality",
        "job_title": "Helper",
        "workers_required": 1,
        "hourly_rate_minor": 15000,
        "starts_at": start.isoformat(),
        "ends_at": (start + timedelta(hours=4)).isoformat(),
        "address_text": "Far lane",
        "latitude": LAT,
        "longitude": LNG,
        "publish": publish,
    }


def _live() -> dict:
    return {
        "category_slug": "house-help",
        "job_title": "Kitchen help",
        "description": "Prep and wash-up.",
        "address_text": "Far kitchen",
        "latitude": LAT,
        "longitude": LNG,
        "arrival_instructions": "Side door",
        "site_contact_name": "Manager",
        "duration_minutes": 120,
        "hourly_rate_minor": 20000,
        "accept_terms": True,
    }


async def _move_worker(db, worker: Actor) -> None:  # type: ignore[no-untyped-def]
    await db.execute(
        "UPDATE worker_profiles SET latitude = $2, longitude = $3 WHERE id = $1",
        worker.profile_id,
        LAT,
        LNG,
    )
    await db.execute(
        "DELETE FROM worker_locations WHERE worker_profile_id = $1", worker.profile_id
    )


async def test_posting_waits_for_registered_workers_and_the_admin_minimum(  # type: ignore[no-untyped-def]
    app_client, make_business, make_worker, db
) -> None:
    admin = await _admin(app_client, db)
    business = await make_business("Far Cafe")
    created = await app_client.post(
        f"{API}/admin/locality_posting_settings",
        json={"min_registered_workers": 1, "radius_km": 5, "notes": "Require one nearby worker"},
        headers=admin.headers,
    )
    assert created.status_code == 201, created.text
    row_id = created.json()["id"]
    try:
        effective = await app_client.get(
            f"{API}/admin/settings/locality-posting", headers=admin.headers
        )
        assert effective.status_code == 200, effective.text
        assert effective.json()["min_registered_workers"] == 1
        assert effective.json()["source"] == "admin"

        gate = await app_client.get(
            f"{API}/business/posting-gate",
            params={"latitude": LAT, "longitude": LNG},
            headers=business.headers,
        )
        assert gate.status_code == 200, gate.text
        assert gate.json()["allowed"] is False
        assert "register" in gate.json()["message"].lower()

        draft = await app_client.post(
            f"{API}/business/shifts", json=_shift(publish=False), headers=business.headers
        )
        assert draft.status_code == 201, draft.text

        blocked_shift = await app_client.post(
            f"{API}/business/shifts", json=_shift(publish=True), headers=business.headers
        )
        assert blocked_shift.status_code == 409, blocked_shift.text
        assert blocked_shift.json()["code"] == "local_workers_required"

        blocked_live = await app_client.post(
            f"{API}/business/live-work", json=_live(), headers=business.headers
        )
        assert blocked_live.status_code == 409, blocked_live.text

        worker = await make_worker("Nearby Helper", online=False)
        await _move_worker(db, worker)

        raised = await app_client.patch(
            f"{API}/admin/locality_posting_settings/{row_id}",
            json={"min_registered_workers": 5, "notes": "Need five before posting"},
            headers=admin.headers,
        )
        assert raised.status_code == 200, raised.text
        still_blocked = await app_client.get(
            f"{API}/business/posting-gate",
            params={"latitude": LAT, "longitude": LNG},
            headers=business.headers,
        )
        assert still_blocked.json()["allowed"] is False
        assert still_blocked.json()["required_workers"] == 5
        assert "5" in still_blocked.json()["message"]

        lowered = await app_client.patch(
            f"{API}/admin/locality_posting_settings/{row_id}",
            json={"min_registered_workers": 1, "notes": "Back to one"},
            headers=admin.headers,
        )
        assert lowered.status_code == 200, lowered.text

        posted = await app_client.post(
            f"{API}/business/shifts", json=_shift(publish=True), headers=business.headers
        )
        assert posted.status_code == 201, posted.text
        live = await app_client.post(
            f"{API}/business/live-work", json=_live(), headers=business.headers
        )
        assert live.status_code == 201, live.text
    finally:
        await db.execute("DELETE FROM locality_posting_settings WHERE id = $1", row_id)
