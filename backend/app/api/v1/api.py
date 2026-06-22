from fastapi import APIRouter
from app.api.v1.endpoints import auth, classes, subjects, chapters, books, quizzes, progress, admin, ai_quiz

api_router = APIRouter()

api_router.include_router(auth.router, prefix="/auth", tags=["authentication"])
api_router.include_router(classes.router, prefix="/classes", tags=["classes"])
api_router.include_router(subjects.router, prefix="/subjects", tags=["subjects"])
api_router.include_router(chapters.router, prefix="/chapters", tags=["chapters"])
api_router.include_router(books.router, prefix="/books", tags=["books"])
api_router.include_router(quizzes.router, prefix="/quizzes", tags=["quizzes"])
api_router.include_router(progress.router, prefix="/progress", tags=["progress"])
api_router.include_router(admin.router, prefix="/admin", tags=["admin"])
api_router.include_router(ai_quiz.router, prefix="/ai-quiz", tags=["ai-quiz"])
