import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/exam_config_model.dart';

part 'exam_config_state.freezed.dart';

@freezed
abstract class ExamConfigState with _$ExamConfigState {
  const factory ExamConfigState({
    @Default(false) bool loading,
    String? error,
    ExamConfigBundleModel? data,
    ExamRuleModel? selectedRule,
    @Default('Question Rules') String selectedTab,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('name') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
    @Default('v12.0-draft') String version,
    @Default(false) bool dependencyWarnings,
  }) = _ExamConfigState;
}
