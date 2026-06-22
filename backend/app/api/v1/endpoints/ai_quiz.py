from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List
from app.db.database import get_db
from app.core.deps import get_current_admin
from app.models.user import User
from app.models.quiz import Quiz, Question
from app.models.chapter import Chapter
from app.schemas.quiz_schema import QuestionCreate, QuestionResponse
from app.services.ai_quiz_service import AIQuizService
from app.services.pdf_service import PDFService
from pydantic import BaseModel

router = APIRouter()

class GenerateQuizRequest(BaseModel):
    book_id: int
    chapter_id: int
    question_count: int = 10
    difficulty: str = "medium"
    question_types: List[str] = ["multiple_choice", "true_false", "fill_in_blank"]

@router.post("/generate")
def generate_quiz(
    request: GenerateQuizRequest,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Generate quiz questions using AI from a PDF book."""
    
    # Check if chapter exists
    chapter = db.query(Chapter).filter(Chapter.id == request.chapter_id).first()
    if not chapter:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Chapter not found"
        )
    
    # Get book file path (you need to fetch this from the book model)
    # For now, we'll assume you have a way to get the file path
    # book = db.query(Book).filter(Book.id == request.book_id).first()
    # file_path = book.file_path
    
    # Extract text from PDF
    pdf_service = PDFService()
    # pdf_content = pdf_service.extract_text_from_pdf(file_path)
    
    # For demo purposes, use sample content
    pdf_content = """
    Chemical Reactions
    A chemical reaction is a process that leads to the transformation of one set of chemical substances to another. 
    Chemical reactions involve the breaking and forming of chemical bonds.
    
    Types of Chemical Reactions:
    1. Combination Reaction: Two or more substances combine to form a single product.
    2. Decomposition Reaction: A single compound breaks down into two or more simpler substances.
    3. Displacement Reaction: An element displaces another element in a compound.
    4. Double Displacement Reaction: Two compounds exchange ions to form two new compounds.
    
    The chemical formula for water is H2O.
    The chemical formula for carbon dioxide is CO2.
    The chemical formula for sodium chloride is NaCl.
    """
    
    # Generate quiz using AI
    ai_service = AIQuizService()
    result = ai_service.generate_quiz_from_pdf(
        pdf_content=pdf_content,
        chapter_name=chapter.name,
        question_count=request.question_count,
        difficulty=request.difficulty,
        question_types=request.question_types
    )
    
    if not result["success"]:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Failed to generate quiz: {result.get('error', 'Unknown error')}"
        )
    
    # Create quiz record
    quiz = Quiz(
        chapter_id=request.chapter_id,
        title=f"{chapter.name} Quiz",
        question_count=len(result["questions"]),
        difficulty=request.difficulty,
        created_by=current_user.id
    )
    
    db.add(quiz)
    db.flush()
    
    # Add questions to quiz
    for q_data in result["questions"]:
        question = Question(
            quiz_id=quiz.id,
            question_text=q_data["question_text"],
            question_type=q_data["question_type"],
            options=str(q_data.get("options", [])),
            correct_answer=q_data["correct_answer"],
            explanation=q_data.get("explanation"),
            marks=q_data.get("marks", 1)
        )
        db.add(question)
    
    db.commit()
    
    return {
        "message": "Quiz generated successfully",
        "quiz_id": quiz.id,
        "question_count": len(result["questions"]),
        "questions": result["questions"]
    }
