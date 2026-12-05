"""Login notices go to Business and Worker accounts, and a failed send does not raise."""

from __future__ import annotations

import json
from datetime import UTC, datetime
from types import SimpleNamespace
from uuid import uuid4

import httpx
import pytest

from app.schemas.users.user_schemas import MeResponse
from app.services.auth import login_notice


def _me(**overrides: object) -> MeResponse:
    values: dict[str, object] = {
        "id": uuid4(),
        "phone": "+919876543210",
        "full_name": "Anisha",
        "email": "anisha@kaaamnow.in",
        "language_code": "en",
        "theme_preference": "system",
        "active_role": "worker",
        "roles": ["worker"],
        "created_at": datetime.now(UTC),
    }
    values.update(overrides)
    return MeResponse(**values)  # type: ignore[arg-type]


def _settings(**overrides: object) -> SimpleNamespace:
    values: dict[str, object] = {
        "login_email_api_url": "https://email.test/emails",
        "login_email_api_key": "re_test",
        "login_email_from": "KaaamNow <support@kaaamnow.in>",
        "support_email": "support@kaaamnow.in,help@kaaamnow.in",
    }
    values.update(overrides)
    return SimpleNamespace(**values)


def _use(
    monkeypatch: pytest.MonkeyPatch,
    handler,
    *,
    gateway: bool = True,
    **overrides: object,
) -> list[httpx.Request]:  # type: ignore[no-untyped-def]
    monkeypatch.setattr(login_notice, "load_settings", lambda: _settings(**overrides))
    if gateway:
        monkeypatch.setenv("WHATSAPP_GATEWAY_URL", "http://wa.test:3100")
        monkeypatch.setenv("WHATSAPP_GATEWAY_TOKEN", "gw-token")
    else:
        monkeypatch.delenv("WHATSAPP_GATEWAY_URL", raising=False)
        monkeypatch.delenv("WHATSAPP_GATEWAY_TOKEN", raising=False)
    seen: list[httpx.Request] = []

    def record(request: httpx.Request) -> httpx.Response:
        seen.append(request)
        return handler(request)

    real_client = httpx.AsyncClient
    monkeypatch.setattr(
        login_notice.httpx,
        "AsyncClient",
        lambda **kw: real_client(transport=httpx.MockTransport(record), **kw),
    )
    return seen


def test_admin_is_not_a_login_notice() -> None:
    assert login_notice.signed_in_role(_me(active_role="admin", roles=["admin"])) is None


def test_active_role_wins_when_both_are_registered() -> None:
    assert login_notice.signed_in_role(
        _me(active_role="business", roles=["worker", "business"])
    ) == "business"


