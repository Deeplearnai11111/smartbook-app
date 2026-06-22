from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List
from app.db.database import get_db
from app.core.deps import get_current_admin, get_current_user
from app.models.chapter import Chapter
from app.models.subject import Subject
from app.models.user import User
from app.schemas.chapter_schema import ChapterCreate, ChapterUpdate, ChapterResponse

router = APIRouter()

@router.post("/", response_model=ChapterResponse)
def create_chapter(
    chapter_data: ChapterCreate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Create a new chapter (Admin only)."""
    # Check if subject exists
    if not db.query(Subject).filter(Subject.id == chapter_data.subject_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Subject not found"
        )
    
    db_chapter = Chapter(**chapter_data.model_dump())
    db.add(db_chapter)
    db.commit()
    db.refresh(db_chapter)
    
    return db_chapter

@router.get("/", response_model=List[ChapterResponse])
def get_chapters(
    subject_id: int = None,
    skip: int = 0,
    limit: int = 100,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get all chapters, optionally filtered by subject."""
    query = db.query(Chapter)
    if subject_id:
        query = query.filter(Chapter.subject_id == subject_id)
    chapters = query.order_by(Chapter.order).offset(skip).limit(limit).all()
    return chapters

@router.get("/{chapter_id}", response_model=ChapterResponse)
def get_chapter(
    chapter_id: int,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get a specific chapter by ID."""
    db_chapter = db.query(Chapter).filter(Chapter.id == chapter_id).first()
    if not db_chapter:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Chapter not found"
        )
    return db_chapter

@router.put("/{chapter_id}", response_model=ChapterResponse)
def update_chapter(
    chapter_id: int,
    chapter_data: ChapterUpdate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Update a chapter (Admin only)."""
    db_chapter = db.query(Chapter).filter(Chapter.id == chapter_id).first()
    if not db_chapter:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Chapter not found"
        )
    
    for field, value in chapter_data.model_dump(exclude_unset=True).items():
        setattr(db_chapter, field, value)
    
    db.commit()
    db.refresh(db_chapter)
    
    return db_chapter

@router.delete("/{chapter_id}")
def delete_chapter(
    chapter_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Delete a chapter (Admin only)."""
    db_chapter = db.query(Chapter).filter(Chapter.id == chapter_id).first()
    if not db_chapter:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Chapter not found"
        )
    
    db.delete(db_chapter)
    db.commit()
    
    return {"message": "Chapter deleted successfully"}
