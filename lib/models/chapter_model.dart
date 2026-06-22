class ChapterModel {
  final int id;
  final int subjectId;
  final String name;
  final String? description;
  final int order;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ChapterModel({
    required this.id,
    required this.subjectId,
    required this.name,
    this.description,
    required this.order,
    required this.createdAt,
    this.updatedAt,
  });

  factory ChapterModel.fromJson(Map<String, dynamic> json) {
    return ChapterModel(
      id: json['id'],
      subjectId: json['subject_id'],
      name: json['name'],
      description: json['description'],
      order: json['order'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'subject_id': subjectId,
      'name': name,
      'description': description,
      'order': order,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
