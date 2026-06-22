from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime

class BookBase(BaseModel):
    chapter_id: int
    name: str = Field(..., min_length=2, max_length=200)
    description: Optional[str] = None

class BookCreate(BookBase):
    pass

class BookUpdate(BaseModel):
    name: Optional[str] = Field(None, min_length=2, max_length=200)
    description: Optional[str] = None

class BookResponse(BookBase):
    id: int
    file_path: str
    file_size: Optional[int]
    file_name: Optional[str]
    mime_type: Optional[str]
    pages: Optional[int]
    uploaded_by: Optional[int]
    created_at: datetime
    updated_at: Optional[datetime]
    
    class Config:
        from_attributes = True
