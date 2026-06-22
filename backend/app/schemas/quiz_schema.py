from pydantic import BaseModel, Field
from typing import Optional, List, Any
from datetime import datetime
from app.models.quiz import QuestionType, DifficultyLevel

class QuizBase(BaseModel):
    chapter_id: int
    title: str = Field(..., min_length=2, max_length=200)
    description: Optional[str] = None
    question_count: int = Field(default=10, ge=1, le=50)
    time_limit: int = Field(default=30, ge=5, le=180)
    passing_score: int = Field(default=60, ge=0, le=100)
    negative_marking: bool = False
    negative_mark_value: float = Field(default=0.25, ge=0, le=1)
    difficulty: DifficultyLevel = DifficultyLevel.MEDIUM

class QuizCreate(QuizBase):
    pass

class QuizUpdate(BaseModel):
    title: Optional[str] = Field(None, min_length=2, max_length=200)
    description: Optional[str] = None
    question_count: Optional[int] = Field(None, ge=1, le=50)
    time_limit: Optional[int] = Field(None, ge=5, le=180)
    passing_score: Optional[int] = Field(None, ge=0, le=100)
    negative_marking: Optional[bool] = None
    negative_mark_value: Optional[float] = Field(None, ge=0, le=1)
    difficulty: Optional[DifficultyLevel] = None
    is_active: Optional[bool] = None

class QuizResponse(QuizBase):
    id: int
    is_active: bool
    created_by: Optional[int]
    created_at: datetime
    updated_at: Optional[datetime]
    
    class Config:
        from_attributes = True

class QuestionBase(BaseModel):
    quiz_id: int
    question_text: str = Field(..., min_length=5)
    question_type: QuestionType
    options: Optional[str] = None  # JSON string
    correct_answer: str
    explanation: Optional[str] = None
    marks: int = Field(default=1, ge=1)
    order: int = Field(default=0, ge=0)

class QuestionCreate(QuestionBase):
    pass

class QuestionResponse(QuestionBase):
    id: int
    
    class Config:
        from_attributes = True

class AnswerSubmit(BaseModel):
    question_id: int
    student_answer: str

class QuizAttempt(BaseModel):
    quiz_id: int
    answers: List[AnswerSubmit]
    time_taken: int  # in seconds

class QuizResultResponse(BaseModel):
    id: int
    quiz_id: int
    student_id: int
    total_questions: int
    correct_answers: int
    wrong_answers: int
    unattempted: int
    total_marks: int
    obtained_marks: int
    percentage: int
    status: str
    time_taken: int
    attempted_at: datetime
    
    class Config:
        from_attributes = True
