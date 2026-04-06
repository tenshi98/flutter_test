// AUTH – Use Cases (Domain layer)

import '../entities/auth_entity.dart';
import '../repositories/auth_repository.dart';

/// Login use case
class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);

  Future<AuthEntity> call({required String email, required String password}) {
    return _repository.login(email: email, password: password);
  }
}

/// Logout use case
class LogoutUseCase {
  final AuthRepository _repository;
  LogoutUseCase(this._repository);

  Future<void> call() => _repository.logout();
}

/// Check session use case
class CheckAuthUseCase {
  final AuthRepository _repository;
  CheckAuthUseCase(this._repository);

  Future<bool> call() => _repository.isAuthenticated();
}
