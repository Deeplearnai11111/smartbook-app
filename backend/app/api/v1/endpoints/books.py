from fastapi import APIRouter, Depends, HTTPException, status, UploadFile, File
from sqlalchemy.orm import Session
from typing import List
import os
import uuid
from app.db.database import get_db
from app.core.deps import get_current_admin, get_current_user
from app.models.book import Book
from app.models.chapter import Chapter
from app.models.user import User
from app.schemas.book_schema import BookCreate, BookUpdate, BookResponse
from app.core.config import settings

router = APIRouter()

@router.post("/", response_model=BookResponse)
def create_book(
    book_data: BookCreate,
    file: UploadFile = File(...),
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Create a new book with PDF upload (Admin only)."""
    # Check if chapter exists
    if not db.query(Chapter).filter(Chapter.id == book_data.chapter_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Chapter not found"
        )
    
    # Validate file type
    if file.content_type != "application/pdf":
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Only PDF files are allowed"
        )
    
    # Validate file size
    file_size = 0
    file_content = file.file.read()
    file_size = len(file_content)
    
    if file_size > settings.MAX_FILE_SIZE:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail=f"File size exceeds maximum limit of {settings.MAX_FILE_SIZE / (1024*1024)}MB"
        )
    
    # Save file
    file_extension = os.path.splitext(file.filename)[1]
    unique_filename = f"{uuid.uuid4()}{file_extension}"
    file_path = os.path.join(settings.UPLOAD_DIR, "pdfs", unique_filename)
    
    os.makedirs(os.path.dirname(file_path), exist_ok=True)
    
    with open(file_path, "wb") as f:
        f.write(file_content)
    
    # Create book record
    db_book = Book(
        **book_data.model_dump(),
        file_path=file_path,
        file_size=file_size,
        file_name=file.filename,
        mime_type=file.content_type,
        uploaded_by=current_user.id
    )
    
    db.add(db_book)
    db.commit()
    db.refresh(db_book)
    
    return db_book

@router.get("/", response_model=List[BookResponse])
def get_books(
    chapter_id: int = None,
    skip: int = 0,
    limit: int = 100,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get all books, optionally filtered by chapter."""
    query = db.query(Book)
    if chapter_id:
        query = query.filter(Book.chapter_id == chapter_id)
    books = query.offset(skip).limit(limit).all()
    return books

@router.get("/{book_id}", response_model=BookResponse)
def get_book(
    book_id: int,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get a specific book by ID."""
    db_book = db.query(Book).filter(Book.id == book_id).first()
    if not db_book:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Book not found"
        )
    return db_book

@router.put("/{book_id}", response_model=BookResponse)
def update_book(
    book_id: int,
    book_data: BookUpdate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Update a book (Admin only)."""
    db_book = db.query(Book).filter(Book.id == book_id).first()
    if not db_book:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Book not found"
        )
    
    for field, value in book_data.model_dump(exclude_unset=True).items():
        setattr(db_book, field, value)
    
    db.commit()
    db.refresh(db_book)
    
    return db_book

@router.delete("/{book_id}")
def delete_book(
    book_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Delete a book (Admin only)."""
    db_book = db.query(Book).filter(Book.id == book_id).first()
    if not db_book:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Book not found"
        )
    
    # Delete file
    if os.path.exists(db_book.file_path):
        os.remove(db_book.file_path)
    
    db.delete(db_book)
    db.commit()
    
    return {"message": "Book deleted successfully"}