async def test_worker_login_sends_whatsapp_and_email(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(_me())
    urls = {str(request.url) for request in seen}
    assert urls == {"http://wa.test:3100/send", "https://email.test/emails"}
    whatsapp = next(request for request in seen if str(request.url).endswith("/send"))
    assert whatsapp.headers.get("authorization") == "Bearer gw-token"
    body = json.loads(whatsapp.content)
    assert body["to"] == "919876543210"
    assert body["text"].startswith("Hi Anisha,") or "Anisha" in body["text"]
    assert "Worker" in body["text"]
    assert "\n" in body["text"]
    assert "support@kaaamnow.in" in body["text"]
    email = next(request for request in seen if str(request.url).endswith("/emails"))
    mail = json.loads(email.content)
    assert mail["to"] == ["anisha@kaaamnow.in"]
    assert mail["subject"] == "New sign-in"
    assert "Worker" in mail["text"]
    assert "font-weight:600" in mail["html"]
    assert "#0b1020" in mail["html"]
    assert "#171f35" in mail["html"]
    assert "font-weight:500" in mail["html"]
    assert "\n\n" in mail["text"]


async def test_hindi_account_uses_hindi_copy(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(
        _me(language_code="hi", active_role="business", roles=["business"])
    )
    whatsapp = json.loads(next(request.content for request in seen if str(request.url).endswith("/send")))
    assert "बिज़नेस" in whatsapp["text"]
    mail = json.loads(next(request.content for request in seen if str(request.url).endswith("/emails")))
    assert mail["subject"] == "नया साइन-इन"
    assert "बिज़नेस" in mail["text"]
    assert "साइन-इन" in mail["text"]


async def test_unknown_language_falls_back_to_english(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(_me(language_code="fr"))
    whatsapp = json.loads(next(request.content for request in seen if str(request.url).endswith("/send")))
    assert "Welcome back!" in whatsapp["text"] or "Anisha" in whatsapp["text"]


async def test_missing_email_skips_mail(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(_me(email=None))
    assert [str(request.url) for request in seen] == ["http://wa.test:3100/send"]


async def test_unconfigured_channels_do_not_call_out(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(
        monkeypatch,
        lambda _: httpx.Response(500),
        gateway=False,
        login_email_api_key="",
    )
    await login_notice.notify_signed_in(_me())
    assert seen == []


async def test_signup_uses_the_welcome_message(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(_me(), "signup")
    mail = json.loads(next(request.content for request in seen if str(request.url).endswith("/emails")))
    assert mail["subject"] == "Welcome to KaaamNow"
    assert "Find work that fits you." in mail["text"]


async def test_business_signup_talks_about_workers(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(_me(active_role="business", roles=["business"]), "signup")
    whatsapp = json.loads(next(request.content for request in seen if str(request.url).endswith("/send")))
    assert "Workers" in whatsapp["text"]
    assert "Find work that fits you." not in whatsapp["text"]


async def test_missing_name_does_not_leave_a_placeholder(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))
    await login_notice.notify_signed_in(_me(full_name="  "))
    whatsapp = json.loads(next(request.content for request in seen if str(request.url).endswith("/send")))
    assert "{name}" not in whatsapp["text"]
    assert "Hello!" in whatsapp["text"]


def test_digits_e164_india_normalizes_plus_and_bare_ten() -> None:
    assert login_notice._digits_e164_india("+919876543210") == "919876543210"
    assert login_notice._digits_e164_india("9876543210") == "919876543210"
    assert login_notice._digits_e164_india("919876543210") == "919876543210"


async def test_admin_copy_wins_and_a_deleted_row_falls_back(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))

    async def admin_row(*_args: object) -> tuple[str, str]:
        return ("From the admin", "Hello {name}, this is the saved message.")

    monkeypatch.setattr(login_notice, "_stored", admin_row)
    await login_notice.notify_signed_in(_me())
    mail = json.loads(next(request.content for request in seen if str(request.url).endswith("/emails")))
    assert mail["subject"] == "From the admin"
    assert mail["text"] == "Hello Anisha, this is the saved message."

    seen.clear()

    async def deleted_row(*_args: object) -> None:
        return None

    monkeypatch.setattr(login_notice, "_stored", deleted_row)
    await login_notice.notify_signed_in(_me())
    mail = json.loads(next(request.content for request in seen if str(request.url).endswith("/emails")))
    assert mail["subject"] == "New sign-in"


async def test_saved_age_changes_the_energy(monkeypatch: pytest.MonkeyPatch) -> None:
    seen = _use(monkeypatch, lambda _: httpx.Response(200, json={"ok": True}))

    async def young(_user_id: object) -> int:
        return 22

    monkeypatch.setattr(login_notice, "_known_age", young)
    await login_notice.notify_signed_in(_me())
    young_mail = json.loads(next(request.content for request in seen if str(request.url).endswith("/emails")))
    assert "Hey Anisha! 👋" in young_mail["text"]
    assert "Back for more kaam?" in young_mail["text"]

    seen.clear()

    async def older(_user_id: object) -> int:
        return 62

    monkeypatch.setattr(login_notice, "_known_age", older)
    await login_notice.notify_signed_in(_me())
    older_mail = json.loads(next(request.content for request in seen if str(request.url).endswith("/emails")))
    assert older_mail["text"].startswith("A warm hello, Anisha.")
    assert "lovely to see you again" in older_mail["text"]
    assert "secure the account" in older_mail["text"]


def test_account_approved_copy_is_ready() -> None:
    from app.services.auth.login_notice_copy import message

    subject, body = message("en", "account_approved", "worker", "email")
    assert subject == "✅ {name}, YOU'RE OFFICIALLY APPROVED!"
    assert "approved" in body.lower()
    assert "Workers can see you" not in body
    business, _business_body = message("en", "account_approved", "business", "whatsapp")
    assert business == "✅ Account APPROVED!"
    hindi_subject, _hindi_body = message("hi", "account_approved", "worker", "email")
    assert "अप्रूव" in hindi_subject
    _rejected_subject, rejected = message("en", "account_rejected", "worker", "email")
    assert "{reason}" in rejected
    assert "couldn't approve" in rejected


def test_age_band_uses_a_saved_age_only() -> None:
    assert login_notice.age_band(None) == "open"
    assert login_notice.age_band(17) == "open"
    assert login_notice.age_band(18) == "youth"
    assert login_notice.age_band(25) == "youth"
    assert login_notice.age_band(26) == "prime"
    assert login_notice.age_band(40) == "prime"
    assert login_notice.age_band(41) == "steady"
    assert login_notice.age_band(55) == "steady"
    assert login_notice.age_band(56) == "elder"
    assert login_notice.age_band(70) == "elder"


def test_every_language_has_both_roles_and_both_channels() -> None:
    from app.services.auth.login_notice_copy import LABELS, seed_rows

    rows = seed_rows()
    assert len(rows) == 12 * 7 * 2 * 2
    assert {row[1] for row in rows} == set(LABELS)
    for _event, _language, _channel, _role, subject, body in rows:
        assert len(subject) <= 160
        required = ("{greeting}", "{hype}", "{support}")
        if _event not in ("login", "signup"):
            required += ("{voice}", "{closer}")
        for token in required:
            assert token in body
        leftover = body
        for token in ("{name}", "{role}", "{when}", "{support}", "{job}", "{reason}", "{greeting}", "{hype}", "{voice}", "{closer}"):
            leftover = leftover.replace(token, "")
        assert "{" not in leftover


async def test_provider_rejection_does_not_raise(monkeypatch: pytest.MonkeyPatch) -> None:
    _use(monkeypatch, lambda _: httpx.Response(422, json={"status": "error"}))
    await login_notice.notify_signed_in(_me(active_role="business", roles=["business"]))


@pytest.mark.parametrize(
    ("language", "age", "expected"),
    [
        ("hi", 18, "अरे Anisha! 👋"),
        ("hi", 25, "अरे Anisha! 👋"),
        ("hi", 26, "नमस्ते Anisha,"),
        ("hi", 56, "सादर नमस्ते, Anisha जी।"),
        ("pa", 22, "ਓਏ Anisha! 👋"),
        ("ur", None, "آداب، Anisha۔"),
    ],
)
def test_localized_greeting_register(language: str, age: int | None, expected: str) -> None:
    fields = login_notice._fields("Anisha", "worker", language, "support@test", "", age, "login")
    assert fields["greeting"] == expected
