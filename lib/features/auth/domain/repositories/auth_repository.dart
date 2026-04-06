// AUTH – Repository Interface (Domain layer)

import '../entities/auth_entity.dart';

abstract class AuthRepository {
  /// Login with email and password, returns AuthEntity with token
  Future<AuthEntity> login({required String email, required String password});

  /// Logout – clears stored token
  Future<void> logout();

  /// Returns true if a token is currently stored
  Future<bool> isAuthenticated();
}
