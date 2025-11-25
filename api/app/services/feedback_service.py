"""Mock feedback persistence service."""
from __future__ import annotations

from app.db.supabase_client import get_supabase
from app.schemas.feedback_request import FeedbackRequest


def save_feedback(feedback: FeedbackRequest) -> dict:
    """Persist feedback to Supabase if configured, otherwise no-op."""

    supabase = get_supabase()
    payload = feedback.model_dump()
    if supabase is None:
        return {"saved": False, "provider": "none", "payload": payload}

    try:
        response = supabase.table("meal_feedback").insert(payload).execute()
        return {"saved": True, "provider": "supabase", "response": str(response)}
    except Exception as exc:  # pragma: no cover - best-effort mock
        return {"saved": False, "provider": "supabase", "error": str(exc)}
