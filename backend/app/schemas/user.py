from pydantic import BaseModel, EmailStr, Field
from typing import Optional
from datetime import datetime
from app.models.user import UserRole

class UserBase(BaseModel):
    full_name: str = Field(..., min_length=2, max_length=100)
    email: EmailStr
    mobile: Optional[str] = Field(None, pattern=r'^\+?[1-9]\d{9,14}$')

class UserCreate(UserBase):
    password: str = Field(..., min_length=8)
    confirm_password: str

class UserLogin(BaseModel):
    email_or_mobile: str
    password: str

class UserUpdate(BaseModel):
    full_name: Optional[str] = Field(None, min_length=2, max_length=100)
    email: Optional[EmailStr] = None
    mobile: Optional[str] = Field(None, pattern=r'^\+?[1-9]\d{9,14}$')
    profile_image: Optional[str] = None

class UserResponse(BaseModel):
    id: int
    full_name: str
    email: str
    mobile: Optional[str]
    role: UserRole
    is_active: bool
    profile_image: Optional[str]
    created_at: datetime
    
    class Config:
        from_attributes = True

class Token(BaseModel):
    access_token: str
    token_type: str = "bearer"
    user: UserResponse

class TokenData(BaseModel):
    email: Optional[str] = None
    user_id: Optional[int] = None
