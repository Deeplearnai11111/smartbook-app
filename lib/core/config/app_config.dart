class AppConfig {
  // API Configuration
  static const String baseUrl = 'http://localhost:8000/api';
  static const String apiVersion = 'v1';
  
  // Firebase Configuration
  static const String firebaseApiKey = 'your-firebase-api-key';
  static const String firebaseAppId = 'your-firebase-app-id';
  static const String firebaseMessagingSenderId = 'your-sender-id';
  static const String firebaseProjectId = 'your-project-id';
  static const String firebaseStorageBucket = 'your-storage-bucket';
  
  // App Configuration
  static const String appName = 'SmartBook Learning App';
  static const String appVersion = '1.0.0';
  
  // Storage Configuration
  static const int maxFileSize = 50 * 1024 * 1024; // 50MB
  static const List<String> allowedFileTypes = ['application/pdf'];
  
  // Quiz Configuration
  static const int defaultQuizTimeLimit = 30; // minutes
  static const int defaultPassingScore = 60; // percentage
  static const int maxQuestionsPerQuiz = 50;
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Cache Configuration
  static const int cacheMaxAge = 7 * 24 * 60 * 60; // 7 days in seconds
}
