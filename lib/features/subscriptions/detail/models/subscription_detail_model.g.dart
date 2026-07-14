// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionDetailModelImpl _$$SubscriptionDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionDetailModelImpl(
      overview:
          SubscriptionModel.fromJson(json['overview'] as Map<String, dynamic>),
      institution: SubscriptionInstitutionInfoModel.fromJson(
          json['institution'] as Map<String, dynamic>),
      scope: (json['scope'] as List<dynamic>)
          .map(
              (e) => SubscriptionScopeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      usageMetrics: (json['usageMetrics'] as List<dynamic>)
          .map((e) =>
              SubscriptionUsageMetricModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      analytics: (json['analytics'] as List<dynamic>)
          .map((e) => UsagePointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      capacity: (json['capacity'] as List<dynamic>)
          .map((e) =>
              SubscriptionCapacityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      activity: (json['activity'] as List<dynamic>)
          .map((e) =>
              SubscriptionActivityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      alerts: (json['alerts'] as List<dynamic>)
          .map(
              (e) => SubscriptionAlertModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$SubscriptionDetailModelImplToJson(
        _$SubscriptionDetailModelImpl instance) =>
    <String, dynamic>{
      'overview': instance.overview,
      'institution': instance.institution,
      'scope': instance.scope,
      'usageMetrics': instance.usageMetrics,
      'analytics': instance.analytics,
      'capacity': instance.capacity,
      'activity': instance.activity,
      'alerts': instance.alerts,
    };

_$SubscriptionInstitutionInfoModelImpl
    _$$SubscriptionInstitutionInfoModelImplFromJson(
            Map<String, dynamic> json) =>
        _$SubscriptionInstitutionInfoModelImpl(
          id: json['id'] as String,
          name: json['name'] as String,
          code: json['code'] as String,
          region: json['region'] as String,
          status: json['status'] as String,
        );

Map<String, dynamic> _$$SubscriptionInstitutionInfoModelImplToJson(
        _$SubscriptionInstitutionInfoModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'region': instance.region,
      'status': instance.status,
    };

_$SubscriptionScopeModelImpl _$$SubscriptionScopeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionScopeModelImpl(
      label: json['label'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$$SubscriptionScopeModelImplToJson(
        _$SubscriptionScopeModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
    };

_$SubscriptionUsageMetricModelImpl _$$SubscriptionUsageMetricModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionUsageMetricModelImpl(
      label: json['label'] as String,
      value: json['value'] as String,
      trend: (json['trend'] as num).toDouble(),
    );

Map<String, dynamic> _$$SubscriptionUsageMetricModelImplToJson(
        _$SubscriptionUsageMetricModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
      'trend': instance.trend,
    };

_$SubscriptionCapacityModelImpl _$$SubscriptionCapacityModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionCapacityModelImpl(
      label: json['label'] as String,
      used: (json['used'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$$SubscriptionCapacityModelImplToJson(
        _$SubscriptionCapacityModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'used': instance.used,
      'total': instance.total,
      'status': instance.status,
    };

_$SubscriptionActivityModelImpl _$$SubscriptionActivityModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionActivityModelImpl(
      title: json['title'] as String,
      actor: json['actor'] as String,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$$SubscriptionActivityModelImplToJson(
        _$SubscriptionActivityModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'actor': instance.actor,
      'timestamp': instance.timestamp,
    };

_$SubscriptionAlertModelImpl _$$SubscriptionAlertModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionAlertModelImpl(
      title: json['title'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$SubscriptionAlertModelImplToJson(
        _$SubscriptionAlertModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'severity': instance.severity,
      'status': instance.status,
    };
