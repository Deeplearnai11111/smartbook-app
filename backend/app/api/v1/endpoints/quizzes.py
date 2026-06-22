from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List
from app.db.database import get_db
from app.core.deps import get_current_admin, get_current_student, get_current_user
from app.models.quiz import Quiz, Question, Answer, QuizResult
from app.models.chapter import Chapter
from app.models.user import User
from app.schemas.quiz_schema import QuizCreate, QuizUpdate, QuizResponse, QuestionCreate, QuestionResponse, QuizAttempt, QuizResultResponse, AnswerSubmit
from app.services.quiz_service import QuizService

router = APIRouter()

@router.post("/", response_model=QuizResponse)
def create_quiz(
    quiz_data: QuizCreate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Create a new quiz (Admin only)."""
    # Check if chapter exists
    if not db.query(Chapter).filter(Chapter.id == quiz_data.chapter_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Chapter not found"
        )
    
    db_quiz = Quiz(**quiz_data.model_dump(), created_by=current_user.id)
    db.add(db_quiz)
    db.commit()
    db.refresh(db_quiz)
    
    return db_quiz

@router.get("/", response_model=List[QuizResponse])
def get_quizzes(
    chapter_id: int = None,
    skip: int = 0,
    limit: int = 100,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get all quizzes, optionally filtered by chapter."""
    query = db.query(Quiz)
    if chapter_id:
        query = query.filter(Quiz.chapter_id == chapter_id)
    quizzes = query.offset(skip).limit(limit).all()
    return quizzes

@router.get("/{quiz_id}", response_model=QuizResponse)
def get_quiz(
    quiz_id: int,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get a specific quiz by ID."""
    db_quiz = db.query(Quiz).filter(Quiz.id == quiz_id).first()
    if not db_quiz:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Quiz not found"
        )
    return db_quiz

@router.put("/{quiz_id}", response_model=QuizResponse)
def update_quiz(
    quiz_id: int,
    quiz_data: QuizUpdate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Update a quiz (Admin only)."""
    db_quiz = db.query(Quiz).filter(Quiz.id == quiz_id).first()
    if not db_quiz:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Quiz not found"
        )
    
    for field, value in quiz_data.model_dump(exclude_unset=True).items():
        setattr(db_quiz, field, value)
    
    db.commit()
    db.refresh(db_quiz)
    
    return db_quiz

@router.delete("/{quiz_id}")
def delete_quiz(
    quiz_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Delete a quiz (Admin only)."""
    db_quiz = db.query(Quiz).filter(Quiz.id == quiz_id).first()
    if not db_quiz:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Quiz not found"
        )
    
    db.delete(db_quiz)
    db.commit()
    
    return {"message": "Quiz deleted successfully"}

@router.post("/{quiz_id}/questions", response_model=QuestionResponse)
def create_question(
    quiz_id: int,
    question_data: QuestionCreate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Add a question to a quiz (Admin only)."""
    # Check if quiz exists
    if not db.query(Quiz).filter(Quiz.id == quiz_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Quiz not found"
        )
    
    db_question = Question(**question_data.model_dump())
    db.add(db_question)
    db.commit()
    db.refresh(db_question)
    
    return db_question

@router.post("/{quiz_id}/attempt", response_model=QuizResultResponse)
def attempt_quiz(
    quiz_id: int,
    attempt: QuizAttempt,
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Submit a quiz attempt (Student only)."""
    # Check if quiz exists
    db_quiz = db.query(Quiz).filter(Quiz.id == quiz_id).first()
    if not db_quiz:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Quiz not found"
        )
    
    if not db_quiz.is_active:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Quiz is not active"
        )
    
    # Calculate results using service
    quiz_service = QuizService(db)
    result = quiz_service.calculate_quiz_result(
        quiz_id=quiz_id,
        student_id=current_user.id,
        answers=attempt.answers,
        time_taken=attempt.time_taken
    )
    
    return result

@router.get("/{quiz_id}/results", response_model=List[QuizResultResponse])
def get_quiz_results(
    quiz_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Get all results for a quiz (Admin only)."""
    results = db.query(QuizResult).filter(QuizResult.quiz_id == quiz_id).all()
    return results

@router.get("/results/my", response_model=List[QuizResultResponse])
def get_my_results(
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Get current student's quiz results."""
    results = db.query(QuizResult).filter(QuizResult.student_id == current_user.id).all()
    return results
