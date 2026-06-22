from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime

class ProgressBase(BaseModel):
    student_id: int
    book_id: int
    last_page_read: int = Field(default=1, ge=1)
    total_pages: Optional[int] = Field(None, ge=1)
    completion_percentage: float = Field(default=0.0, ge=0, le=100)
    reading_time: int = Field(default=0, ge=0)

class ProgressUpdate(BaseModel):
    last_page_read: Optional[int] = Field(None, ge=1)
    total_pages: Optional[int] = Field(None, ge=1)
    completion_percentage: Optional[float] = Field(None, ge=0, le=100)
    reading_time: Optional[int] = Field(None, ge=0)

class ProgressResponse(ProgressBase):
    id: int
    last_read_at: datetime
    created_at: datetime
    updated_at: Optional[datetime]
    
    class Config:
        from_attributes = True

class BookmarkBase(BaseModel):
    student_id: int
    book_id: int
    page_number: int = Field(..., ge=1)
    title: Optional[str] = None
    note: Optional[str] = None

class BookmarkCreate(BookmarkBase):
    pass

class BookmarkResponse(BookmarkBase):
    id: int
    created_at: datetime
    
    class Config:
        from_attributes = True
