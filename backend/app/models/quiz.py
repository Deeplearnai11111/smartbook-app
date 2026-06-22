from sqlalchemy import Column, Integer, String, DateTime, ForeignKey, Text, Enum, Boolean
from sqlalchemy.orm import relationship
from sqlalchemy.sql import func
from app.db.database import Base
import enum

class QuestionType(str, enum.Enum):
    MULTIPLE_CHOICE = "multiple_choice"
    TRUE_FALSE = "true_false"
    FILL_IN_BLANK = "fill_in_blank"
    MATCH_FOLLOWING = "match_following"
    SHORT_ANSWER = "short_answer"

class DifficultyLevel(str, enum.Enum):
    EASY = "easy"
    MEDIUM = "medium"
    HARD = "hard"

class Quiz(Base):
    __tablename__ = "quizzes"
    
    id = Column(Integer, primary_key=True, index=True)
    chapter_id = Column(Integer, ForeignKey("chapters.id"), nullable=False)
    title = Column(String, nullable=False, index=True)
    description = Column(Text)
    question_count = Column(Integer, default=10)
    time_limit = Column(Integer, default=30)  # in minutes
    passing_score = Column(Integer, default=60)  # percentage
    negative_marking = Column(Boolean, default=False)
    negative_mark_value = Column(Integer, default=0.25)
    difficulty = Column(Enum(DifficultyLevel), default=DifficultyLevel.MEDIUM)
    is_active = Column(Boolean, default=True)
    created_by = Column(Integer, ForeignKey("users.id"))
    created_at = Column(DateTime(timezone=True), server_default=func.now())
    updated_at = Column(DateTime(timezone=True), onupdate=func.now())
    
    # Relationships
    chapter = relationship("Chapter", back_populates="quizzes")
    questions = relationship("Question", back_populates="quiz")
    results = relationship("QuizResult", back_populates="quiz")
    creator = relationship("User")

class Question(Base):
    __tablename__ = "questions"
    
    id = Column(Integer, primary_key=True, index=True)
    quiz_id = Column(Integer, ForeignKey("quizzes.id"), nullable=False)
    question_text = Column(Text, nullable=False)
    question_type = Column(Enum(QuestionType), nullable=False)
    options = Column(Text)  # JSON string for options
    correct_answer = Column(Text, nullable=False)
    explanation = Column(Text)
    marks = Column(Integer, default=1)
    order = Column(Integer, default=0)
    
    # Relationships
    quiz = relationship("Quiz", back_populates="questions")
    answers = relationship("Answer", back_populates="question")

class Answer(Base):
    __tablename__ = "answers"
    
    id = Column(Integer, primary_key=True, index=True)
    result_id = Column(Integer, ForeignKey("quiz_results.id"), nullable=False)
    question_id = Column(Integer, ForeignKey("questions.id"), nullable=False)
    student_answer = Column(Text)
    is_correct = Column(Boolean, default=False)
    marks_obtained = Column(Integer, default=0)
    
    # Relationships
    result = relationship("QuizResult", back_populates="answers")
    question = relationship("Question", back_populates="answers")

class QuizResult(Base):
    __tablename__ = "quiz_results"
    
    id = Column(Integer, primary_key=True, index=True)
    quiz_id = Column(Integer, ForeignKey("quizzes.id"), nullable=False)
    student_id = Column(Integer, ForeignKey("users.id"), nullable=False)
    total_questions = Column(Integer)
    correct_answers = Column(Integer, default=0)
    wrong_answers = Column(Integer, default=0)
    unattempted = Column(Integer, default=0)
    total_marks = Column(Integer)
    obtained_marks = Column(Integer, default=0)
    percentage = Column(Integer)
    status = Column(String)  # pass/fail
    time_taken = Column(Integer)  # in seconds
    attempted_at = Column(DateTime(timezone=True), server_default=func.now())
    
    # Relationships
    quiz = relationship("Quiz", back_populates="results")
    student = relationship("User", back_populates="quiz_results")
    answers = relationship("Answer", back_populates="result")
