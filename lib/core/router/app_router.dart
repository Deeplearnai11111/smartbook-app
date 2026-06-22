import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/features/auth/presentation/pages/splash_page.dart';
import 'package:smartbook_app/features/auth/presentation/pages/login_page.dart';
import 'package:smartbook_app/features/auth/presentation/pages/register_page.dart';
import 'package:smartbook_app/features/dashboard/presentation/pages/student_dashboard_page.dart';
import 'package:smartbook_app/features/dashboard/presentation/pages/admin_dashboard_page.dart';
import 'package:smartbook_app/features/books/presentation/pages/book_list_page.dart';
import 'package:smartbook_app/features/books/presentation/pages/pdf_reader_page.dart';
import 'package:smartbook_app/features/quiz/presentation/pages/quiz_list_page.dart';
import 'package:smartbook_app/features/quiz/presentation/pages/quiz_attempt_page.dart';
import 'package:smartbook_app/features/quiz/presentation/pages/quiz_result_page.dart';
import 'package:smartbook_app/features/progress/presentation/pages/progress_page.dart';
import 'package:smartbook_app/features/leaderboard/presentation/pages/leaderboard_page.dart';
import 'package:smartbook_app/features/admin/presentation/pages/admin_panel_page.dart';
import 'package:smartbook_app/features/admin/presentation/pages/book_upload_page.dart';
import 'package:smartbook_app/features/admin/presentation/pages/quiz_management_page.dart';
import 'package:smartbook_app/features/admin/presentation/pages/reports_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/student-dashboard',
        name: 'student-dashboard',
        builder: (context, state) => const StudentDashboardPage(),
      ),
      GoRoute(
        path: '/admin-dashboard',
        name: 'admin-dashboard',
        builder: (context, state) => const AdminDashboardPage(),
      ),
      GoRoute(
        path: '/books',
        name: 'books',
        builder: (context, state) => const BookListPage(),
      ),
      GoRoute(
        path: '/books/:bookId',
        name: 'book-detail',
        builder: (context, state) {
          final bookId = state.pathParameters['bookId']!;
          return BookListPage(bookId: bookId);
        },
      ),
      GoRoute(
        path: '/reader/:chapterId',
        name: 'pdf-reader',
        builder: (context, state) {
          final chapterId = state.pathParameters['chapterId']!;
          return PdfReaderPage(chapterId: chapterId);
        },
      ),
      GoRoute(
        path: '/quizzes',
        name: 'quizzes',
        builder: (context, state) => const QuizListPage(),
      ),
      GoRoute(
        path: '/quiz/:quizId',
        name: 'quiz-attempt',
        builder: (context, state) {
          final quizId = state.pathParameters['quizId']!;
          return QuizAttemptPage(quizId: quizId);
        },
      ),
      GoRoute(
        path: '/quiz/:quizId/result',
        name: 'quiz-result',
        builder: (context, state) {
          final quizId = state.pathParameters['quizId']!;
          return QuizResultPage(quizId: quizId);
        },
      ),
      GoRoute(
        path: '/progress',
        name: 'progress',
        builder: (context, state) => const ProgressPage(),
      ),
      GoRoute(
        path: '/leaderboard',
        name: 'leaderboard',
        builder: (context, state) => const LeaderboardPage(),
      ),
      GoRoute(
        path: '/admin-panel',
        name: 'admin-panel',
        builder: (context, state) => const AdminPanelPage(),
      ),
      GoRoute(
        path: '/admin/upload-book',
        name: 'upload-book',
        builder: (context, state) => const BookUploadPage(),
      ),
      GoRoute(
        path: '/admin/quiz-management',
        name: 'quiz-management',
        builder: (context, state) => const QuizManagementPage(),
      ),
      GoRoute(
        path: '/admin/reports',
        name: 'reports',
        builder: (context, state) => const ReportsPage(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64),
            const SizedBox(height: 16),
            Text('Page not found: ${state.uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go('/'),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
});
