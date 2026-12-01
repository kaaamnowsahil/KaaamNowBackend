"""Toggleable AES-256-GCM encryption for clients that opt in with X-Encrypted.

When IS_API_DATA_ENCRYPT is false, the middleware does nothing.
When it is true, only requests that send X-Encrypted: true are decrypted, and
only their JSON responses are encrypted. Other clients (the app, admin) stay plain.
"""

from __future__ import annotations

import json
from typing import Final

from starlette.types import ASGIApp, Message, Receive, Scope, Send

from app.config.settings import load_settings
from app.constants.application.application_common import PATH_HEALTH
from app.observability.logging import get_logger, log_extra
from app.security.payload_crypto import (
    HEADER_ENCRYPTED,
    HEADER_ENCRYPTED_VALUE,
    PayloadDecryptionError,
    decrypt_payload_envelope,
    encrypt_json_bytes,
)

log = get_logger(__name__)

_SKIP_PREFIXES: Final[tuple[str, ...]] = ("/docs", "/redoc", PATH_HEALTH, "/media", "/openapi.json")
_NO_BODY_STATUSES: Final[frozenset[int]] = frozenset({204, 304})
_SKIP_METHODS: Final[frozenset[str]] = frozenset({"OPTIONS", "HEAD"})


def _should_skip_path(path: str) -> bool:
    return any(path == prefix or path.startswith(prefix + "/") for prefix in _SKIP_PREFIXES)


def _get_header(headers: list[tuple[bytes, bytes]], name: bytes) -> str:
    target = name.lower()
    for key, value in headers:
        if key.lower() == target:
            return value.decode("latin-1").strip()
    return ""


def _is_json_content_type(content_type: str) -> bool:
    lowered = content_type.lower().split(";", 1)[0].strip()
    return lowered == "application/json" or lowered.endswith("+json")


def _replace_headers(
    headers: list[tuple[bytes, bytes]],
    *,
    content_length: int,
    add_encrypted_header: bool = False,
) -> list[tuple[bytes, bytes]]:
    skip = {b"content-length", b"x-encrypted"}
    updated = [(key, value) for key, value in headers if key.lower() not in skip]
    updated.append((b"content-length", str(content_length).encode("ascii")))
    if add_encrypted_header:
        updated.append((b"x-encrypted", HEADER_ENCRYPTED_VALUE.encode("ascii")))
    return updated


class ApiPayloadEncryptionMiddleware:
    def __init__(self, app: ASGIApp) -> None:
        self.app = app

    async def __call__(self, scope: Scope, receive: Receive, send: Send) -> None:
        if scope["type"] != "http":
            await self.app(scope, receive, send)
            return
        settings = load_settings()
        if not settings.is_api_data_encrypt:
            await self.app(scope, receive, send)
            return
        method = (scope.get("method") or "GET").upper()
        path = scope.get("path") or ""
        secret_key = (settings.api_secret_key or "").strip()
        if method in _SKIP_METHODS or _should_skip_path(path) or not secret_key:
            await self.app(scope, receive, send)
            return

        req_headers: list[tuple[bytes, bytes]] = list(scope.get("headers") or [])
        req_encrypted = _get_header(req_headers, HEADER_ENCRYPTED.lower().encode()) == HEADER_ENCRYPTED_VALUE
        req_content_type = _get_header(req_headers, b"content-type")
        downstream_scope = scope
        downstream_receive = receive

        if req_encrypted and not req_content_type.lower().startswith("multipart/form-data"):
            body_chunks: list[bytes] = []
            while True:
                message = await receive()
                if message["type"] == "http.request":
                    chunk = message.get("body", b"")
                    if chunk:
                        body_chunks.append(chunk)
                    if not message.get("more_body", False):
                        break
                elif message["type"] == "http.disconnect":
                    break
            raw_body = b"".join(body_chunks)
            decrypted_body = raw_body
            if raw_body:
                try:
                    decrypted_body = decrypt_payload_envelope(raw_body, secret_key)
                except PayloadDecryptionError as exc:
                    log.warning("failed to decrypt request", extra=log_extra(path=path, error=str(exc)))
                    err_bytes = json.dumps({"code": "payload_invalid", "message": str(exc)}).encode()
                    await send(
                        {
                            "type": "http.response.start",
                            "status": 400,
                            "headers": [
                                (b"content-type", b"application/json"),
                                (b"content-length", str(len(err_bytes)).encode("ascii")),
                            ],
                        }
                    )
                    await send({"type": "http.response.body", "body": err_bytes, "more_body": False})
                    return
            updated_headers = _replace_headers(req_headers, content_length=len(decrypted_body))
            downstream_scope = {**scope, "headers": updated_headers}
            sent_body = False

            async def _decrypted_receive() -> Message:
                nonlocal sent_body
                if not sent_body:
                    sent_body = True
                    return {"type": "http.request", "body": decrypted_body, "more_body": False}
                return {"type": "http.request", "body": b"", "more_body": False}

            downstream_receive = _decrypted_receive

        response_start: Message | None = None
        should_encrypt_response = False
        response_chunks: list[bytes] = []

        async def _encrypting_send(message: Message) -> None:
            nonlocal response_start, should_encrypt_response
            if message["type"] == "http.response.start":
                status_code = int(message.get("status", 200))
                resp_headers = list(message.get("headers") or [])
                content_type = _get_header(resp_headers, b"content-type")
                disposition = _get_header(resp_headers, b"content-disposition").lower()
                if (
                    req_encrypted
                    and status_code not in _NO_BODY_STATUSES
                    and _is_json_content_type(content_type)
                    and "attachment" not in disposition
                ):
                    should_encrypt_response = True
                    response_start = message
                    return
                await send(message)
                return
            if message["type"] == "http.response.body":
                if not should_encrypt_response:
                    await send(message)
                    return
                chunk = message.get("body", b"")
                if chunk:
                    response_chunks.append(chunk)
                if message.get("more_body", False):
                    return
                raw_response = b"".join(response_chunks)
                assert response_start is not None
                if not raw_response:
                    await send(response_start)
                    await send({"type": "http.response.body", "body": b"", "more_body": False})
                    return
                encrypted_body = encrypt_json_bytes(raw_response, secret_key)
                await send(
                    {
                        **response_start,
                        "headers": _replace_headers(
                            list(response_start.get("headers") or []),
                            content_length=len(encrypted_body),
                            add_encrypted_header=True,
                        ),
                    }
                )
                await send({"type": "http.response.body", "body": encrypted_body, "more_body": False})
                return
            await send(message)

        await self.app(downstream_scope, downstream_receive, _encrypting_send)
