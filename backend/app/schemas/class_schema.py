from pydantic import BaseModel, Field
from typing import Optional, List
from datetime import datetime

class ClassBase(BaseModel):
    name: str = Field(..., min_length=2, max_length=100)
    description: Optional[str] = None
    code: str = Field(..., min_length=3, max_length=20)

class ClassCreate(ClassBase):
    pass

class ClassUpdate(BaseModel):
    name: Optional[str] = Field(None, min_length=2, max_length=100)
    description: Optional[str] = None
    code: Optional[str] = Field(None, min_length=3, max_length=20)

class ClassResponse(ClassBase):
    id: int
    created_by: Optional[int]
    created_at: datetime
    updated_at: Optional[datetime]
    
    class Config:
        from_attributes = True

class ClassStudentCreate(BaseModel):
    class_id: int
    student_id: int

class ClassStudentResponse(BaseModel):
    id: int
    class_id: int
    student_id: int
    enrolled_at: datetime
    
    class Config:
        from_attributes = True
