import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbook_app/core/theme/app_theme.dart';

class QuizManagementPage extends ConsumerWidget {
  const QuizManagementPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Quiz Management'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'All Quizzes'),
              Tab(text: 'Create Quiz'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _QuizListTab(),
            _CreateQuizTab(),
          ],
        ),
      ),
    );
  }
}

class _QuizListTab extends StatelessWidget {
  const _QuizListTab();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
              child: const Icon(Icons.quiz, color: AppTheme.primaryColor),
            ),
            title: Text('Quiz ${index + 1}'),
            subtitle: Text('Science - Chapter ${index + 1}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CreateQuizTab extends ConsumerStatefulWidget {
  const _CreateQuizTab();

  @override
  ConsumerState<_CreateQuizTab> createState() => _CreateQuizTabState();
}

class _CreateQuizTabState extends ConsumerState<_CreateQuizTab> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _selectedChapter;
  int _questionCount = 10;
  int _timeLimit = 30;
  int _passingScore = 60;
  String _difficulty = 'Medium';
  bool _negativeMarking = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Chapter Selection
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Chapter',
              border: OutlineInputBorder(),
            ),
            value: _selectedChapter,
            items: const [
              DropdownMenuItem(value: '1', child: Text('Chapter 1')),
              DropdownMenuItem(value: '2', child: Text('Chapter 2')),
              DropdownMenuItem(value: '3', child: Text('Chapter 3')),
            ],
            onChanged: (value) {
              setState(() {
                _selectedChapter = value;
              });
            },
            validator: (value) {
              if (value == null) {
                return 'Please select a chapter';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Quiz Title
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Quiz Title',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter quiz title';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          // Description
          TextFormField(
            controller: _descriptionController,
            decoration: const InputDecoration(
              labelText: 'Description (Optional)',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),
          const SizedBox(height: 16),

          // Question Count
          Row(
            children: [
              const Text('Question Count: '),
              Expanded(
                child: Slider(
                  value: _questionCount.toDouble(),
                  min: 5,
                  max: 50,
                  divisions: 45,
                  label: '$_questionCount',
                  onChanged: (value) {
                    setState(() {
                      _questionCount = value.toInt();
                    });
                  },
                ),
              ),
              Text('$_questionCount'),
            ],
          ),
          const SizedBox(height: 16),

          // Time Limit
          Row(
            children: [
              const Text('Time Limit (min): '),
              Expanded(
                child: Slider(
                  value: _timeLimit.toDouble(),
                  min: 5,
                  max: 180,
                  divisions: 175,
                  label: '$_timeLimit',
                  onChanged: (value) {
                    setState(() {
                      _timeLimit = value.toInt();
                    });
                  },
                ),
              ),
              Text('$_timeLimit'),
            ],
          ),
          const SizedBox(height: 16),

          // Passing Score
          Row(
            children: [
              const Text('Passing Score (%): '),
              Expanded(
                child: Slider(
                  value: _passingScore.toDouble(),
                  min: 0,
                  max: 100,
                  divisions: 100,
                  label: '$_passingScore',
                  onChanged: (value) {
                    setState(() {
                      _passingScore = value.toInt();
                    });
                  },
                ),
              ),
              Text('$_passingScore'),
            ],
          ),
          const SizedBox(height: 16),

          // Difficulty
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Difficulty',
              border: OutlineInputBorder(),
            ),
            value: _difficulty,
            items: const [
              DropdownMenuItem(value: 'Easy', child: Text('Easy')),
              DropdownMenuItem(value: 'Medium', child: Text('Medium')),
              DropdownMenuItem(value: 'Hard', child: Text('Hard')),
            ],
            onChanged: (value) {
              setState(() {
                _difficulty = value!;
              });
            },
          ),
          const SizedBox(height: 16),

          // Negative Marking
          SwitchListTile(
            title: const Text('Negative Marking'),
            subtitle: const Text('Deduct marks for wrong answers'),
            value: _negativeMarking,
            onChanged: (value) {
              setState(() {
                _negativeMarking = value;
              });
            },
          ),
          const SizedBox(height: 24),

          // Generate Quiz Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () {
                // TODO: Implement AI quiz generation
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Quiz generated successfully')),
                );
              },
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Generate Quiz with AI'),
            ),
          ),
          const SizedBox(height: 12),

          // Create Manual Quiz Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {
                // TODO: Navigate to manual quiz creation
              },
              icon: const Icon(Icons.edit),
              label: const Text('Create Manual Quiz'),
            ),
          ),
        ],
      ),
    );
  }
}
