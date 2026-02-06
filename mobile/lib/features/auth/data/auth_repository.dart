import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';

class AuthRepository {
  final Dio _dio = Dio();
  final String _baseUrl = '${ApiConstants.baseUrl}/auth'; 

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post('$_baseUrl/login', data: {
        'email': email,
        'password': password,
      });
      return response.data;
    } catch (e) {
      throw Exception('Login Failed: $e');
    }
  }

  Future<Map<String, dynamic>> signup(String name, String email, String password, String role) async {
    try {
      final response = await _dio.post('$_baseUrl/signup', data: {
        'name': name,
        'email': email,
        'password': password,
        'role': role,
      });
      return response.data;
    } catch (e) {
      throw Exception('Signup Failed: $e');
    }
  }
}
