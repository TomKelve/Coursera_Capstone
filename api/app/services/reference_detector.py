"""Mock reference object detector."""
from __future__ import annotations

from app.schemas.analyze_response import ReferenceObject


def detect_reference(file_bytes: bytes) -> ReferenceObject | None:
    """Return a mocked reference object to approximate scale."""

    del file_bytes  # unused in mock
    return ReferenceObject(type="fork", bbox=[10, 20, 100, 200], scale_cm_per_px=0.023)
