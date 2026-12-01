"""AES-256-GCM payload encryption shared with the browser Web Crypto API.

Wire format:
- Key: SHA-256(utf8(secret)) -> 32 bytes.
- IV: 12 random bytes.
- Ciphertext: AES-256-GCM with the 16-byte tag appended.
- Envelope: {"payload": base64(iv || ciphertext || tag)}.
"""

from __future__ import annotations

import base64
import hashlib
import json
import os
from functools import lru_cache
from typing import Final

from cryptography.exceptions import InvalidTag
from cryptography.hazmat.primitives.ciphers.aead import AESGCM

HEADER_ENCRYPTED: Final[str] = "X-Encrypted"
HEADER_ENCRYPTED_VALUE: Final[str] = "true"
PAYLOAD_FIELD: Final[str] = "payload"
_IV_LENGTH: Final[int] = 12
_TAG_LENGTH: Final[int] = 16


class PayloadDecryptionError(ValueError):
    """An incoming encrypted payload could not be decoded or authenticated."""


@lru_cache(maxsize=8)
def _aesgcm_for_secret(secret_key: str) -> AESGCM:
    return AESGCM(hashlib.sha256(secret_key.encode("utf-8")).digest())


def encrypt_bytes_to_token(plaintext: bytes, secret_key: str) -> str:
    if not secret_key:
        raise ValueError("API_SECRET_KEY is required when API encryption is on")
    iv = os.urandom(_IV_LENGTH)
    ciphertext = _aesgcm_for_secret(secret_key).encrypt(iv, plaintext, None)
    return base64.b64encode(iv + ciphertext).decode("ascii")


def decrypt_token_to_bytes(token: str, secret_key: str) -> bytes:
    if not secret_key:
        raise PayloadDecryptionError("API_SECRET_KEY is not configured")
    try:
        raw = base64.b64decode(token.strip(), validate=True)
    except Exception as exc:
        raise PayloadDecryptionError("Invalid base64 encrypted payload") from exc
    if len(raw) < _IV_LENGTH + _TAG_LENGTH:
        raise PayloadDecryptionError("Encrypted payload is truncated")
    try:
        return _aesgcm_for_secret(secret_key).decrypt(raw[:_IV_LENGTH], raw[_IV_LENGTH:], None)
    except InvalidTag as exc:
        raise PayloadDecryptionError("Failed to authenticate encrypted payload") from exc


def encrypt_json_bytes(raw_json_bytes: bytes, secret_key: str) -> bytes:
    token = encrypt_bytes_to_token(raw_json_bytes, secret_key)
    return json.dumps({PAYLOAD_FIELD: token}, separators=(",", ":")).encode("utf-8")


def decrypt_payload_envelope(raw_body: bytes, secret_key: str) -> bytes:
    try:
        envelope = json.loads(raw_body.decode("utf-8"))
    except Exception as exc:
        raise PayloadDecryptionError("Encrypted request body must be valid JSON") from exc
    if not isinstance(envelope, dict) or not isinstance(envelope.get(PAYLOAD_FIELD), str):
        raise PayloadDecryptionError("Encrypted request body must contain a string 'payload' field")
    return decrypt_token_to_bytes(envelope[PAYLOAD_FIELD], secret_key)
