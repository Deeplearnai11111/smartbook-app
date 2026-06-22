from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from sqlalchemy import func
from typing import List, Dict, Any
from app.db.database import get_db
from app.core.deps import get_current_admin
from app.models.user import User
from app.models.book import Book
from app.models.quiz import QuizResult
from app.models.progress import Progress
from app.models.class_model import Class, ClassStudent

router = APIRouter()

@router.get("/dashboard")
def get_admin_dashboard(
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Get admin dashboard statistics."""
    total_students = db.query(User).filter(User.role == "student").count()
    total_classes = db.query(Class).count()
    total_books = db.query(Book).count()
    total_quizzes = db.query(QuizResult).count()
    
    return {
        "total_students": total_students,
        "total_classes": total_classes,
        "total_books": total_books,
        "total_quizzes": total_quizzes,
    }

@router.get("/students")
def get_all_students(
    skip: int = 0,
    limit: int = 100,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Get all students with their progress."""
    students = db.query(User).filter(User.role == "student").offset(skip).limit(limit).all()
    return students

@router.get("/students/{student_id}/progress")
def get_student_progress(
    student_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Get detailed progress for a specific student."""
    # Check if student exists
    student = db.query(User).filter(User.id == student_id).first()
    if not student:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Student not found"
        )
    
    # Get progress
    progress = db.query(Progress).filter(Progress.student_id == student_id).all()
    
    # Get quiz results
    quiz_results = db.query(QuizResult).filter(QuizResult.student_id == student_id).all()
    
    # Calculate statistics
    total_books_read = len(set([p.book_id for p in progress]))
    total_quizzes_attempted = len(quiz_results)
    avg_score = sum([r.percentage for r in quiz_results]) / len(quiz_results) if quiz_results else 0
    
    return {
        "student": student,
        "progress": progress,
        "quiz_results": quiz_results,
        "statistics": {
            "total_books_read": total_books_read,
            "total_quizzes_attempted": total_quizzes_attempted,
            "average_score": round(avg_score, 2)
        }
    }

@router.get("/reports/class/{class_id}")
def get_class_report(
    class_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Generate report for a specific class."""
    # Get all students in class
    class_students = db.query(ClassStudent).filter(ClassStudent.class_id == class_id).all()
    student_ids = [cs.student_id for cs in class_students]
    
    # Get quiz results for these students
    quiz_results = db.query(QuizResult).filter(QuizResult.student_id.in_(student_ids)).all()
    
    # Calculate statistics
    total_attempts = len(quiz_results)
    avg_score = sum([r.percentage for r in quiz_results]) / len(quiz_results) if quiz_results else 0
    pass_count = sum([1 for r in quiz_results if r.status == "pass"])
    
    return {
        "class_id": class_id,
        "total_students": len(student_ids),
        "total_quiz_attempts": total_attempts,
        "average_score": round(avg_score, 2),
        "pass_count": pass_count,
        "pass_rate": round((pass_count / total_attempts * 100) if total_attempts > 0 else 0, 2),
        "quiz_results": quiz_results
    }
