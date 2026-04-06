// CORE – Dio HTTP Client with Interceptors
// Configures base URL, auth header injection, logging, and error handling

import 'package:dio/dio.dart';
import '../storage/storage_service.dart';
import '../utils/logger.dart';
import '../error/failures.dart';

class DioClient {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  final Dio _dio;
  final StorageService _storageService;

  DioClient(this._storageService) : _dio = Dio() {
    _dio.options = BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    _dio.interceptors.addAll([
      _AuthInterceptor(_storageService),
      _LoggingInterceptor(),
      _ErrorInterceptor(),
    ]);
  }

  Dio get dio => _dio;
}

// ─────────────────────────────────────────────
// Auth Interceptor – injects Bearer token
// ─────────────────────────────────────────────
class _AuthInterceptor extends Interceptor {
  final StorageService _storageService;
  _AuthInterceptor(this._storageService);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _storageService.getToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

// ─────────────────────────────────────────────
// Logging Interceptor – request/response logs
// ─────────────────────────────────────────────
class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    appLogger.d('[HTTP] ${options.method} ${options.uri}', options.data);
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    appLogger.i(
      '[HTTP] ${response.statusCode} ${response.requestOptions.uri}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    appLogger.e('[HTTP ERROR] ${err.message}', err.error);
    handler.next(err);
  }
}

// ─────────────────────────────────────────────
// Error Interceptor – maps DioExceptions to app exceptions
// ─────────────────────────────────────────────
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        throw NetworkException(message: 'Tiempo de conexión agotado');
      case DioExceptionType.connectionError:
        throw NetworkException(message: 'Sin conexión a internet');
      default:
        final statusCode = err.response?.statusCode;
        if (statusCode == 401) {
          throw AuthException(message: 'No autorizado – inicia sesión nuevamente');
        } else if (statusCode != null) {
          throw ServerException(
            message: err.response?.data?['error'] ?? 'Error del servidor',
            statusCode: statusCode,
          );
        }
    }
    handler.next(err);
  }
}

// ─────────────────────────────────────────────
// Auth-specific Dio instance (points to dummyjson)
// ─────────────────────────────────────────────
class AuthDioClient {
  static const String _authBaseUrl = 'https://dummyjson.com/auth';

  final Dio _dio;

  AuthDioClient() : _dio = Dio() {
    _dio.options = BaseOptions(
      baseUrl: _authBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    _dio.interceptors.add(_LoggingInterceptor());
  }

  Dio get dio => _dio;
}
