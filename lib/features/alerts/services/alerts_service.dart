import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/alert_model.dart';

final alertsServiceProvider = Provider<AlertsService>(
  (ref) => MockAlertsService(),
);

abstract class AlertsService {
  Future<List<AlertModel>> getAlerts();
}

class MockAlertsService implements AlertsService {
  @override
  Future<List<AlertModel>> getAlerts() async {
    await Future.delayed(const Duration(milliseconds: 700));
    final jsonText = await rootBundle.loadString(
      'assets/mock/alerts/alerts.json',
    );
    final items = jsonDecode(jsonText) as List<dynamic>;
    return items
        .map((item) => AlertModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
