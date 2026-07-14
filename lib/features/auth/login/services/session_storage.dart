import 'session_storage_base.dart';
import 'session_storage_stub.dart'
    if (dart.library.html) 'session_storage_web.dart'
    as storage;

SessionStorage createSessionStorage() => storage.createSessionStorage();
