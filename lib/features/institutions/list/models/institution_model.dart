import 'package:freezed_annotation/freezed_annotation.dart';

part 'institution_model.freezed.dart';
part 'institution_model.g.dart';

@freezed
abstract class InstitutionModel with _$InstitutionModel {
  const factory InstitutionModel({
    required String id,
    required String name,
    required String code,
    required String region,
    required String subscriptionPlan,
    required String subscriptionStatus,
    required int capacityUsed,
    required int capacityTotal,
    required String status,
    required String lastActivity,
    required int colleges,
    required int examGroups,
    required List<InstitutionMetricModel> metrics,
    required List<InstitutionActivityModel> activity,
    required List<InstitutionAlertModel> alerts,
  }) = _InstitutionModel;

  factory InstitutionModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionModelFromJson(json);
}

@freezed
abstract class InstitutionMetricModel with _$InstitutionMetricModel {
  const factory InstitutionMetricModel({
    required String label,
    required String value,
    required double trend,
  }) = _InstitutionMetricModel;

  factory InstitutionMetricModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionMetricModelFromJson(json);
}

@freezed
abstract class InstitutionActivityModel with _$InstitutionActivityModel {
  const factory InstitutionActivityModel({
    required String title,
    required String timestamp,
    required String actor,
  }) = _InstitutionActivityModel;

  factory InstitutionActivityModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionActivityModelFromJson(json);
}

@freezed
abstract class InstitutionAlertModel with _$InstitutionAlertModel {
  const factory InstitutionAlertModel({
    required String title,
    required String severity,
    required String status,
  }) = _InstitutionAlertModel;

  factory InstitutionAlertModel.fromJson(Map<String, dynamic> json) =>
      _$InstitutionAlertModelFromJson(json);
}
