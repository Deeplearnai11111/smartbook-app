import 'package:smartbook_app/models/user_model.dart';
import 'package:smartbook_app/services/api_service.dart';

class AuthService {
  final ApiService _apiService;

  AuthService(this._apiService);

  Future<Map<String, dynamic>> login(String emailOrMobile, String password) async {
    try {
      final response = await _apiService.post(
        '/auth/login',
        data: {
          'email_or_mobile': emailOrMobile,
          'password': password,
        },
      );

      final token = response.data['access_token'];
      await _apiService.setToken(token);

      return {
        'user': UserModel.fromJson(response.data['user']),
        'token': token,
      };
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<UserModel> register({
    required String fullName,
    required String email,
    required String mobile,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await _apiService.post(
        '/auth/register',
        data: {
          'full_name': fullName,
          'email': email,
          'mobile': mobile,
          'password': password,
          'confirm_password': confirmPassword,
        },
      );

      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _apiService.get('/auth/me');
      return UserModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to get user: $e');
    }
  }

  Future<void> logout() async {
    await _apiService.clearToken();
  }
}
