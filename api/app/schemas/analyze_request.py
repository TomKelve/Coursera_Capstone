"""Request schema placeholder for analyze endpoint."""
from pydantic import BaseModel


class AnalyzeRequest(BaseModel):
    image_b64: str
    reference_object: str | None = None
