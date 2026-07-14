import 'package:freezed_annotation/freezed_annotation.dart';

part 'academic_master_model.freezed.dart';
part 'academic_master_model.g.dart';

@freezed
abstract class SubjectModel with _$SubjectModel {
  const factory SubjectModel({
    required String id,
    required String name,
    required String code,
    required String domain,
    required String status,
  }) = _SubjectModel;

  factory SubjectModel.fromJson(Map<String, dynamic> json) =>
      _$SubjectModelFromJson(json);
}

@freezed
abstract class TopicModel with _$TopicModel {
  const factory TopicModel({
    required String id,
    required String subjectId,
    required String name,
    required int weightage,
    required String status,
  }) = _TopicModel;

  factory TopicModel.fromJson(Map<String, dynamic> json) =>
      _$TopicModelFromJson(json);
}

@freezed
abstract class ConceptModel with _$ConceptModel {
  const factory ConceptModel({
    required String id,
    required String topicId,
    required String name,
    required String difficulty,
    required int questionCount,
  }) = _ConceptModel;

  factory ConceptModel.fromJson(Map<String, dynamic> json) =>
      _$ConceptModelFromJson(json);
}

@freezed
abstract class AcademicMasterBundleModel with _$AcademicMasterBundleModel {
  const factory AcademicMasterBundleModel({
    required List<SubjectModel> subjects,
    required List<TopicModel> topics,
    required List<ConceptModel> concepts,
  }) = _AcademicMasterBundleModel;

  factory AcademicMasterBundleModel.fromJson(Map<String, dynamic> json) =>
      _$AcademicMasterBundleModelFromJson(json);
}
