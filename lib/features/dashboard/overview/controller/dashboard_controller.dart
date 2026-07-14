import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/dashboard_repository.dart';
import '../state/dashboard_state.dart';

final dashboardControllerProvider =
    NotifierProvider<DashboardController, DashboardState>(
      DashboardController.new,
    );

class DashboardController extends Notifier<DashboardState> {
  @override
  DashboardState build() {
    Future.microtask(load);
    return const DashboardState(loading: true);
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref.read(dashboardRepositoryProvider).loadOverview();
      state = state.copyWith(loading: false, data: data);
    } on DashboardRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected dashboard error.',
      );
    }
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query, page: 1);
  }

  void filter(String filter) {
    state = state.copyWith(selectedFilter: filter, page: 1);
  }

  void sort(String sortBy) {
    final descending = state.sortBy == sortBy ? !state.sortDescending : false;
    state = state.copyWith(sortBy: sortBy, sortDescending: descending);
  }

  void changePage(int page) {
    state = state.copyWith(page: page);
  }
}
