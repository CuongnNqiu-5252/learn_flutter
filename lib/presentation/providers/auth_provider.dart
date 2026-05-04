// providers/auth_provider.dart

import 'package:flutter_application_1/data/models/auth_model.dart';
import 'package:flutter_application_1/data/repositories/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider chính quản lý trạng thái xác thực
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  print("AuthNotifier");
  return AuthNotifier(ref.read(authRepositoryProvider));
});

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AuthState()) {
    // Kiểm tra phiên đăng nhập khi khởi động app
    _checkAuthStatus();
    getCurrentUser();
  }
  Future<void> getCurrentUser() async {
    try {
      final user = await _repository.getCurrentUser();
      if (user != null) {
        state = state.copyWith(
          isLoading: false,
          user: user,
          isAuthenticated: true,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> _checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    try {
      final user = await _repository.getCurrentUser();
      if (user != null) {
        state = state.copyWith(
          isLoading: false,
          user: user,
          isAuthenticated: true,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> register(String email, String password, String name) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await _repository.register(
        RegisterRequest(
          username: name,
          email: email.trim(),
          password: password,
        ),
      );
      print("User: $name");
      state = state.copyWith(isLoading: false, errorMessage: null);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final response = await _repository.login(
        LoginRequest(email: email.trim(), password: password),
      );
      print("User: ${response.user}");
      state = state.copyWith(
        isLoading: false,
        user: response.user,
        isAuthenticated: true,
        errorMessage: null,
      );
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);
    await _repository.logout();
    state = const AuthState(); // Reset về trạng thái ban đầu
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final isAuthenticatedProvider = Provider<bool>(
  (ref) => ref.watch(authProvider).isAuthenticated,
);

final currentUserProvider = Provider<UserModel?>(
  (ref) => ref.watch(authProvider).user,
);

final authLoadingProvider = Provider<bool>(
  (ref) => ref.watch(authProvider).isLoading,
);
