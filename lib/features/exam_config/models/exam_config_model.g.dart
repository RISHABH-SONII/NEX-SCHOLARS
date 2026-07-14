// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam_config_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExamRuleModelImpl _$$ExamRuleModelImplFromJson(Map<String, dynamic> json) =>
    _$ExamRuleModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      status: json['status'] as String,
      maxQuestions: (json['maxQuestions'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      negativeMarking: json['negativeMarking'] as bool,
      dependencies: (json['dependencies'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$ExamRuleModelImplToJson(_$ExamRuleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'status': instance.status,
      'maxQuestions': instance.maxQuestions,
      'durationMinutes': instance.durationMinutes,
      'negativeMarking': instance.negativeMarking,
      'dependencies': instance.dependencies,
    };

_$UiConfigModelImpl _$$UiConfigModelImplFromJson(Map<String, dynamic> json) =>
    _$UiConfigModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      theme: json['theme'] as String,
      calculator: json['calculator'] as bool,
      sectionTimer: json['sectionTimer'] as bool,
      questionPalette: json['questionPalette'] as bool,
    );

Map<String, dynamic> _$$UiConfigModelImplToJson(_$UiConfigModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'theme': instance.theme,
      'calculator': instance.calculator,
      'sectionTimer': instance.sectionTimer,
      'questionPalette': instance.questionPalette,
    };

_$BehaviorConfigModelImpl _$$BehaviorConfigModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BehaviorConfigModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      shuffleQuestions: json['shuffleQuestions'] as bool,
      allowReview: json['allowReview'] as bool,
      autoSubmit: json['autoSubmit'] as bool,
      warningThresholdMinutes: (json['warningThresholdMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$$BehaviorConfigModelImplToJson(
        _$BehaviorConfigModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'shuffleQuestions': instance.shuffleQuestions,
      'allowReview': instance.allowReview,
      'autoSubmit': instance.autoSubmit,
      'warningThresholdMinutes': instance.warningThresholdMinutes,
    };

_$ExamConfigBundleModelImpl _$$ExamConfigBundleModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ExamConfigBundleModelImpl(
      rules: (json['rules'] as List<dynamic>)
          .map((e) => ExamRuleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      uiConfigs: (json['uiConfigs'] as List<dynamic>)
          .map((e) => UiConfigModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      behaviorConfigs: (json['behaviorConfigs'] as List<dynamic>)
          .map((e) => BehaviorConfigModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$ExamConfigBundleModelImplToJson(
        _$ExamConfigBundleModelImpl instance) =>
    <String, dynamic>{
      'rules': instance.rules,
      'uiConfigs': instance.uiConfigs,
      'behaviorConfigs': instance.behaviorConfigs,
    };
