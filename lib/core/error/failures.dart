// CORE – Error Handling
// Defines failure types used across the app

/// Base class for all failures
abstract class Failure {
  final String message;
  const Failure(this.message);
}

/// Failure from remote server (non-2xx response)
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Error del servidor']);
}

/// Failure from network connectivity
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sin conexión a internet']);
}

/// Failure from local cache / database
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Error de base de datos local']);
}

/// Failure from authentication (401)
class AuthFailure extends Failure {
  const AuthFailure([super.message = 'Credenciales inválidas']);
}

/// Failure from validation
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

// ─────────────────────────────────────────────
// Custom exceptions (thrown in data layer)
// ─────────────────────────────────────────────

class ServerException implements Exception {
  final String message;
  final int? statusCode;
  ServerException({this.message = 'Error del servidor', this.statusCode});
}

class NetworkException implements Exception {
  final String message;
  NetworkException({this.message = 'Sin conexión'});
}

class CacheException implements Exception {
  final String message;
  CacheException({this.message = 'Error local'});
}

class AuthException implements Exception {
  final String message;
  AuthException({this.message = 'No autorizado'});
}
