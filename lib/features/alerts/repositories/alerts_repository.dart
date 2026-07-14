import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/alert_model.dart';
import '../services/alerts_service.dart';

final alertsRepositoryProvider = Provider<AlertsRepository>((ref) {
  return AlertsRepository(ref.watch(alertsServiceProvider));
});

class AlertsRepository {
  const AlertsRepository(this._service);

  final AlertsService _service;

  Future<List<AlertModel>> loadAlerts() async {
    try {
      return await _service.getAlerts();
    } catch (_) {
      throw const AlertsRepositoryException('Alerts could not be loaded.');
    }
  }
}

class AlertsRepositoryException implements Exception {
  const AlertsRepositoryException(this.message);
  final String message;
}
