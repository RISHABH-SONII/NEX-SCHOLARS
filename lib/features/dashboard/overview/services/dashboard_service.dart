import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dashboard_metrics_model.dart';

final dashboardServiceProvider = Provider<DashboardService>((ref) {
  return MockDashboardService();
});

abstract class DashboardService {
  Future<DashboardMetricsModel> getDashboardMetrics();
}

class MockDashboardService implements DashboardService {
  @override
  Future<DashboardMetricsModel> getDashboardMetrics() async {
    await Future.delayed(const Duration(milliseconds: 800));
    final jsonText = await rootBundle.loadString(
      'assets/mock/dashboard/dashboard_metrics.json',
    );
    return DashboardMetricsModel.fromJson(
      jsonDecode(jsonText) as Map<String, dynamic>,
    );
  }
}
