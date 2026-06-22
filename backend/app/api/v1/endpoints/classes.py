from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session
from typing import List
from app.db.database import get_db
from app.core.deps import get_current_admin, get_current_user
from app.models.class_model import Class, ClassStudent
from app.models.user import User
from app.schemas.class_schema import ClassCreate, ClassUpdate, ClassResponse, ClassStudentCreate, ClassStudentResponse

router = APIRouter()

@router.post("/", response_model=ClassResponse)
def create_class(
    class_data: ClassCreate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Create a new class (Admin only)."""
    # Check if code already exists
    if db.query(Class).filter(Class.code == class_data.code).first():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Class code already exists"
        )
    
    db_class = Class(
        **class_data.model_dump(),
        created_by=current_user.id
    )
    
    db.add(db_class)
    db.commit()
    db.refresh(db_class)
    
    return db_class

@router.get("/", response_model=List[ClassResponse])
def get_classes(
    skip: int = 0,
    limit: int = 100,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get all classes."""
    classes = db.query(Class).offset(skip).limit(limit).all()
    return classes

@router.get("/{class_id}", response_model=ClassResponse)
def get_class(
    class_id: int,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get a specific class by ID."""
    db_class = db.query(Class).filter(Class.id == class_id).first()
    if not db_class:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Class not found"
        )
    return db_class

@router.put("/{class_id}", response_model=ClassResponse)
def update_class(
    class_id: int,
    class_data: ClassUpdate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Update a class (Admin only)."""
    db_class = db.query(Class).filter(Class.id == class_id).first()
    if not db_class:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Class not found"
        )
    
    for field, value in class_data.model_dump(exclude_unset=True).items():
        setattr(db_class, field, value)
    
    db.commit()
    db.refresh(db_class)
    
    return db_class

@router.delete("/{class_id}")
def delete_class(
    class_id: int,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Delete a class (Admin only)."""
    db_class = db.query(Class).filter(Class.id == class_id).first()
    if not db_class:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Class not found"
        )
    
    db.delete(db_class)
    db.commit()
    
    return {"message": "Class deleted successfully"}

@router.post("/enroll", response_model=ClassStudentResponse)
def enroll_student(
    enrollment: ClassStudentCreate,
    current_user: User = Depends(get_current_admin),
    db: Session = Depends(get_db)
):
    """Enroll a student in a class (Admin only)."""
    # Check if class exists
    if not db.query(Class).filter(Class.id == enrollment.class_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Class not found"
        )
    
    # Check if student exists
    if not db.query(User).filter(User.id == enrollment.student_id).first():
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Student not found"
        )
    
    # Check if already enrolled
    if db.query(ClassStudent).filter(
        ClassStudent.class_id == enrollment.class_id,
        ClassStudent.student_id == enrollment.student_id
    ).first():
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Student already enrolled in this class"
        )
    
    db_enrollment = ClassStudent(**enrollment.model_dump())
    db.add(db_enrollment)
    db.commit()
    db.refresh(db_enrollment)
    
    return db_enrollment
