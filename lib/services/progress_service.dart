import 'package:smartbook_app/models/progress_model.dart';
import 'package:smartbook_app/services/api_service.dart';

class ProgressService {
  final ApiService _apiService;

  ProgressService(this._apiService);

  Future<List<ProgressModel>> getProgress({int? bookId}) async {
    try {
      final response = await _apiService.get(
        '/progress',
        queryParameters: bookId != null ? {'book_id': bookId} : null,
      );

      return (response.data as List)
          .map((json) => ProgressModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get progress: $e');
    }
  }

  Future<ProgressModel> updateProgress({
    required int progressId,
    int? lastPageRead,
    int? totalPages,
    double? completionPercentage,
    int? readingTime,
  }) async {
    try {
      final response = await _apiService.put(
        '/progress/$progressId',
        data: {
          if (lastPageRead != null) 'last_page_read': lastPageRead,
          if (totalPages != null) 'total_pages': totalPages,
          if (completionPercentage != null) 'completion_percentage': completionPercentage,
          if (readingTime != null) 'reading_time': readingTime,
        },
      );

      return ProgressModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update progress: $e');
    }
  }

  Future<BookmarkModel> createBookmark({
    required int bookId,
    required int pageNumber,
    String? title,
    String? note,
  }) async {
    try {
      final response = await _apiService.post(
        '/progress/bookmarks',
        data: {
          'book_id': bookId,
          'page_number': pageNumber,
          'title': title,
          'note': note,
        },
      );

      return BookmarkModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create bookmark: $e');
    }
  }

  Future<List<BookmarkModel>> getBookmarks({int? bookId}) async {
    try {
      final response = await _apiService.get(
        '/progress/bookmarks',
        queryParameters: bookId != null ? {'book_id': bookId} : null,
      );

      return (response.data as List)
          .map((json) => BookmarkModel.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to get bookmarks: $e');
    }
  }

  Future<void> deleteBookmark(int bookmarkId) async {
    try {
      await _apiService.delete('/progress/bookmarks/$bookmarkId');
    } catch (e) {
      throw Exception('Failed to delete bookmark: $e');
    }
  }
}
