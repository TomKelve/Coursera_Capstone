"""FastAPI application entrypoint for Calorie-BR AI."""
from __future__ import annotations

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.routers import analyze, feedback, history, insights

app = FastAPI(title="Calorie-BR AI API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(analyze.router)
app.include_router(feedback.router)
app.include_router(history.router)
app.include_router(insights.router)


@app.get("/health", tags=["system"])
def health() -> dict:
    """Simple health endpoint."""

    return {"status": "ok"}
