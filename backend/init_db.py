from app.db.database import engine, Base
from app.models import *  # Import all models to register them with SQLAlchemy

def init_db():
    """Create all database tables"""
    Base.metadata.create_all(bind=engine)
    print("Database tables created successfully!")

if __name__ == "__main__":
    init_db()
