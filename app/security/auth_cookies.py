"""HttpOnly session cookies for the website. The refresh token never goes back in JSON."""

from __future__ import annotations

from fastapi import Response

from app.config.settings import KaaamNowSettings

COOKIE_AUTH_HEADER = "x-auth-mode"
COOKIE_AUTH_VALUE = "cookie"
ADMIN_SCOPE_HEADER = "x-auth-scope"
ADMIN_SCOPE_VALUE = "admin"


def is_cookie_auth_mode(headers) -> bool:
    return (headers.get(COOKIE_AUTH_HEADER) or "").strip().lower() == COOKIE_AUTH_VALUE


def is_admin_cookie_scope(headers) -> bool:
    return (headers.get(ADMIN_SCOPE_HEADER) or "").strip().lower() == ADMIN_SCOPE_VALUE


def cookie_names(settings: KaaamNowSettings, *, admin: bool) -> tuple[str, str]:
    if admin:
        return settings.auth_admin_cookie_name, settings.auth_admin_refresh_cookie_name
    return settings.auth_cookie_name, settings.auth_refresh_cookie_name


def _secure(settings: KaaamNowSettings) -> bool:
    if settings.auth_cookie_secure is not None:
        return settings.auth_cookie_secure
    # The website and the API are different sites, so the cookie is SameSite=None.
    # Browsers drop that unless Secure is set. localhost still accepts it.
    if settings.auth_cookie_samesite.lower() == "none":
        return True
    return settings.is_production


def set_auth_cookies(
    response: Response,
    settings: KaaamNowSettings,
    *,
    access_token: str,
    refresh_token: str,
    access_seconds: int,
    admin: bool = False,
) -> None:
    access_name, refresh_name = cookie_names(settings, admin=admin)
    common = {
        "httponly": True,
        "secure": _secure(settings),
        "samesite": settings.auth_cookie_samesite,
        "path": "/",
    }
    response.set_cookie(access_name, access_token, max_age=access_seconds, **common)
    response.set_cookie(
        refresh_name,
        refresh_token,
        max_age=settings.jwt_refresh_days * 24 * 60 * 60,
        **common,
    )


def clear_auth_cookies(
    response: Response, settings: KaaamNowSettings, *, admin: bool = False
) -> None:
    access_name, refresh_name = cookie_names(settings, admin=admin)
    response.delete_cookie(access_name, path="/")
    response.delete_cookie(refresh_name, path="/")
