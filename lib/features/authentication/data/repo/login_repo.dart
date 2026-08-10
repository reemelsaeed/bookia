// features/auth/auth_repository.dart
import 'package:dio/dio.dart';
import 'package:pokia_app/core/api/api_endpoints.dart';
import 'package:pokia_app/core/api/api_services.dart';
import 'package:pokia_app/features/authentication/data/models/auth_model.dart';
import 'package:pokia_app/features/authentication/data/models/user_model.dart';

class AuthRepository {
  final ApiServices apiService;
  AuthRepository(this.apiService);

  Future<UserModel> register(RegisterRequest request) async {
    try {
      final response = await apiService.dio.post(
        ApiEndpoints.register,
        data: request.toJson(),
      );
      final userJson = response.data['data']['user'];
      final token = response.data['data']['token'];
      await apiService.setToken(token);
      return UserModel.fromJson(userJson);
    } on DioException catch (e) {
      throw Exception(_extractError(e));
    }
  }

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await apiService.dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      final token = response.data['data']['token'];
      final userJson = response.data['data']['user'];

      await apiService.setToken(token);
      return UserModel.fromJson(userJson);
    } on DioException catch (e) {
      throw Exception(_extractError(e));
    }
  }

  Future<void> logout() async {
    await apiService.dio.post(ApiEndpoints.logout);
    await apiService.clearToken();
  }

  String _extractError(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) return data['message'];
    return 'حصل خطأ، حاول تاني';
  }
}
