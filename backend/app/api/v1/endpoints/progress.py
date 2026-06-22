from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List
from app.db.database import get_db
from app.core.deps import get_current_student, get_current_user
from app.models.progress import Progress, Bookmark
from app.models.book import Book
from app.models.user import User
from app.schemas.progress_schema import ProgressUpdate, ProgressResponse, BookmarkCreate, BookmarkResponse

router = APIRouter()

@router.get("/", response_model=List[ProgressResponse])
def get_progress(
    book_id: int = None,
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Get current student's reading progress."""
    query = db.query(Progress).filter(Progress.student_id == current_user.id)
    if book_id:
        query = query.filter(Progress.book_id == book_id)
    progress = query.all()
    return progress

@router.put("/{progress_id}", response_model=ProgressResponse)
def update_progress(
    progress_id: int,
    progress_data: ProgressUpdate,
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Update reading progress."""
    db_progress = db.query(Progress).filter(
        Progress.id == progress_id,
        Progress.student_id == current_user.id
    ).first()
    
    if not db_progress:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Progress not found"
        )
    
    for field, value in progress_data.model_dump(exclude_unset=True).items():
        setattr(db_progress, field, value)
    
    db.commit()
    db.refresh(db_progress)
    
    return db_progress

@router.post("/bookmarks", response_model=BookmarkResponse)
def create_bookmark(
    bookmark_data: BookmarkCreate,
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Create a bookmark."""
    # Check if book exists
    if not db.query(Book).filter(Book.id == bookmark_data.book_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Book not found"
        )
    
    db_bookmark = Bookmark(**bookmark_data.model_dump())
    db.add(db_bookmark)
    db.commit()
    db.refresh(db_bookmark)
    
    return db_bookmark

@router.get("/bookmarks", response_model=List[BookmarkResponse])
def get_bookmarks(
    book_id: int = None,
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Get current student's bookmarks."""
    query = db.query(Bookmark).filter(Bookmark.student_id == current_user.id)
    if book_id:
        query = query.filter(Bookmark.book_id == book_id)
    bookmarks = query.all()
    return bookmarks

@router.delete("/bookmarks/{bookmark_id}")
def delete_bookmark(
    bookmark_id: int,
    current_user: User = Depends(get_current_student),
    db: Session = Depends(get_db)
):
    """Delete a bookmark."""
    db_bookmark = db.query(Bookmark).filter(
        Bookmark.id == bookmark_id,
        Bookmark.student_id == current_user.id
    ).first()
    
    if not db_bookmark:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Bookmark not found"
        )
    
    db.delete(db_bookmark)
    db.commit()
    
    return {"message": "Bookmark deleted successfully"}
