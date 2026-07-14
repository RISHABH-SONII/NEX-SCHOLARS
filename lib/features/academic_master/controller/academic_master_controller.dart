import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/academic_master_model.dart';
import '../repositories/academic_master_repository.dart';
import '../state/academic_master_state.dart';

final academicMasterControllerProvider =
    NotifierProvider<AcademicMasterController, AcademicMasterState>(
      AcademicMasterController.new,
    );

class AcademicMasterController extends Notifier<AcademicMasterState> {
  @override
  AcademicMasterState build() {
    Future.microtask(load);
    return const AcademicMasterState(loading: true);
  }

  List<SubjectModel> get filteredSubjects {
    final subjects = state.data?.subjects ?? const <SubjectModel>[];
    final query = state.searchQuery.toLowerCase();
    return subjects.where((subject) {
      final matchesSearch =
          query.isEmpty ||
          subject.name.toLowerCase().contains(query) ||
          subject.code.toLowerCase().contains(query) ||
          subject.domain.toLowerCase().contains(query);
      final matchesFilter =
          state.filter == 'All' || subject.status == state.filter;
      return matchesSearch && matchesFilter;
    }).toList();
  }

  List<TopicModel> topicsFor(String subjectId) =>
      state.data?.topics
          .where((topic) => topic.subjectId == subjectId)
          .toList() ??
      const [];

  List<ConceptModel> conceptsFor(String topicId) =>
      state.data?.concepts
          .where((concept) => concept.topicId == topicId)
          .toList() ??
      const [];

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref
          .read(academicMasterRepositoryProvider)
          .loadAcademicMaster();
      state = state.copyWith(
        loading: false,
        data: data,
        selectedSubject: data.subjects.isEmpty ? null : data.subjects.first,
        expandedSubjects: data.subjects.isEmpty
            ? const []
            : [data.subjects.first.id],
      );
    } on AcademicMasterRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected academic master error.',
      );
    }
  }

  void search(String query) =>
      state = state.copyWith(searchQuery: query, page: 1);
  void filter(String filter) => state = state.copyWith(filter: filter, page: 1);
  void selectSubject(SubjectModel subject) =>
      state = state.copyWith(selectedSubject: subject);
  void selectTopic(TopicModel topic) =>
      state = state.copyWith(selectedTopic: topic);
  void toggleBulkMode() => state = state.copyWith(bulkMode: !state.bulkMode);

  void toggleSubject(String id) {
    final expanded = [...state.expandedSubjects];
    expanded.contains(id) ? expanded.remove(id) : expanded.add(id);
    state = state.copyWith(expandedSubjects: expanded);
  }
}
