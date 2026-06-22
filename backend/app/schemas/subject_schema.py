from pydantic import BaseModel, Field
from typing import Optional
from datetime import datetime

class SubjectBase(BaseModel):
    class_id: int
    name: str = Field(..., min_length=2, max_length=100)
    description: Optional[str] = None
    code: str = Field(..., min_length=3, max_length=20)

class SubjectCreate(SubjectBase):
    pass

class SubjectUpdate(BaseModel):
    name: Optional[str] = Field(None, min_length=2, max_length=100)
    description: Optional[str] = None
    code: Optional[str] = Field(None, min_length=3, max_length=20)

class SubjectResponse(SubjectBase):
    id: int
    created_at: datetime
    updated_at: Optional[datetime]
    
    class Config:
        from_attributes = True
