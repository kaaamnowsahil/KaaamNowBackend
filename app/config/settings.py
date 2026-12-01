"""Application settings — all runtime knobs from environment (12-factor).

Every value comes from the environment (``.env.dev`` / ``.env.prod`` locally, the host's
env vars when deployed). Only optional credentials default to empty (not configured);
any other missing variable fails at boot.

Marketplace policy values (radii, timeouts, fee) are **owner decisions** and must be
confirmed before production.

The console OTP provider is refused in production. The fake payment and payout providers
still start there, but never report money as moved (see their factories), so no booking,
refund or withdrawal is marked done without a real provider. The console push provider
likewise reports pushes as failed (not sent) in production.
"""

from __future__ import annotations

from functools import lru_cache

from pydantic import Field, field_validator
from pydantic_settings import BaseSettings, SettingsConfigDict

from app.config.environment_loader import resolve_active_profile, resolve_env_file
from app.constants.application.application_constants import (
    ENCODING_UTF8,
    ENV_PROFILE_PROD,
    MEDIA_STORAGE_CHOICES,
    MSG_CORS_WILDCARD_NOT_ALLOWED_IN_PRODUCTION,
    MSG_DATABASE_URL_SCHEME,
    MSG_JWT_SECRET_TOO_SHORT,
    MSG_MEDIA_STORAGE_UNKNOWN,
    MSG_PROVIDER_NOT_ALLOWED_IN_PRODUCTION,
    MSG_PROVIDER_SETTING_MISSING,
    MSG_RAZORPAY_LIVE_KEYS_DISABLED,
    RAZORPAY_TEST_KEY_PREFIX,
)

_DEV_ONLY_PROVIDERS: dict[str, str] = {
    "otp_provider": "console",
}

_PRODUCTION_PROVIDER_SETTINGS: dict[tuple[str, str], tuple[str, ...]] = {
    ("payment_provider", "razorpay"): (
        "razorpay_key_id",
        "razorpay_key_secret",
        "payment_webhook_secret",
    ),
    # No RAZORPAYX_ACCOUNT_NUMBER yet is allowed: withdrawals are refused until it is set.
    ("payout_provider", "razorpayx"): ("razorpay_key_id", "razorpay_key_secret"),
}


