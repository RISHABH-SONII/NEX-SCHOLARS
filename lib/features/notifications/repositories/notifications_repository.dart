import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/notification_model.dart';
import '../services/notifications_service.dart';

final notificationsRepositoryProvider = Provider<NotificationsRepository>((
  ref,
) {
  return NotificationsRepository(ref.watch(notificationsServiceProvider));
});

class NotificationsRepository {
  const NotificationsRepository(this._service);

  final NotificationsService _service;

  Future<List<NotificationModel>> loadNotifications() async {
    try {
      return await _service.getNotifications();
    } catch (_) {
      throw const NotificationsRepositoryException(
        'Notifications could not be loaded.',
      );
    }
  }
}

class NotificationsRepositoryException implements Exception {
  const NotificationsRepositoryException(this.message);
  final String message;
}
