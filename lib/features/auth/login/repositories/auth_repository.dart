import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/session_model.dart';
import '../services/auth_service.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(authServiceProvider));
});

class AuthRepository {
  const AuthRepository(this._service);

  final AuthService _service;

  Future<SessionModel> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) {
    return _service.login(
      email: email.trim(),
      password: password,
      rememberMe: rememberMe,
    );
  }
}
