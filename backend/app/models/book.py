from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, BigInteger
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.db.database import Base

class Book(Base):
    __tablename__ = "books"
    
    id = Column(Integer, primary_key=True, index=True)
    chapter_id = Column(Integer, ForeignKey("chapters.id"), nullable=False)
    name = Column(String, nullable=False, index=True)
    description = Column(Text)
    file_path = Column(String, nullable=False)
    file_size = Column(BigInteger)
    file_name = Column(String)
    mime_type = Column(String)
    pages = Column(Integer)
    uploaded_by = Column(Integer, ForeignKey("users.id"))
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())
    
    # Relationships
    chapter = relationship("Chapter", back_populates="books")
    uploader = relationship("User")
    bookmarks = relationship("Bookmark", back_populates="book")
    progress = relationship("Progress", back_populates="book")
