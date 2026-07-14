import 'package:freezed_annotation/freezed_annotation.dart';

part 'exam_config_model.freezed.dart';
part 'exam_config_model.g.dart';

@freezed
abstract class ExamRuleModel with _$ExamRuleModel {
  const factory ExamRuleModel({
    required String id,
    required String name,
    required String category,
    required String status,
    required int maxQuestions,
    required int durationMinutes,
    required bool negativeMarking,
    required List<String> dependencies,
  }) = _ExamRuleModel;

  factory ExamRuleModel.fromJson(Map<String, dynamic> json) =>
      _$ExamRuleModelFromJson(json);
}

@freezed
abstract class UiConfigModel with _$UiConfigModel {
  const factory UiConfigModel({
    required String id,
    required String name,
    required String theme,
    required bool calculator,
    required bool sectionTimer,
    required bool questionPalette,
  }) = _UiConfigModel;

  factory UiConfigModel.fromJson(Map<String, dynamic> json) =>
      _$UiConfigModelFromJson(json);
}

@freezed
abstract class BehaviorConfigModel with _$BehaviorConfigModel {
  const factory BehaviorConfigModel({
    required String id,
    required String name,
    required bool shuffleQuestions,
    required bool allowReview,
    required bool autoSubmit,
    required int warningThresholdMinutes,
  }) = _BehaviorConfigModel;

  factory BehaviorConfigModel.fromJson(Map<String, dynamic> json) =>
      _$BehaviorConfigModelFromJson(json);
}

@freezed
abstract class ExamConfigBundleModel with _$ExamConfigBundleModel {
  const factory ExamConfigBundleModel({
    required List<ExamRuleModel> rules,
    required List<UiConfigModel> uiConfigs,
    required List<BehaviorConfigModel> behaviorConfigs,
  }) = _ExamConfigBundleModel;

  factory ExamConfigBundleModel.fromJson(Map<String, dynamic> json) =>
      _$ExamConfigBundleModelFromJson(json);
}
