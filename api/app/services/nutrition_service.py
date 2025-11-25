"""Mock nutrition utilities for calorie estimation."""
from __future__ import annotations

from app.schemas.analyze_response import Macros

MOCK_DB_PER_100G: dict[str, Macros] = {
    "arroz branco": Macros(p=2.5, c=28.0, f=0.3),
    "feijão carioca": Macros(p=8.0, c=23.0, f=0.9),
    "frango grelhado": Macros(p=27.0, c=0.0, f=3.0),
}


def _resolve_macros(label: str) -> Macros:
    return MOCK_DB_PER_100G.get(label, Macros(p=5.0, c=10.0, f=3.0))


def calc_macros(label: str, grams: float) -> Macros:
    """Calculate macros for a given food and weight."""

    macros_100g = _resolve_macros(label)
    factor = grams / 100.0
    return Macros(
        p=round(macros_100g.p * factor, 2),
        c=round(macros_100g.c * factor, 2),
        f=round(macros_100g.f * factor, 2),
    )


def calc_kcal(label: str, grams: float) -> float:
    """Estimate calories using macros conversion."""

    macros = calc_macros(label, grams)
    kcal = macros.p * 4 + macros.c * 4 + macros.f * 9
    return round(kcal, 1)
