import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/notification_model.dart';

final notificationsServiceProvider = Provider<NotificationsService>(
  (ref) => MockNotificationsService(),
);

abstract class NotificationsService {
  Future<List<NotificationModel>> getNotifications();
}

class MockNotificationsService implements NotificationsService {
  @override
  Future<List<NotificationModel>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: 650));
    final jsonText = await rootBundle.loadString(
      'assets/mock/notifications/notifications.json',
    );
    final items = jsonDecode(jsonText) as List<dynamic>;
    return items
        .map((item) => NotificationModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
