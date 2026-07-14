import 'package:freezed_annotation/freezed_annotation.dart';

import '../../list/models/subscription_model.dart';

part 'subscription_detail_model.freezed.dart';
part 'subscription_detail_model.g.dart';

@freezed
abstract class SubscriptionDetailModel with _$SubscriptionDetailModel {
  const factory SubscriptionDetailModel({
    required SubscriptionModel overview,
    required SubscriptionInstitutionInfoModel institution,
    required List<SubscriptionScopeModel> scope,
    required List<SubscriptionUsageMetricModel> usageMetrics,
    required List<UsagePointModel> analytics,
    required List<SubscriptionCapacityModel> capacity,
    required List<SubscriptionActivityModel> activity,
    required List<SubscriptionAlertModel> alerts,
  }) = _SubscriptionDetailModel;

  factory SubscriptionDetailModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDetailModelFromJson(json);
}

@freezed
abstract class SubscriptionInstitutionInfoModel
    with _$SubscriptionInstitutionInfoModel {
  const factory SubscriptionInstitutionInfoModel({
    required String id,
    required String name,
    required String code,
    required String region,
    required String status,
  }) = _SubscriptionInstitutionInfoModel;

  factory SubscriptionInstitutionInfoModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SubscriptionInstitutionInfoModelFromJson(json);
}

@freezed
abstract class SubscriptionScopeModel with _$SubscriptionScopeModel {
  const factory SubscriptionScopeModel({
    required String label,
    required String value,
  }) = _SubscriptionScopeModel;

  factory SubscriptionScopeModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionScopeModelFromJson(json);
}

@freezed
abstract class SubscriptionUsageMetricModel
    with _$SubscriptionUsageMetricModel {
  const factory SubscriptionUsageMetricModel({
    required String label,
    required String value,
    required double trend,
  }) = _SubscriptionUsageMetricModel;

  factory SubscriptionUsageMetricModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionUsageMetricModelFromJson(json);
}

@freezed
abstract class SubscriptionCapacityModel with _$SubscriptionCapacityModel {
  const factory SubscriptionCapacityModel({
    required String label,
    required int used,
    required int total,
    required String status,
  }) = _SubscriptionCapacityModel;

  factory SubscriptionCapacityModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCapacityModelFromJson(json);
}

@freezed
abstract class SubscriptionActivityModel with _$SubscriptionActivityModel {
  const factory SubscriptionActivityModel({
    required String title,
    required String actor,
    required String timestamp,
  }) = _SubscriptionActivityModel;

  factory SubscriptionActivityModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionActivityModelFromJson(json);
}

@freezed
abstract class SubscriptionAlertModel with _$SubscriptionAlertModel {
  const factory SubscriptionAlertModel({
    required String title,
    required String severity,
    required String status,
  }) = _SubscriptionAlertModel;

  factory SubscriptionAlertModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionAlertModelFromJson(json);
}
