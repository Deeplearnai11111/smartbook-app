import 'package:smartbook_app/models/book_model.dart';
import 'package:smartbook_app/services/api_service.dart';

class BookService {
  final ApiService _apiService;

  BookService(this._apiService);

  Future<List<BookModel>> getBooks({int? chapterId}) async {
    try {
      final response = await _apiService.get(
        '/books',
        queryParameters: chapterId != null ? {'chapter_id': chapterId} : null,
      );

      return (response.data as List)
          .map((json) => BookModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get books: $e');
    }
  }

  Future<BookModel> getBook(int bookId) async {
    try {
      final response = await _apiService.get('/books/$bookId');
      return BookModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get book: $e');
    }
  }

  Future<BookModel> uploadBook({
    required int chapterId,
    required String name,
    String? description,
    required String filePath,
  }) async {
    try {
      final response = await _apiService.uploadFile(
        '/books',
        filePath,
        {
          'chapter_id': chapterId,
          'name': name,
          'description': description,
        },
      );

      return BookModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to upload book: $e');
    }
  }

  Future<void> deleteBook(int bookId) async {
    try {
      await _apiService.delete('/books/$bookId');
    } catch (e) {
      throw Exception('Failed to delete book: $e');
    }
  }
}
