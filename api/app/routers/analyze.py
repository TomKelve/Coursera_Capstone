"""Analyze endpoints for images and videos."""
from __future__ import annotations

from fastapi import APIRouter, File, UploadFile

from app.schemas.analyze_response import AnalyzeResponse
from app.services.inference_service import InferenceService

router = APIRouter(tags=["analyze"])
_service = InferenceService()


@router.post("/analyze", response_model=AnalyzeResponse)
async def analyze_image(file: UploadFile = File(...)) -> AnalyzeResponse:
    """Analyze an uploaded image and return nutrition estimation."""

    contents = await file.read()
    return _service.analyze_image(contents)


@router.post("/analyze-video", response_model=AnalyzeResponse)
async def analyze_video(file: UploadFile = File(...)) -> AnalyzeResponse:
    """Analyze an uploaded short video and return nutrition estimation."""

    contents = await file.read()
    return _service.analyze_video(contents)
