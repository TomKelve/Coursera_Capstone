"""Pydantic schemas for analysis responses."""
from __future__ import annotations

from pydantic import BaseModel, Field


class Macros(BaseModel):
    """Macronutrient composition in grams."""

    p: float = Field(..., description="Protein grams")
    c: float = Field(..., description="Carbohydrate grams")
    f: float = Field(..., description="Fat grams")


class MealItem(BaseModel):
    """Detected meal item with nutrition estimation."""

    label: str
    confidence: float = Field(..., ge=0.0, le=1.0)
    mask_polygon: list[list[float]]
    grams_estimated: float
    kcal: float
    macros: Macros


class ReferenceObject(BaseModel):
    """Reference object used for scale estimation."""

    type: str
    bbox: list[int]
    scale_cm_per_px: float


class AnalyzeResponse(BaseModel):
    """Response body returned by analysis endpoints."""

    items: list[MealItem]
    reference_object: ReferenceObject | None = None
