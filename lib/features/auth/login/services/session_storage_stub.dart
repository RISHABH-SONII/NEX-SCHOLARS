import '../models/session_model.dart';
import 'session_storage_base.dart';

SessionStorage createSessionStorage() => _NoopSessionStorage();

class _NoopSessionStorage implements SessionStorage {
  @override
  SessionModel? read() => null;

  @override
  void save(SessionModel session) {}

  @override
  void clear() {}
}
