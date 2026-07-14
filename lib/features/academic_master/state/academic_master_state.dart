import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/academic_master_model.dart';

part 'academic_master_state.freezed.dart';

@freezed
abstract class AcademicMasterState with _$AcademicMasterState {
  const factory AcademicMasterState({
    @Default(false) bool loading,
    String? error,
    AcademicMasterBundleModel? data,
    SubjectModel? selectedSubject,
    TopicModel? selectedTopic,
    @Default(<String>[]) List<String> expandedSubjects,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('name') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
    @Default(false) bool bulkMode,
  }) = _AcademicMasterState;
}
