// lib/app/data/services/auth_service.dart

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/data/models/user_model.dart';
import 'package:grocery_app/app/data/services/api_service.dart';

class AuthService extends GetxService {
  final ApiService _api = Get.find();
  final GetStorage _storage = Get.find();

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _api.postRequest('/auth/login', {
        'email': email,
        'password': password,
      }, decoder: (data) => AuthResponse.fromJson(data));

      return response.data ?? AuthResponse.error('Login failed');
    } catch (e) {
      return AuthResponse.error(e.toString());
    }
  }

  Future<bool> isLoggedIn() async {
    final token = _storage.read('token');
    return token != null;
  }

  Future<void> logout() async {
    await _storage.remove('token');
    await _storage.remove('user');
  }
}

class AuthResponse {
  final bool success;
  final String? token;
  final UserModel? user;
  final String message;

  AuthResponse.success({required this.token, required this.user})
    : success = true,
      message = '';

  AuthResponse.error(this.message) : success = false, token = null, user = null;

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    if (json['success'] == true) {
      return AuthResponse.success(
        token: json['token'],
        user: UserModel.fromJson(json['user']),
      );
    } else {
      return AuthResponse.error(json['message']);
    }
  }
}
