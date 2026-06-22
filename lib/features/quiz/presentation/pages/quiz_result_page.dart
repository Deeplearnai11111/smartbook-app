import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class QuizResultPage extends ConsumerWidget {
  final String quizId;
  const QuizResultPage({super.key, required this.quizId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock data - replace with actual API call
    final correctAnswers = 18;
    final totalQuestions = 20;
    final percentage = 90;
    final isPassed = percentage >= 60;
    final timeTaken = '25 min 30 sec';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Result'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Result Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: isPassed
                            ? AppTheme.accentColor.withOpacity(0.1)
                            : AppTheme.errorColor.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isPassed
                            ? Icons.check_circle_rounded
                            : Icons.cancel_rounded,
                        size: 64,
                        color: isPassed
                            ? AppTheme.accentColor
                            : AppTheme.errorColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      isPassed ? 'Congratulations!' : 'Keep Trying!',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isPassed ? 'You passed the quiz' : 'You did not pass',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      '$percentage%',
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: isPassed
                            ? AppTheme.accentColor
                            : AppTheme.errorColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Stats Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.5,
              children: [
                _buildStatCard(
                  context,
                  icon: Icons.check_circle,
                  label: 'Correct',
                  value: '$correctAnswers',
                  color: AppTheme.accentColor,
                ),
                _buildStatCard(
                  context,
                  icon: Icons.cancel,
                  label: 'Wrong',
                  value: '${totalQuestions - correctAnswers}',
                  color: AppTheme.errorColor,
                ),
                _buildStatCard(
                  context,
                  icon: Icons.quiz,
                  label: 'Total',
                  value: '$totalQuestions',
                  color: AppTheme.primaryColor,
                ),
                _buildStatCard(
                  context,
                  icon: Icons.timer,
                  label: 'Time',
                  value: timeTaken,
                  color: AppTheme.warningColor,
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Action Buttons
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Review answers
                },
                icon: const Icon(Icons.reviews),
                label: const Text('Review Answers'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  context.go('/quizzes');
                },
                icon: const Icon(Icons.quiz),
                label: const Text('Try Another Quiz'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: TextButton.icon(
                onPressed: () {
                  context.go('/student-dashboard');
                },
                icon: const Icon(Icons.home),
                label: const Text('Back to Dashboard'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
