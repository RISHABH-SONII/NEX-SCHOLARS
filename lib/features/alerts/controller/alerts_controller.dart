import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/alert_model.dart';
import '../repositories/alerts_repository.dart';
import '../state/alerts_state.dart';

final alertsControllerProvider =
    NotifierProvider<AlertsController, AlertsState>(AlertsController.new);

class AlertsController extends Notifier<AlertsState> {
  @override
  AlertsState build() {
    Future.microtask(load);
    return const AlertsState(loading: true);
  }

  List<AlertModel> get filteredData {
    final query = state.searchQuery.toLowerCase();
    return state.data.where((alert) {
      final matchesSearch =
          query.isEmpty ||
          alert.title.toLowerCase().contains(query) ||
          alert.institution.toLowerCase().contains(query) ||
          alert.category.toLowerCase().contains(query);
      final matchesSeverity =
          state.severityFilter == 'All' ||
          alert.severity == state.severityFilter;
      final matchesStatus =
          state.statusFilter == 'All' || alert.status == state.statusFilter;
      return matchesSearch && matchesSeverity && matchesStatus;
    }).toList();
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref.read(alertsRepositoryProvider).loadAlerts();
      state = state.copyWith(
        loading: false,
        data: data,
        selectedAlert: data.isEmpty ? null : data.first,
      );
    } on AlertsRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(loading: false, error: 'Unexpected alerts error.');
    }
  }

  void search(String query) =>
      state = state.copyWith(searchQuery: query, page: 1);
  void setSeverityFilter(String filter) =>
      state = state.copyWith(severityFilter: filter, page: 1);
  void setStatusFilter(String filter) =>
      state = state.copyWith(statusFilter: filter, page: 1);
  void select(AlertModel alert) => state = state.copyWith(selectedAlert: alert);
}
