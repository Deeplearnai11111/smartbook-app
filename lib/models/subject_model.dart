class SubjectModel {
  final int id;
  final int classId;
  final String name;
  final String? description;
  final String code;
  final DateTime createdAt;
  final DateTime? updatedAt;

  SubjectModel({
    required this.id,
    required this.classId,
    required this.name,
    this.description,
    required this.code,
    required this.createdAt,
    this.updatedAt,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json['id'],
      classId: json['class_id'],
      name: json['name'],
      description: json['description'],
      code: json['code'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'class_id': classId,
      'name': name,
      'description': description,
      'code': code,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
