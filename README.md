# SmartBook Learning App

A comprehensive educational platform for PDF books, chapter-wise learning, AI-generated quizzes, results, and progress tracking. Built with Flutter (frontend) and FastAPI (backend).

## Features

### For Students
- **Chapter-wise Reading**: Read PDF books organized by Class, Subject, and Chapter
- **PDF Reader**: Full-featured PDF viewer with zoom, bookmarks, highlights, and dark mode
- **AI-Generated Quizzes**: Automatically generated quizzes from book content
- **Quiz Engine**: Timer-based quiz attempts with auto-submit
- **Progress Tracking**: Track reading progress, quiz scores, and learning analytics
- **Leaderboard**: Compete with classmates through rankings
- **Offline Mode**: Download chapters for offline reading

### For Administrators
- **Content Management**: Upload and manage PDF books
- **Class/Subject/Chapter Management**: Organize content hierarchically
- **AI Quiz Generation**: Generate quizzes automatically using AI
- **Student Management**: Enroll students and track progress
- **Reports**: Generate detailed reports (PDF, Excel, CSV)
- **Analytics**: View student performance and engagement statistics

## Technology Stack

### Frontend (Flutter)
- **Framework**: Flutter 3.0+
- **Language**: Dart
- **State Management**: Riverpod
- **Navigation**: go_router
- **HTTP Client**: Dio
- **PDF Viewer**: Syncfusion PDF Viewer
- **Charts**: FL Chart
- **Authentication**: Firebase Auth + JWT
- **Storage**: Firebase Storage + Local Storage (Hive)
- **Notifications**: Firebase Cloud Messaging

### Backend (FastAPI)
- **Framework**: FastAPI
- **Language**: Python 3.9+
- **Database**: PostgreSQL
- **ORM**: SQLAlchemy
- **Authentication**: JWT + Firebase Auth
- **File Storage**: Local + Firebase Storage
- **AI Integration**: OpenAI GPT-4 for quiz generation
- **PDF Processing**: PyPDF2, pdfplumber

## Project Structure

```
smartbook_app/
├── lib/                          # Flutter application
│   ├── core/                     # Core functionality
│   │   ├── config/              # Configuration
│   │   ├── theme/               # App theme
│   │   ├── router/              # Navigation
│   │   └── providers/           # State management
│   ├── features/                 # Feature modules
│   │   ├── auth/                # Authentication
│   │   ├── dashboard/           # Dashboards
│   │   ├── books/               # Book management
│   │   ├── quiz/                # Quiz functionality
│   │   ├── progress/            # Progress tracking
│   │   ├── admin/               # Admin panel
│   │   └── leaderboard/         # Leaderboard
│   ├── models/                   # Data models
│   ├── services/                 # API services
│   ├── widgets/                  # Reusable widgets
│   └── utils/                    # Utilities
├── backend/                      # FastAPI backend
│   ├── app/
│   │   ├── api/                 # API endpoints
│   │   │   └── v1/
│   │   │       └── endpoints/   # Route handlers
│   │   ├── core/                # Core configuration
│   │   ├── models/              # Database models
│   │   ├── schemas/             # Pydantic schemas
│   │   ├── services/            # Business logic
│   │   └── db/                  # Database setup
│   ├── requirements.txt         # Python dependencies
│   └── main.py                  # Application entry
├── pubspec.yaml                 # Flutter dependencies
└── README.md                    # This file
```

## Installation

### Prerequisites

- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- Python (3.9+)
- PostgreSQL (13+)
- Node.js (for some tools)

### Backend Setup

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Create virtual environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Configure environment variables**
   Create a `.env` file in the backend directory:
   ```env
   DATABASE_URL=postgresql://user:password@localhost:5432/smartbook
   SECRET_KEY=your-secret-key
   OPENAI_API_KEY=your-openai-api-key
   FIREBASE_CREDENTIALS_PATH=firebase-credentials.json
   ```

