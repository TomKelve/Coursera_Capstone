"""Placeholder predictor for calorie estimation."""


def predict(image_path: str) -> dict:
    """Return a dummy prediction."""
    return {"image": image_path, "calories": None, "confidence": None}
