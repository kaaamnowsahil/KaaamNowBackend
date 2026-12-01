import json

import pytest

from app.security.payload_crypto import (
    PayloadDecryptionError,
    decrypt_payload_envelope,
    encrypt_json_bytes,
)


def test_payload_roundtrip_hides_the_plaintext() -> None:
    secret = "test-secret"
    raw = b'{"phone":"+919999999999"}'
    envelope = encrypt_json_bytes(raw, secret)

    assert b"+919999999999" not in envelope
    assert decrypt_payload_envelope(envelope, secret) == raw
    assert json.loads(envelope)["payload"]


def test_payload_rejects_the_wrong_key() -> None:
    envelope = encrypt_json_bytes(b"{}", "right-key")
    with pytest.raises(PayloadDecryptionError):
        decrypt_payload_envelope(envelope, "wrong-key")
