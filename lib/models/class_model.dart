class ClassModel {
  final int id;
  final String name;
  final String? description;
  final String code;
  final int? createdBy;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ClassModel({
    required this.id,
    required this.name,
    this.description,
    required this.code,
    this.createdBy,
    required this.createdAt,
    this.updatedAt,
  });

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      code: json['code'],
      createdBy: json['created_by'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'code': code,
      'created_by': createdBy,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