5. **Set up PostgreSQL database**
   ```bash
   createdb smartbook
   ```

6. **Run migrations**
   ```bash
   alembic upgrade head
   ```

7. **Start the backend server**
   ```bash
   uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
   ```

The API will be available at `http://localhost:8000`
API documentation: `http://localhost:8000/docs`

### Frontend Setup

1. **Navigate to Flutter directory**
   ```bash
   cd smartbook_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Create a Firebase project
   - Add Android and iOS apps
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories
   - Update `lib/core/config/app_config.dart` with Firebase credentials

4. **Update API configuration**
   Edit `lib/core/config/app_config.dart`:
   ```dart
   static const String baseUrl = 'http://localhost:8000/api';
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## Configuration

### Firebase Setup

1. Enable Authentication (Email/Password)
2. Enable Cloud Storage
3. Enable Cloud Firestore (optional)
4. Enable Cloud Messaging
5. Download service account credentials for backend

### OpenAI Setup

1. Get an API key from OpenAI
2. Add it to your `.env` file
3. The AI quiz generation service uses GPT-4

## API Documentation

Once the backend is running, visit `http://localhost:8000/docs` for interactive API documentation.

### Main API Endpoints

- **Authentication**: `/api/v1/auth/*`
- **Classes**: `/api/v1/classes/*`
- **Subjects**: `/api/v1/subjects/*`
- **Chapters**: `/api/v1/chapters/*`
- **Books**: `/api/v1/books/*`
- **Quizzes**: `/api/v1/quizzes/*`
- **Progress**: `/api/v1/progress/*`
- **Admin**: `/api/v1/admin/*`
- **AI Quiz**: `/api/v1/ai-quiz/*`

## User Roles

### Administrator
- Upload and manage PDF books
- Create classes, subjects, and chapters
- Generate AI-powered quizzes
- View student progress and reports
- Export reports in PDF, Excel, CSV formats

### Student
- Browse and read books chapter-wise
- Attempt quizzes
- Track progress
- View leaderboard
- Download content for offline reading

## Database Schema

The application uses the following main tables:
- `users` - User accounts
- `classes` - Class information
- `subjects` - Subject information
- `chapters` - Chapter information
- `books` - PDF book details
- `quizzes` - Quiz configurations
- `questions` - Quiz questions
- `quiz_results` - Quiz attempt results
- `progress` - Reading progress
- `bookmarks` - User bookmarks
- `notifications` - User notifications
- `leaderboard` - Ranking data
- `activity_logs` - Activity tracking

## Development

### Running Tests

**Backend:**
```bash
cd backend
pytest
```

**Frontend:**
```bash
cd smartbook_app
flutter test
```

### Code Style

**Backend:**
```bash
black app/
flake8 app/
mypy app/
```

**Frontend:**
```bash
flutter analyze
flutter format .
```

## Deployment

### Backend Deployment

1. **Deploy to a cloud provider** (AWS, Google Cloud, Azure, Heroku)
2. **Set up PostgreSQL database**
3. **Configure environment variables**
4. **Run migrations**
5. **Start the application with a production server** (Gunicorn, Uvicorn)

### Frontend Deployment

1. **Build the app for release**
   ```bash
   flutter build apk  # Android
   flutter build ios  # iOS
   flutter build web  # Web
   ```

2. **Deploy to app stores** (Google Play, Apple App Store)

## Security

- JWT authentication for API access
- Password hashing with bcrypt
- Role-based access control
- Input validation and sanitization
- SQL injection prevention
- XSS protection
- Secure file upload validation
- HTTPS enforcement in production

## Performance

- Optimized database queries with indexes
- Caching with Redis
- Lazy loading for large datasets
- Image optimization
- PDF compression
- Pagination for large lists

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Write tests
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support, email support@smartbook.com or create an issue in the repository.

## Acknowledgments

- Flutter team for the amazing framework
- FastAPI for the excellent web framework
- OpenAI for AI capabilities
- Firebase for backend services
