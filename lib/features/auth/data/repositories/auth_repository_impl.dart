// AUTH – Repository Implementation (Data layer)

import '../../../../core/error/failures.dart';
import '../../../../core/storage/storage_service.dart';
import '../../domain/entities/auth_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final StorageService _storageService;

  AuthRepositoryImpl(this._remoteDataSource, this._storageService);

  @override
  Future<AuthEntity> login({
    required String email,
    required String password,
  }) async {
    try {
      final authModel = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      // Persist token and email
      await _storageService.saveToken(authModel.token);
      await _storageService.saveUserEmail(authModel.email);
      return authModel;
    } on AuthException catch (e) {
      throw AuthFailure(e.message);
    } on ServerException catch (e) {
      throw ServerFailure(e.message);
    } on NetworkException catch (e) {
      throw NetworkFailure(e.message);
    }
  }

  @override
  Future<void> logout() async {
    await _storageService.clearAll();
  }

  @override
  Future<bool> isAuthenticated() => _storageService.isAuthenticated();
}
