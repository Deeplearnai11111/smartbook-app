class ProgressModel {
  final int id;
  final int studentId;
  final int bookId;
  final int lastPageRead;
  final int? totalPages;
  final double completionPercentage;
  final int readingTime;
  final DateTime lastReadAt;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ProgressModel({
    required this.id,
    required this.studentId,
    required this.bookId,
    required this.lastPageRead,
    this.totalPages,
    required this.completionPercentage,
    required this.readingTime,
    required this.lastReadAt,
    required this.createdAt,
    this.updatedAt,
  });

  factory ProgressModel.fromJson(Map<String, dynamic> json) {
    return ProgressModel(
      id: json['id'],
      studentId: json['student_id'],
      bookId: json['book_id'],
      lastPageRead: json['last_page_read'],
      totalPages: json['total_pages'],
      completionPercentage: (json['completion_percentage'] as num).toDouble(),
      readingTime: json['reading_time'],
      lastReadAt: DateTime.parse(json['last_read_at']),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'book_id': bookId,
      'last_page_read': lastPageRead,
      'total_pages': totalPages,
      'completion_percentage': completionPercentage,
      'reading_time': readingTime,
      'last_read_at': lastReadAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  String get readingTimeFormatted {
    final hours = readingTime ~/ 3600;
    final minutes = (readingTime % 3600) ~/ 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }
}

class BookmarkModel {
  final int id;
  final int studentId;
  final int bookId;
  final int pageNumber;
  final String? title;
  final String? note;
  final DateTime createdAt;

  BookmarkModel({
    required this.id,
    required this.studentId,
    required this.bookId,
    required this.pageNumber,
    this.title,
    this.note,
    required this.createdAt,
  });

  factory BookmarkModel.fromJson(Map<String, dynamic> json) {
    return BookmarkModel(
      id: json['id'],
      studentId: json['student_id'],
      bookId: json['book_id'],
      pageNumber: json['page_number'],
      title: json['title'],
      note: json['note'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': studentId,
      'book_id': bookId,
      'page_number': pageNumber,
      'title': title,
      'note': note,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
