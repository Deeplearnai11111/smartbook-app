from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime

class ChapterBase(BaseModel):
    subject_id: int
    name: str = Field(..., min_length=2, max_length=200)
    description: Optional[str] = None
    order: int = Field(default=0, ge=0)

class ChapterCreate(ChapterBase):
    pass

class ChapterUpdate(BaseModel):
    name: Optional[str] = Field(None, min_length=2, max_length=200)
    description: Optional[str] = None
    order: Optional[int] = Field(None, ge=0)

class ChapterResponse(ChapterBase):
    id: int
    created_at: datetime
    updated_at: Optional[datetime]
    
    class Config:
        from_attributes = True
