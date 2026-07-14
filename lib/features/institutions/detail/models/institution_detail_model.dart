import 'package:freezed_annotation/freezed_annotation.dart';

import '../../list/models/institution_model.dart';

part 'institution_detail_model.freezed.dart';
part 'institution_detail_model.g.dart';

@freezed
abstract class InstitutionDetailModel with _$InstitutionDetailModel {
  const factory InstitutionDetailModel({
    required InstitutionModel overview,
    required List<InstitutionCollegeModel> colleges,
    required List<InstitutionExamGroupModel> examGroups,
    required List<InstitutionMappingModel> mappings,
    required List<InstitutionSubscriptionModel> subscriptions,
    required List<InstitutionAnalyticsPointModel> analytics,
    required List<InstitutionAlertModel> alerts,
    required List<InstitutionActivityModel> activity,
  }) = _InstitutionDetailModel;

  factory InstitutionDetailModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionDetailModelFromJson(json);
}

@freezed
abstract class InstitutionCollegeModel with _$InstitutionCollegeModel {
  const factory InstitutionCollegeModel({
    required String id,
    required String name,
    required String status,
    required int students,
  }) = _InstitutionCollegeModel;

  factory InstitutionCollegeModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionCollegeModelFromJson(json);
}

@freezed
abstract class InstitutionExamGroupModel with _$InstitutionExamGroupModel {
  const factory InstitutionExamGroupModel({
    required String id,
    required String name,
    required String schedule,
    required String status,
  }) = _InstitutionExamGroupModel;

  factory InstitutionExamGroupModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionExamGroupModelFromJson(json);
}

@freezed
abstract class InstitutionMappingModel with _$InstitutionMappingModel {
  const factory InstitutionMappingModel({
    required String college,
    required String examGroup,
    required String academicScope,
    required String status,
  }) = _InstitutionMappingModel;

  factory InstitutionMappingModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionMappingModelFromJson(json);
}

@freezed
abstract class InstitutionSubscriptionModel
    with _$InstitutionSubscriptionModel {
  const factory InstitutionSubscriptionModel({
    required String id,
    required String plan,
    required String status,
    required String expiryDate,
    required int usageUsed,
    required int usageTotal,
  }) = _InstitutionSubscriptionModel;

  factory InstitutionSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionSubscriptionModelFromJson(json);
}

@freezed
abstract class InstitutionAnalyticsPointModel
    with _$InstitutionAnalyticsPointModel {
  const factory InstitutionAnalyticsPointModel({
    required String label,
    required double attempts,
    required double completion,
  }) = _InstitutionAnalyticsPointModel;

  factory InstitutionAnalyticsPointModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionAnalyticsPointModelFromJson(json);
}
