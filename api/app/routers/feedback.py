"""Feedback endpoints."""
from __future__ import annotations

from fastapi import APIRouter

from app.schemas.feedback_request import FeedbackRequest
from app.services.feedback_service import save_feedback

router = APIRouter(prefix="/feedback", tags=["feedback"])


@router.post("")
async def submit_feedback(payload: FeedbackRequest) -> dict:
    """Persist user feedback about detected meal items."""

    result = save_feedback(payload)
    return {"ok": bool(result.get("saved", False)), "details": result}
