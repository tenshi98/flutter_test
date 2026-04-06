// AUTH – Remote Data Source (Data layer)
// Calls dummyjson.com API for login

import 'package:dio/dio.dart';
import '../../../../core/error/failures.dart';
import '../models/auth_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthModel> login({required String email, required String password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio _dio;
  AuthRemoteDataSourceImpl(this._dio);

  @override
  Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/login',
        data: {
          'username': email, // DummyJSON expects 'username' instead of 'email'
          'password': password,
          'expiresInMins': 30, // optionally added based on dummyjson docs
        },
      );

      if (response.statusCode == 200) {
        return AuthModel.fromJson(
          response.data as Map<String, dynamic>,
          email,
        );
      } else {
        throw ServerException(
          message: 'Login fallido',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      final errorMsg = e.response?.data?['message'] ?? 'Credenciales inválidas';
      throw AuthException(message: errorMsg.toString());
    }
  }
}
