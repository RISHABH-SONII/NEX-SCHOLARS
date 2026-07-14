import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_model.dart';
import '../repositories/subscription_repository.dart';
import '../state/subscriptions_list_state.dart';

final subscriptionsListControllerProvider =
    NotifierProvider<SubscriptionsListController, SubscriptionsListState>(
      SubscriptionsListController.new,
    );

class SubscriptionsListController extends Notifier<SubscriptionsListState> {
  @override
  SubscriptionsListState build() {
    Future.microtask(load);
    return const SubscriptionsListState(loading: true);
  }

  List<SubscriptionModel> get filteredData {
    final query = state.searchQuery.toLowerCase();
    final filtered = state.data.where((item) {
      final matchesSearch =
          query.isEmpty ||
          item.institution.toLowerCase().contains(query) ||
          item.scopeName.toLowerCase().contains(query) ||
          item.examType.toLowerCase().contains(query) ||
          item.grade.toLowerCase().contains(query) ||
          (item.subject ?? '').toLowerCase().contains(query);
      final matchesStatus =
          state.statusFilter == 'All' || item.status == state.statusFilter;
      final matchesScope =
          state.scopeTypeFilter == 'All' ||
          item.scopeType == state.scopeTypeFilter;
      final matchesExam =
          state.examTypeFilter == 'All' ||
          item.examType == state.examTypeFilter;
      final matchesGrade =
          state.gradeFilter == 'All' || item.grade == state.gradeFilter;
      return matchesSearch &&
          matchesStatus &&
          matchesScope &&
          matchesExam &&
          matchesGrade;
    }).toList();

    filtered.sort((a, b) {
      final comparison = switch (state.sortBy) {
        'scopeType' => a.scopeType.compareTo(b.scopeType),
        'scopeName' => a.scopeName.compareTo(b.scopeName),
        'examType' => a.examType.compareTo(b.examType),
        'grade' => a.grade.compareTo(b.grade),
        'validFrom' => a.startDate.compareTo(b.startDate),
        'validTo' => a.expiryDate.compareTo(b.expiryDate),
        'studentLimit' => a.studentLimit.compareTo(b.studentLimit),
        'weeklyLimit' => a.weeklyTestLimit.compareTo(b.weeklyTestLimit),
        'monthlyLimit' => a.monthlyTestLimit.compareTo(b.monthlyTestLimit),
        'yearlyLimit' => a.yearlyTestLimit.compareTo(b.yearlyTestLimit),
        'status' => a.status.compareTo(b.status),
        _ => a.scopeName.compareTo(b.scopeName),
      };
      return state.sortDescending ? -comparison : comparison;
    });
    return filtered;
  }

  List<SubscriptionModel> get pagedData {
    final start = (state.page - 1) * state.pageSize;
    final data = filteredData;
    if (start >= data.length) return const [];
    return data.sublist(start, (start + state.pageSize).clamp(0, data.length));
  }

  int get pageCount {
    if (filteredData.isEmpty) return 1;
    return (filteredData.length / state.pageSize).ceil();
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref
          .read(subscriptionRepositoryProvider)
          .loadSubscriptions();
      state = state.copyWith(loading: false, data: data);
    } on SubscriptionRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected subscription error.',
      );
    }
  }

  void search(String query) =>
      state = state.copyWith(searchQuery: query, page: 1);
  void setStatusFilter(String filter) =>
      state = state.copyWith(statusFilter: filter, page: 1);
  void setScopeTypeFilter(String filter) =>
      state = state.copyWith(scopeTypeFilter: filter, page: 1);
  void setExamTypeFilter(String filter) =>
      state = state.copyWith(examTypeFilter: filter, page: 1);
  void setGradeFilter(String filter) =>
      state = state.copyWith(gradeFilter: filter, page: 1);

  void sort(String sortBy) {
    final descending = state.sortBy == sortBy ? !state.sortDescending : false;
    state = state.copyWith(sortBy: sortBy, sortDescending: descending);
  }

  void changePage(int page) {
    state = state.copyWith(page: page.clamp(1, pageCount));
  }

  Future<void> softDelete(String id) async {
    state = state.copyWith(loading: true, error: null);
    try {
      await ref.read(subscriptionRepositoryProvider).softDeleteSubscription(id);
      final data = await ref
          .read(subscriptionRepositoryProvider)
          .loadSubscriptions();
      state = state.copyWith(loading: false, data: data);
    } on SubscriptionRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Subscription could not be deleted.',
      );
    }
  }
}
