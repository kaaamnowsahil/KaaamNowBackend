"""Phone OTP login (Figma "Welcome back" / "Verify your phone") and tokens."""

from __future__ import annotations

from fastapi import APIRouter, Request, Response, status

from app.constants.application.application_common import (
    SWAGGER_ROLE_PUBLIC,
    swagger_summary,
)
from app.constants.auth.auth_route_strings import (
    AUTH_ROUTE_PREFIX,
    OPENAPI_TAG_AUTH,
    PATH_ADMIN_LOGIN,
    PATH_FIREBASE_VERIFY,
    PATH_LOGOUT,
    PATH_OTP_SEND,
    PATH_OTP_VERIFY,
    PATH_PASSWORD_LOGIN,
    PATH_PASSWORD_RESET_CONFIRM,
    PATH_PHONE_CHECK,
    PATH_SIGNUP,
    PATH_SESSION_CONFIRM,
    PATH_TOKEN_REFRESH,
)
from app.dependencies import OptionalUser
from app.schemas.auth.auth_schemas import (
    AdminLoginRequest,
    FirebaseVerifyRequest,
    OtpSendRequest,
    OtpSendResponse,
    OtpVerifyRequest,
    OtpVerifyResponse,
    PasswordLoginRequest,
    PasswordResetConfirmRequest,
    PhoneCheckRequest,
    PhoneCheckResponse,
    RefreshRequest,
    SessionConfirmRequest,
    SignupRequest,
    TokenPair,
)
from app.config.settings import load_settings
from app.security.auth_cookies import (
    clear_auth_cookies,
    cookie_names,
    is_admin_cookie_scope,
    is_cookie_auth_mode,
    set_auth_cookies,
)
from app.services.auth import auth_service
from app.services.auth.cookie_login import confirm_other_device, finish_cookie_login

router = APIRouter(prefix=AUTH_ROUTE_PREFIX, tags=[OPENAPI_TAG_AUTH])


@router.post(
    PATH_OTP_SEND,
    response_model=OtpSendResponse,
    summary=swagger_summary("Send backend OTP (dev/testing only)", SWAGGER_ROLE_PUBLIC),
)
async def send_otp(body: OtpSendRequest, request: Request) -> OtpSendResponse:
    client_ip = request.client.host if request.client else None
    return await auth_service.send_otp(body.phone, client_ip, body.intent, body.role)


@router.post(
    PATH_OTP_VERIFY,
    response_model=OtpVerifyResponse,
    summary=swagger_summary("Verify OTP and sign in", SWAGGER_ROLE_PUBLIC),
)
async def verify_otp(body: OtpVerifyRequest, request: Request, response: Response) -> OtpVerifyResponse:
    result = await auth_service.verify_otp(body.phone, body.code, body.intent, body.role)
    return await finish_cookie_login(request, response, result)


@router.post(
    PATH_FIREBASE_VERIFY,
    response_model=OtpVerifyResponse,
    summary=swagger_summary("Verify Firebase phone token and sign in", SWAGGER_ROLE_PUBLIC),
)
async def verify_firebase(
    body: FirebaseVerifyRequest, request: Request, response: Response
) -> OtpVerifyResponse:
    result = await auth_service.verify_firebase(body.id_token, body.intent, body.role)
    return await finish_cookie_login(request, response, result)


@router.post(
    PATH_PHONE_CHECK,
    response_model=PhoneCheckResponse,
    summary=swagger_summary("Is this phone already registered?", SWAGGER_ROLE_PUBLIC),
)
async def check_phone(body: PhoneCheckRequest) -> PhoneCheckResponse:
    return await auth_service.check_phone(body.phone)


@router.post(
    PATH_SIGNUP,
    response_model=OtpVerifyResponse,
    status_code=status.HTTP_201_CREATED,
    summary=swagger_summary(
        "Register in one call (Firebase phone proof + role + profile)", SWAGGER_ROLE_PUBLIC
    ),
)
async def signup(body: SignupRequest, request: Request, response: Response) -> OtpVerifyResponse:
    result = await auth_service.signup(body)
    return await finish_cookie_login(request, response, result)


@router.post(
    PATH_PASSWORD_LOGIN,
    response_model=OtpVerifyResponse,
    summary=swagger_summary("Sign in with phone and password", SWAGGER_ROLE_PUBLIC),
)
async def password_login(
    body: PasswordLoginRequest, request: Request, response: Response
) -> OtpVerifyResponse:
    result = await auth_service.password_login(body)
    return await finish_cookie_login(request, response, result)


@router.post(
    PATH_ADMIN_LOGIN,
    response_model=OtpVerifyResponse,
    summary=swagger_summary("Admin panel sign in with email and password", SWAGGER_ROLE_PUBLIC),
)
async def admin_login(
    body: AdminLoginRequest, request: Request, response: Response
) -> OtpVerifyResponse:
    result = await auth_service.admin_login(body)
    return await finish_cookie_login(request, response, result)


@router.post(
    PATH_PASSWORD_RESET_CONFIRM,
    status_code=status.HTTP_204_NO_CONTENT,
    summary=swagger_summary("Verify Firebase phone token and set password", SWAGGER_ROLE_PUBLIC),
)
async def confirm_password_reset(body: PasswordResetConfirmRequest) -> None:
    await auth_service.confirm_password_reset(body)


@router.post(
    PATH_TOKEN_REFRESH,
    response_model=TokenPair,
    summary=swagger_summary("Rotate refresh token", SWAGGER_ROLE_PUBLIC),
)
async def refresh(body: RefreshRequest, request: Request, response: Response) -> TokenPair:
    settings = load_settings()
    admin = is_admin_cookie_scope(request.headers)
    _access_name, refresh_name = cookie_names(settings, admin=admin)
    refresh_token = (body.refresh_token or "").strip() or request.cookies.get(refresh_name, "")
    tokens = await auth_service.refresh_tokens(refresh_token)
    if is_cookie_auth_mode(request.headers):
        set_auth_cookies(
            response,
            settings,
            access_token=tokens.access_token,
            refresh_token=tokens.refresh_token,
            access_seconds=tokens.expires_in,
            admin=admin,
        )
        return tokens.model_copy(update={"refresh_token": ""})
    return tokens


@router.post(
    PATH_LOGOUT,
    status_code=status.HTTP_204_NO_CONTENT,
    summary=swagger_summary("Log out (revoke refresh token)", SWAGGER_ROLE_PUBLIC),
)
async def logout(
    body: RefreshRequest, request: Request, response: Response, user: OptionalUser
) -> None:
    """Clear the session cookies even when the access cookie is already gone."""
    settings = load_settings()
    admin = is_admin_cookie_scope(request.headers)
    _access_name, refresh_name = cookie_names(settings, admin=admin)
    refresh_token = (body.refresh_token or "").strip() or request.cookies.get(refresh_name, "")
    if user is not None:
        await auth_service.logout_user(user.user_id)
    elif refresh_token:
        await auth_service.logout_refresh_token(refresh_token)
    clear_auth_cookies(response, settings, admin=admin)


@router.post(
    PATH_SESSION_CONFIRM,
    response_model=OtpVerifyResponse,
    summary=swagger_summary("Replace the other device session and sign in here", SWAGGER_ROLE_PUBLIC),
)
async def confirm_session(
    body: SessionConfirmRequest, request: Request, response: Response
) -> OtpVerifyResponse:
    return await confirm_other_device(request, response, body.login_ticket)
