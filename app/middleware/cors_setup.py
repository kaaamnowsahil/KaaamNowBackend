"""CORS from ``CORS_ORIGIN`` (comma-separated; ``*`` refused in production)."""

from __future__ import annotations

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.config.settings import KaaamNowSettings


def configure_cors(app: FastAPI, settings: KaaamNowSettings) -> None:
    origins = [origin.strip() for origin in settings.cors_origin.split(",") if origin.strip()]
    wildcard = origins == ["*"]
    # Browsers refuse credentialed cookies when Access-Control-Allow-Origin is *.
    # Local dev keeps the wildcard and echoes the request origin instead.
    app.add_middleware(
        CORSMiddleware,
        allow_origins=[] if wildcard else origins,
        allow_origin_regex=".*" if wildcard else None,
        allow_credentials=True,
        allow_methods=["*"],
        allow_headers=["*"],
        expose_headers=["x-request-id", "x-encrypted"],
    )