class KaaamNowSettings(BaseSettings):
    model_config = SettingsConfigDict(
        env_file=resolve_env_file(),
        env_file_encoding=ENCODING_UTF8,
        extra="ignore",
        case_sensitive=False,
    )

    # --- Process ---
    app_version: str
    port: int
    listen_host: str
    log_level: str
    log_to_file: bool
    cors_origin: str
    pagination_default_limit: int = Field(ge=1)
    pagination_max_limit: int = Field(ge=1)
    background_jobs_enabled: bool
    background_sweep_interval_seconds: int = Field(ge=1)
    # Serverless hosts (Vercel) freeze idle processes, so the sweep runs inline on
    # incoming requests at most once per interval instead of in a background loop.
    request_sweep_enabled: bool
    # Unset: interactive API docs are served everywhere except production.
    api_docs_enabled: bool | None = None

    # --- Database ---
    database_url: str
    db_pool_min: int
    db_pool_max: int
    db_command_timeout_seconds: int
    db_connect_timeout_seconds: int
    # Recycle idle connections before the network/Neon silently drops them (dead sockets hang).
    db_max_idle_seconds: float
    db_auto_create: bool

    # --- Auth (self-issued JWT after phone OTP) ---
    jwt_secret_key: str
    jwt_issuer: str
    jwt_access_minutes: int = Field(ge=1)
    jwt_refresh_days: int = Field(ge=1)
    # A just-rotated refresh token may be presented again by a racing/retried client request.
    jwt_refresh_reuse_grace_seconds: int = Field(ge=0)
    # HttpOnly cookies for the website. The app still sends Authorization until it is updated.
    auth_cookie_name: str = "kn_access"
    auth_refresh_cookie_name: str = "kn_refresh"
    # The admin panel uses its own cookies so a website sign-in cannot replace it.
    auth_admin_cookie_name: str = "kn_admin_access"
    auth_admin_refresh_cookie_name: str = "kn_admin_refresh"
    auth_cookie_samesite: str = "none"
    auth_cookie_secure: bool | None = None
    # AES-256-GCM for clients that send X-Encrypted. Off leaves every client plain.
    is_api_data_encrypt: bool = False
    api_secret_key: str = ""

    # --- Admin panel login (env-backed admin accounts) ---
    # Comma-separated; every listed email signs in with the shared ADMIN_PASSWORD.
    admin_email: str
    admin_password: str

    # --- OTP ---
    otp_provider: str
    otp_length: int = Field(ge=4, le=8)
    otp_ttl_seconds: int
    otp_max_attempts: int
    otp_resend_cooldown_seconds: int
    otp_max_sends_per_hour: int
    firebase_project_id: str
    apitxt_auth_key: str
    apitxt_send_otp_url: str
    # sms | whatsapp | voice
    apitxt_channel: str
    # DLT-approved SMS template id; empty uses the apitxt account default.
    apitxt_template_id: str = ""
    # Sender name users see on the OTP message (SMS header / WhatsApp name); empty hides it.
    otp_sender_name: str
    # Login / signup / completed-job WhatsApp. The approved template body is only {{1}},
    # which is the full message in the person's language. Empty project ref skips WhatsApp.
    # Empty template name uses kaaamnow_notice.
    apitxt_send_wa_url: str = "https://apitxt.com/api/sendWA"
    apitxt_wa_template_name: str = ""
    apitxt_wa_project_ref_id: str = ""
    # Login notice email (Resend). Empty key skips email. From must be a verified sender.
    login_email_api_url: str = "https://api.resend.com/emails"
    login_email_api_key: str = ""
    login_email_from: str = ""

    # --- Marketplace policy (OWNER DECISIONS) ---
    default_currency: str
    require_verified_workers: bool
    location_freshness_seconds: int
    live_initial_radius_km: float
    live_max_radius_km: float
    live_radius_expand_after_seconds: int
    live_search_timeout_seconds: int
    live_offer_timeout_seconds: int
    live_dispatch_batch_size: int
    # Live Work (paid live bookings, 1..live_max_workers Workers each)
    live_work_payment_window_seconds: int
    live_max_workers: int
    live_arrival_code_ttl_seconds: int
    live_arrival_max_attempts: int
    live_arrival_max_reissues: int
    live_extension_response_seconds: int
    live_extension_payment_seconds: int
    live_auto_complete_grace_seconds: int
    live_refund_max_attempts: int
    scheduled_notify_radius_km: float
    feed_radius_km: float
    # Hard cap: workers never see or apply to shifts farther than this from their own location.
    worker_max_shift_distance_km: float
    # Workers registered within this distance before a business may post a shift or Live Work.
    locality_min_registered_workers: int = Field(default=1, ge=0, le=100)
    locality_radius_km: float = Field(default=5, ge=0.5, le=100)
    # A live location this recent beats the saved profile address (worker moved city).
    worker_location_valid_hours: int = Field(ge=1)
    selection_confirm_hours: int
    # Scheduled shifts must be posted at least this long before they start.
    scheduled_min_lead_hours: int
    # Applying (= instant booking) closes this long before the shift starts.
    apply_closes_hours_before: int
    max_upcoming_bookings_per_worker: int
    # Workers with too many strikes see at most this many shifts in the feed.
    limited_feed_size: int
    default_cancellation_cutoff_hours: int
    check_in_radius_m: int
    check_in_opens_minutes_before: int
    no_show_grace_minutes: int
    # Either side may end without a PIN from this many minutes before the booked end.
    end_shift_grace_minutes: int
    early_end_pin_valid_minutes: int
    # Task-priced work has no billed duration; this only bounds the day of work (check-in
    # window, overlap with other bookings).
    task_window_minutes: int = Field(ge=60, le=16 * 60)
    # Completion code (Business → Worker) that finishes any booking.
    completion_code_max_attempts: int
    completion_code_max_reissues: int
    extension_prompt_minutes_before: int
    overtime_rate_pct: int
    # Business stops work without a reason: worker keeps this share of the full booking.
    business_stop_worker_share_pct: int
    tracking_average_speed_kmph: float

    # --- Payments / payouts ---
    payment_provider: str
    payment_expiry_seconds: int
    payment_webhook_secret: str = ""
    # Razorpay Standard Checkout (PAYMENT_PROVIDER=razorpay). Key id is public (sent to apps).
    razorpay_key_id: str = ""
    razorpay_key_secret: str = ""
    razorpay_api_base: str
    # Off: only rzp_test_ keys are accepted, so no real money moves. Turn on only for go-live.
    razorpay_allow_live_keys: bool
    upi_payee_vpa: str
    upi_payee_name: str
    payout_provider: str
    # PAYOUT_PROVIDER=razorpayx: the RazorpayX account payouts are sent from.
    razorpayx_account_number: str = ""
    min_withdrawal_minor: int

    # --- Notifications / media / support ---
    push_provider: str
    # push_provider=fcm: the Firebase service-account JSON (Project settings → Service
    # accounts → Generate new private key), as a file path or, on hosts without a writable
    # filesystem, as the JSON itself in FIREBASE_SERVICE_ACCOUNT_JSON. Never commit either.
    firebase_service_account_file: str = ""
    firebase_service_account_json: str = ""
    media_storage: str
    media_dir: str
    media_base_url: str
    max_photo_bytes: int
    support_email: str

    @field_validator("database_url")
    @classmethod
    def _validate_database_url(cls, value: str) -> str:
        url = (value or "").strip()
        lowered = url.lower()
        if not (lowered.startswith("postgres://") or lowered.startswith("postgresql://")):
            scheme = url.split(":", 1)[0] if ":" in url else ""
            raise ValueError(MSG_DATABASE_URL_SCHEME.format(scheme=scheme))
        return url

    @field_validator("media_storage")
    @classmethod
    def _validate_media_storage(cls, value: str) -> str:
        storage = (value or "").strip().lower()
        if storage not in MEDIA_STORAGE_CHOICES:
            raise ValueError(
                MSG_MEDIA_STORAGE_UNKNOWN.format(
                    allowed=", ".join(MEDIA_STORAGE_CHOICES), value=value
                )
            )
        return storage

    @property
    def admin_emails(self) -> list[str]:
        return [email.strip().lower() for email in self.admin_email.split(",") if email.strip()]

    @property
    def env_profile(self) -> str:
        return resolve_active_profile()

    @property
    def is_production(self) -> bool:
        return self.env_profile == ENV_PROFILE_PROD

    @property
    def docs_enabled(self) -> bool:
        if self.api_docs_enabled is not None:
            return self.api_docs_enabled
        return not self.is_production

    @property
    def razorpay_key_allowed(self) -> bool:
        key = self.razorpay_key_id.strip()
        return not key or key.startswith(RAZORPAY_TEST_KEY_PREFIX) or self.razorpay_allow_live_keys

    def validate_production_config(self) -> None:
        """Refuse dev-only providers and weak secrets in production."""
        if len(self.jwt_secret_key) < 32 and self.is_production:
            raise ValueError(MSG_JWT_SECRET_TOO_SHORT)
        razorpay_used = self.payment_provider == "razorpay" or self.payout_provider == "razorpayx"
        if razorpay_used and not self.razorpay_key_allowed:
            raise ValueError(MSG_RAZORPAY_LIVE_KEYS_DISABLED)
        if not self.is_production:
            return
        if self.cors_origin.strip() == "*":
            raise ValueError(MSG_CORS_WILDCARD_NOT_ALLOWED_IN_PRODUCTION)
        if self.is_api_data_encrypt and not self.api_secret_key.strip():
            raise ValueError("API_SECRET_KEY is required when IS_API_DATA_ENCRYPT=true")
        for field_name, dev_value in _DEV_ONLY_PROVIDERS.items():
            if getattr(self, field_name) == dev_value:
                raise ValueError(
                    MSG_PROVIDER_NOT_ALLOWED_IN_PRODUCTION.format(
                        name=field_name.upper(), value=dev_value
                    )
                )
        for (field_name, provider), required in _PRODUCTION_PROVIDER_SETTINGS.items():
            missing = [name for name in required if not str(getattr(self, name)).strip()]
            if getattr(self, field_name) == provider and missing:
                raise ValueError(
                    MSG_PROVIDER_SETTING_MISSING.format(
                        provider=f"{field_name.upper()}={provider}",
                        names=", ".join(name.upper() for name in missing),
                    )
                )


@lru_cache(maxsize=1)
def load_settings() -> KaaamNowSettings:
    return KaaamNowSettings()  # type: ignore[call-arg]


__all__ = ["KaaamNowSettings", "load_settings"]
