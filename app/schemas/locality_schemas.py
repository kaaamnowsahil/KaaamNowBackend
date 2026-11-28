"""Whether a business may post a shift or Live Work in a locality."""

from __future__ import annotations

from pydantic import BaseModel, Field


class LocalityPostingGate(BaseModel):
    allowed: bool
    registered_workers: int
    required_workers: int
    radius_km: float
    message: str | None = Field(
        default=None,
        description="Shown when posting is blocked until enough workers register nearby.",
    )
