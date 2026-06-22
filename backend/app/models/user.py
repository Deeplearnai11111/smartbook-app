from sqlalchemy import Column, Integer, String, Boolean, DateTime, Enum, ForeignKey
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.db.database import Base
import enum

class UserRole(str, enum.Enum):
    ADMIN = "admin"
    STUDENT = "student"

class User(Base):
    __tablename__ = "users"
    
    id = Column(Integer, primary_key=True, index=True)
    full_name = Column(String, nullable=False)
    email = Column(String, unique=True, index=True, nullable=False)
    mobile = Column(String, unique=True, index=True)
    password_hash = Column(String, nullable=False)
    role = Column(Enum(UserRole), default=UserRole.STUDENT)
    is_active = Column(Boolean, default=True)
    firebase_uid = Column(String, unique=True, index=True)
    profile_image = Column(String)
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())
    last_login = Column(DateTime(timezone=True))
    
    # Relationships
    classes = relationship("ClassStudent", back_populates="student")
    quiz_results = relationship("QuizResult", back_populates="student")
    progress = relationship("Progress", back_populates="student")
    bookmarks = relationship("Bookmark", back_populates="student")
    notifications = relationship("Notification", back_populates="user")
    leaderboard_entries = relationship("Leaderboard", back_populates="student")
    activity_logs = relationship("ActivityLog", back_populates="user")
