import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/session_model.dart';
import '../services/session_storage.dart';

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionModel?>(SessionController.new);

class SessionController extends Notifier<SessionModel?> {
  late final _storage = createSessionStorage();

  @override
  SessionModel? build() => _storage.read();

  void setSession(SessionModel session) {
    _storage.save(session);
    state = session;
  }

  void logout() {
    _storage.clear();
    state = null;
  }
}
