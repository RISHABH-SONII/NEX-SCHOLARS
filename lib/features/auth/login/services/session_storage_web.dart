import 'dart:convert';

import 'package:web/web.dart' as web;

import '../models/session_model.dart';
import 'session_storage_base.dart';

const _sessionKey = 'nexscholars_session';

SessionStorage createSessionStorage() => _WebSessionStorage();

class _WebSessionStorage implements SessionStorage {
  @override
  SessionModel? read() {
    final value = web.window.sessionStorage.getItem(_sessionKey);
    if (value == null) return null;

    try {
      final session = SessionModel.fromJson(
        jsonDecode(value) as Map<String, dynamic>,
      );
      if (session.expiresAt.isBefore(DateTime.now())) {
        clear();
        return null;
      }
      return session;
    } catch (_) {
      clear();
      return null;
    }
  }

  @override
  void save(SessionModel session) {
    web.window.sessionStorage.setItem(
      _sessionKey,
      jsonEncode(session.toJson()),
    );
  }

  @override
  void clear() {
    web.window.sessionStorage.removeItem(_sessionKey);
  }
}
