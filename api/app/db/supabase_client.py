"""Supabase client helper (mock-friendly)."""
from __future__ import annotations

import os
from typing import Any

try:  # pragma: no cover - optional dependency
    from supabase import create_client, Client  # type: ignore
except Exception:  # pragma: no cover - dependency optional
    Client = Any  # type: ignore
    create_client = None  # type: ignore


def get_supabase() -> Any:
    """Create a Supabase client if credentials are configured."""

    url = os.getenv("SUPABASE_URL")
    key = os.getenv("SUPABASE_KEY")
    if not url or not key:
        return None

    if create_client is None:
        return None

    try:
        return create_client(url, key)
    except Exception:
        return None
