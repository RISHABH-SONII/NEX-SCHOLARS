// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'institution_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstitutionDetailModelImpl _$$InstitutionDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionDetailModelImpl(
      overview:
          InstitutionModel.fromJson(json['overview'] as Map<String, dynamic>),
      colleges: (json['colleges'] as List<dynamic>)
          .map((e) =>
              InstitutionCollegeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      examGroups: (json['examGroups'] as List<dynamic>)
          .map((e) =>
              InstitutionExamGroupModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      mappings: (json['mappings'] as List<dynamic>)
          .map((e) =>
              InstitutionMappingModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      subscriptions: (json['subscriptions'] as List<dynamic>)
          .map((e) =>
              InstitutionSubscriptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      analytics: (json['analytics'] as List<dynamic>)
          .map((e) => InstitutionAnalyticsPointModel.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      alerts: (json['alerts'] as List<dynamic>)
          .map((e) => InstitutionAlertModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      activity: (json['activity'] as List<dynamic>)
          .map((e) =>
              InstitutionActivityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$InstitutionDetailModelImplToJson(
        _$InstitutionDetailModelImpl instance) =>
    <String, dynamic>{
      'overview': instance.overview,
      'colleges': instance.colleges,
      'examGroups': instance.examGroups,
      'mappings': instance.mappings,
      'subscriptions': instance.subscriptions,
      'analytics': instance.analytics,
      'alerts': instance.alerts,
      'activity': instance.activity,
    };

_$InstitutionCollegeModelImpl _$$InstitutionCollegeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionCollegeModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      status: json['status'] as String,
      students: (json['students'] as num).toInt(),
    );

Map<String, dynamic> _$$InstitutionCollegeModelImplToJson(
        _$InstitutionCollegeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': instance.status,
      'students': instance.students,
    };

_$InstitutionExamGroupModelImpl _$$InstitutionExamGroupModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionExamGroupModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      schedule: json['schedule'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$InstitutionExamGroupModelImplToJson(
        _$InstitutionExamGroupModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'schedule': instance.schedule,
      'status': instance.status,
    };

_$InstitutionMappingModelImpl _$$InstitutionMappingModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionMappingModelImpl(
      college: json['college'] as String,
      examGroup: json['examGroup'] as String,
      academicScope: json['academicScope'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$InstitutionMappingModelImplToJson(
        _$InstitutionMappingModelImpl instance) =>
    <String, dynamic>{
      'college': instance.college,
      'examGroup': instance.examGroup,
      'academicScope': instance.academicScope,
      'status': instance.status,
    };

_$InstitutionSubscriptionModelImpl _$$InstitutionSubscriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionSubscriptionModelImpl(
      id: json['id'] as String,
      plan: json['plan'] as String,
      status: json['status'] as String,
      expiryDate: json['expiryDate'] as String,
      usageUsed: (json['usageUsed'] as num).toInt(),
      usageTotal: (json['usageTotal'] as num).toInt(),
    );

Map<String, dynamic> _$$InstitutionSubscriptionModelImplToJson(
        _$InstitutionSubscriptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'plan': instance.plan,
      'status': instance.status,
      'expiryDate': instance.expiryDate,
      'usageUsed': instance.usageUsed,
      'usageTotal': instance.usageTotal,
    };

_$InstitutionAnalyticsPointModelImpl
    _$$InstitutionAnalyticsPointModelImplFromJson(Map<String, dynamic> json) =>
        _$InstitutionAnalyticsPointModelImpl(
          label: json['label'] as String,
          attempts: (json['attempts'] as num).toDouble(),
          completion: (json['completion'] as num).toDouble(),
        );

Map<String, dynamic> _$$InstitutionAnalyticsPointModelImplToJson(
        _$InstitutionAnalyticsPointModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'attempts': instance.attempts,
      'completion': instance.completion,
    };
