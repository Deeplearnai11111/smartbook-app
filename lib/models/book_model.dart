class BookModel {
  final int id;
  final int chapterId;
  final String name;
  final String? description;
  final String filePath;
  final int? fileSize;
  final String? fileName;
  final String? mimeType;
  final int? pages;
  final int? uploadedBy;
  final DateTime createdAt;
  final DateTime? updatedAt;

  BookModel({
    required this.id,
    required this.chapterId,
    required this.name,
    this.description,
    required this.filePath,
    this.fileSize,
    this.fileName,
    this.mimeType,
    this.pages,
    this.uploadedBy,
    required this.createdAt,
    this.updatedAt,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      id: json['id'],
      chapterId: json['chapter_id'],
      name: json['name'],
      description: json['description'],
      filePath: json['file_path'],
      fileSize: json['file_size'],
      fileName: json['file_name'],
      mimeType: json['mime_type'],
      pages: json['pages'],
      uploadedBy: json['uploaded_by'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'chapter_id': chapterId,
      'name': name,
      'description': description,
      'file_path': filePath,
      'file_size': fileSize,
      'file_name': fileName,
      'mime_type': mimeType,
      'pages': pages,
      'uploaded_by': uploadedBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  String get fileSizeFormatted {
    if (fileSize == null) return 'Unknown';
    if (fileSize! < 1024) return '$fileSize B';
    if (fileSize! < 1024 * 1024) return '${(fileSize! / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize! / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
