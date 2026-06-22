import 'package:smartbook_app/models/quiz_model.dart';
import 'package:smartbook_app/services/api_service.dart';

class QuizService {
  final ApiService _apiService;

  QuizService(this._apiService);

  Future<List<QuizModel>> getQuizzes({int? chapterId}) async {
    try {
      final response = await _apiService.get(
        '/quizzes',
        queryParameters: chapterId != null ? {'chapter_id': chapterId} : null,
      );

      return (response.data as List)
          .map((json) => QuizModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get quizzes: $e');
    }
  }

  Future<QuizModel> getQuiz(int quizId) async {
    try {
      final response = await _apiService.get('/quizzes/$quizId');
      return QuizModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get quiz: $e');
    }
  }

  Future<QuizResultModel> attemptQuiz({
    required int quizId,
    required List<Map<String, dynamic>> answers,
    required int timeTaken,
  }) async {
    try {
      final response = await _apiService.post(
        '/quizzes/$quizId/attempt',
        data: {
          'answers': answers,
          'time_taken': timeTaken,
        },
      );

      return QuizResultModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to attempt quiz: $e');
    }
  }

  Future<List<QuizResultModel>> getMyResults() async {
    try {
      final response = await _apiService.get('/quizzes/results/my');
      return (response.data as List)
          .map((json) => QuizResultModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get results: $e');
    }
  }
}
