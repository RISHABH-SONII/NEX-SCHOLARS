import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/institution_model.dart';
import '../repositories/institution_repository.dart';
import '../state/institutions_list_state.dart';

final institutionsListControllerProvider =
    NotifierProvider<InstitutionsListController, InstitutionsListState>(
      InstitutionsListController.new,
    );

class InstitutionsListController extends Notifier<InstitutionsListState> {
  @override
  InstitutionsListState build() {
    Future.microtask(load);
    return const InstitutionsListState(loading: true);
  }

  List<InstitutionModel> get filteredData {
    final query = state.searchQuery.toLowerCase();
    final filtered = state.data.where((institution) {
      final matchesSearch =
          query.isEmpty ||
          institution.name.toLowerCase().contains(query) ||
          institution.code.toLowerCase().contains(query) ||
          institution.region.toLowerCase().contains(query);
      final matchesStatus =
          state.statusFilter == 'All' ||
          institution.status == state.statusFilter;
      final matchesSubscription =
          state.subscriptionFilter == 'All' ||
          institution.subscriptionPlan == state.subscriptionFilter;
      return matchesSearch && matchesStatus && matchesSubscription;
    }).toList();

    filtered.sort((a, b) {
      final comparison = switch (state.sortBy) {
        'code' => a.code.compareTo(b.code),
        'subscription' => a.subscriptionPlan.compareTo(b.subscriptionPlan),
        'capacity' => a.capacityUsed.compareTo(b.capacityUsed),
        'status' => a.status.compareTo(b.status),
        'lastActivity' => a.lastActivity.compareTo(b.lastActivity),
        _ => a.name.compareTo(b.name),
      };
      return state.sortDescending ? -comparison : comparison;
    });

    return filtered;
  }

  List<InstitutionModel> get pagedData {
    final start = (state.page - 1) * state.pageSize;
    final data = filteredData;
    if (start >= data.length) return const [];
    final end = (start + state.pageSize).clamp(0, data.length);
    return data.sublist(start, end);
  }

  int get pageCount {
    final length = filteredData.length;
    if (length == 0) return 1;
    return (length / state.pageSize).ceil();
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref
          .read(institutionRepositoryProvider)
          .loadInstitutions();
      state = state.copyWith(loading: false, data: data);
    } on InstitutionRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected institution error.',
      );
    }
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query, page: 1);
  }

  void setStatusFilter(String filter) {
    state = state.copyWith(statusFilter: filter, page: 1);
  }

  void setSubscriptionFilter(String filter) {
    state = state.copyWith(subscriptionFilter: filter, page: 1);
  }

  void sort(String sortBy) {
    final descending = state.sortBy == sortBy ? !state.sortDescending : false;
    state = state.copyWith(sortBy: sortBy, sortDescending: descending);
  }

  void changePage(int page) {
    state = state.copyWith(page: page.clamp(1, pageCount));
  }
}
