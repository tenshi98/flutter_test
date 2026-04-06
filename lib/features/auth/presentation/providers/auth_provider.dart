// AUTH – Provider (Presentation layer)
// Manages authentication state and drives router redirects

import 'package:flutter/foundation.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../../../core/error/failures.dart';

enum AuthState { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final CheckAuthUseCase _checkAuthUseCase;

  AuthState _state = AuthState.initial;
  String? _errorMessage;
  String? _userEmail;

  AuthProvider({
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
    required CheckAuthUseCase checkAuthUseCase,
  })  : _loginUseCase = loginUseCase,
        _logoutUseCase = logoutUseCase,
        _checkAuthUseCase = checkAuthUseCase;

  // ── Getters ──────────────────────────────────
  AuthState get state => _state;
  String? get errorMessage => _errorMessage;
  String? get userEmail => _userEmail;
  bool get isAuthenticated => _state == AuthState.authenticated;
  bool get isLoading => _state == AuthState.loading;

  // ── Actions ──────────────────────────────────

  /// Called on app startup to restore session
  Future<void> checkAuthStatus() async {
    _state = AuthState.loading;
    notifyListeners();

    final isAuth = await _checkAuthUseCase();
    _state = isAuth ? AuthState.authenticated : AuthState.unauthenticated;
    notifyListeners();
  }

  /// Login with email and password
  Future<bool> login({required String email, required String password}) async {
    _state = AuthState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final authEntity = await _loginUseCase(
        email: email,
        password: password,
      );
      _userEmail = authEntity.email;
      _state = AuthState.authenticated;
      notifyListeners();
      return true;
    } on AuthFailure catch (e) {
      _errorMessage = e.message;
      _state = AuthState.error;
      notifyListeners();
      return false;
    } on ServerFailure catch (e) {
      _errorMessage = e.message;
      _state = AuthState.error;
      notifyListeners();
      return false;
    } on NetworkFailure catch (e) {
      _errorMessage = e.message;
      _state = AuthState.error;
      notifyListeners();
      return false;
    } catch (e) {
      _errorMessage = 'Error inesperado: $e';
      _state = AuthState.error;
      notifyListeners();
      return false;
    }
  }

  /// Logout and navigate back to login
  Future<void> logout() async {
    await _logoutUseCase();
    _state = AuthState.unauthenticated;
    _userEmail = null;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    _state = AuthState.unauthenticated;
    notifyListeners();
  }
}
