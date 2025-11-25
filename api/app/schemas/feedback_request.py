"""Schema for user feedback on meal items."""
from __future__ import annotations

from datetime import datetime

from pydantic import BaseModel


class FeedbackRequest(BaseModel):
    """User feedback payload to refine predictions."""

    meal_item_id: str
    grams_user: float | None = None
    accepted_label: str | None = None
    mask_delta: dict | None = None
    timestamp: datetime
