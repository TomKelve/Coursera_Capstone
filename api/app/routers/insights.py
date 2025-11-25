"""Insights endpoints."""
from __future__ import annotations

from datetime import date, timedelta

from fastapi import APIRouter

router = APIRouter(prefix="/insights", tags=["insights"])


@router.get("")
async def list_insights() -> dict:
    """Return mocked weekly insights."""

    today = date.today()
    start = today - timedelta(days=6)
    return {
        "week": f"{start.isoformat()} to {today.isoformat()}",
        "total_kcal": 8900,
        "top_items": [
            {"label": "arroz branco", "times": 7},
            {"label": "feijão carioca", "times": 6},
            {"label": "frango grelhado", "times": 5},
        ],
        "tips": [
            "Inclua mais vegetais verdes no próximo prato.",
            "Mantenha hidratação adequada ao longo do dia.",
        ],
    }
