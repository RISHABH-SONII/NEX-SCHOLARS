import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/session_model.dart';

final authServiceProvider = Provider<AuthService>((ref) => MockAuthService());

abstract class AuthService {
  Future<SessionModel> login({
    required String email,
    required String password,
    required bool rememberMe,
  });
}

class MockAuthService implements AuthService {
  @override
  Future<SessionModel> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (!email.contains('@') || password.length < 6) {
      throw const AuthException(
        'Use a valid email and a 6+ character password.',
      );
    }

    return SessionModel(
      token: 'mock.jwt.${DateTime.now().millisecondsSinceEpoch}',
      userId: 'usr_admin_001',
      name: 'NexScholars',
      email: email,
      roles: const ['admin', 'operations'],
      expiresAt: DateTime.now().add(Duration(days: rememberMe ? 14 : 1)),
    );
  }
}

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}
