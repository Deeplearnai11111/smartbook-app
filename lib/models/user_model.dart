class UserModel {
  final int id;
  final String fullName;
  final String email;
  final String? mobile;
  final String role;
  final bool isActive;
  final String? profileImage;
  final DateTime createdAt;
  final DateTime? lastLogin;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.mobile,
    required this.role,
    required this.isActive,
    this.profileImage,
    required this.createdAt,
    this.lastLogin,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      fullName: json['full_name'],
      email: json['email'],
      mobile: json['mobile'],
      role: json['role'],
      isActive: json['is_active'],
      profileImage: json['profile_image'],
      createdAt: DateTime.parse(json['created_at']),
      lastLogin: json['last_login'] != null ? DateTime.parse(json['last_login']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'full_name': fullName,
      'email': email,
      'mobile': mobile,
      'role': role,
      'is_active': isActive,
      'profile_image': profileImage,
      'created_at': createdAt.toIso8601String(),
      'last_login': lastLogin?.toIso8601String(),
    };
  }

  bool get isAdmin => role == 'admin';
  bool get isStudent => role == 'student';
}
