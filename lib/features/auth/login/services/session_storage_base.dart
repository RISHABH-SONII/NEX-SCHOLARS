import '../models/session_model.dart';

abstract class SessionStorage {
  SessionModel? read();
  void save(SessionModel session);
  void clear();
}
