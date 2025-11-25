"""Mock inference service for calorie estimation."""
from __future__ import annotations

import random

from app.schemas.analyze_response import AnalyzeResponse, Macros, MealItem, ReferenceObject
from app.services.nutrition_service import calc_kcal, calc_macros
from app.services.reference_detector import detect_reference


class InferenceService:
    """Service responsible for running model inference (mocked)."""

    def __init__(self) -> None:
        self._labels = ["arroz branco", "feijão carioca", "frango grelhado"]

    def analyze_image(self, file_bytes: bytes) -> AnalyzeResponse:
        """Analyze an image and return a mocked response."""
        return self._build_mock_response(file_bytes)

    def analyze_video(self, file_bytes: bytes) -> AnalyzeResponse:
        """Analyze a short video and return a mocked response."""
        return self._build_mock_response(file_bytes)

    def _build_mock_response(self, file_bytes: bytes) -> AnalyzeResponse:
        del file_bytes  # unused in mock
        items = [self._make_item(label) for label in self._labels]
        reference = detect_reference(file_bytes)
        return AnalyzeResponse(items=items, reference_object=reference)

    def _make_item(self, label: str) -> MealItem:
        confidence = round(random.uniform(0.75, 0.95), 2)
        grams = random.choice([90.0, 120.0, 150.0])
        macros = calc_macros(label, grams)
        kcal = calc_kcal(label, grams)
        polygon = self._square_polygon(len(label) + 20)
        return MealItem(
            label=label,
            confidence=confidence,
            mask_polygon=polygon,
            grams_estimated=grams,
            kcal=kcal,
            macros=macros,
        )

    @staticmethod
    def _square_polygon(size: int) -> list[list[float]]:
        half = size / 2
        return [
            [-half, -half],
            [half, -half],
            [half, half],
            [-half, half],
        ]
