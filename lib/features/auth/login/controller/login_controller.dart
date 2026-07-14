import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/auth_repository.dart';
import '../services/auth_service.dart';
import '../state/login_state.dart';
import 'session_controller.dart';

final loginControllerProvider = NotifierProvider<LoginController, LoginState>(
  LoginController.new,
);

class LoginController extends Notifier<LoginState> {
  @override
  LoginState build() => const LoginState();

  void setRememberMe(bool value) {
    state = state.copyWith(rememberMe: value, error: null);
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final session = await ref
          .read(authRepositoryProvider)
          .login(
            email: email,
            password: password,
            rememberMe: state.rememberMe,
          );
      ref.read(sessionControllerProvider.notifier).setSession(session);
      state = state.copyWith(loading: false);
      return true;
    } on AuthException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
      return false;
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unable to complete login. Please try again.',
      );
      return false;
    }
  }
}
