import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/exam_config_model.dart';
import '../repositories/exam_config_repository.dart';
import '../state/exam_config_state.dart';

final examConfigControllerProvider =
    NotifierProvider<ExamConfigController, ExamConfigState>(
      ExamConfigController.new,
    );

class ExamConfigController extends Notifier<ExamConfigState> {
  @override
  ExamConfigState build() {
    Future.microtask(load);
    return const ExamConfigState(loading: true);
  }

  List<ExamRuleModel> get filteredRules {
    final rules = state.data?.rules ?? const <ExamRuleModel>[];
    final query = state.searchQuery.toLowerCase();
    return rules.where((rule) {
      final matchesSearch =
          query.isEmpty ||
          rule.name.toLowerCase().contains(query) ||
          rule.category.toLowerCase().contains(query);
      final matchesFilter =
          state.filter == 'All' || rule.status == state.filter;
      return matchesSearch && matchesFilter;
    }).toList();
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref
          .read(examConfigRepositoryProvider)
          .loadConfiguration();
      state = state.copyWith(
        loading: false,
        data: data,
        selectedRule: data.rules.isEmpty ? null : data.rules.first,
        dependencyWarnings: data.rules.any(
          (rule) => rule.dependencies.isNotEmpty,
        ),
      );
    } on ExamConfigRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected configuration error.',
      );
    }
  }

  void selectTab(String tab) => state = state.copyWith(selectedTab: tab);
  void search(String query) =>
      state = state.copyWith(searchQuery: query, page: 1);
  void filter(String filter) => state = state.copyWith(filter: filter, page: 1);
  void selectRule(ExamRuleModel rule) =>
      state = state.copyWith(selectedRule: rule);

  Future<void> publish() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final version = await ref
          .read(examConfigRepositoryProvider)
          .publishVersion(state.version);
      state = state.copyWith(loading: false, version: version);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Version could not be published.',
      );
    }
  }
}
