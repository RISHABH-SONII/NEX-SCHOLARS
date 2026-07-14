import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dashboard_metrics_model.dart';
import '../services/dashboard_service.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(dashboardServiceProvider));
});

class DashboardRepository {
  const DashboardRepository(this._service);

  final DashboardService _service;

  Future<DashboardMetricsModel> loadOverview() async {
    try {
      return await _service.getDashboardMetrics();
    } catch (error) {
      throw DashboardRepositoryException(
        'Dashboard metrics could not be loaded.',
      );
    }
  }
}

class DashboardRepositoryException implements Exception {
  const DashboardRepositoryException(this.message);

  final String message;
}
