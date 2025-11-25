"""History endpoints."""
from __future__ import annotations

from datetime import datetime, timedelta

from fastapi import APIRouter

router = APIRouter(prefix="/history", tags=["history"])


@router.get("")
async def list_history() -> dict:
    """Return a mocked list of previous meal analyses."""

    now = datetime.utcnow()
    items = [
        {
            "id": "meal-1",
            "timestamp": (now - timedelta(hours=2)).isoformat() + "Z",
            "kcal": 540,
            "items": ["arroz branco", "feijão carioca", "frango grelhado"],
        },
        {
            "id": "meal-2",
            "timestamp": (now - timedelta(days=1, hours=1)).isoformat() + "Z",
            "kcal": 430,
            "items": ["arroz branco", "ovo cozido"],
        },
    ]
    return {"meals": items}
