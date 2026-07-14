// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'institution_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InstitutionModelImpl _$$InstitutionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      region: json['region'] as String,
      subscriptionPlan: json['subscriptionPlan'] as String,
      subscriptionStatus: json['subscriptionStatus'] as String,
      capacityUsed: (json['capacityUsed'] as num).toInt(),
      capacityTotal: (json['capacityTotal'] as num).toInt(),
      status: json['status'] as String,
      lastActivity: json['lastActivity'] as String,
      colleges: (json['colleges'] as num).toInt(),
      examGroups: (json['examGroups'] as num).toInt(),
      metrics: (json['metrics'] as List<dynamic>)
          .map(
              (e) => InstitutionMetricModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      activity: (json['activity'] as List<dynamic>)
          .map((e) =>
              InstitutionActivityModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      alerts: (json['alerts'] as List<dynamic>)
          .map((e) => InstitutionAlertModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$InstitutionModelImplToJson(
        _$InstitutionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'region': instance.region,
      'subscriptionPlan': instance.subscriptionPlan,
      'subscriptionStatus': instance.subscriptionStatus,
      'capacityUsed': instance.capacityUsed,
      'capacityTotal': instance.capacityTotal,
      'status': instance.status,
      'lastActivity': instance.lastActivity,
      'colleges': instance.colleges,
      'examGroups': instance.examGroups,
      'metrics': instance.metrics,
      'activity': instance.activity,
      'alerts': instance.alerts,
    };

_$InstitutionMetricModelImpl _$$InstitutionMetricModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionMetricModelImpl(
      label: json['label'] as String,
      value: json['value'] as String,
      trend: (json['trend'] as num).toDouble(),
    );

Map<String, dynamic> _$$InstitutionMetricModelImplToJson(
        _$InstitutionMetricModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
      'trend': instance.trend,
    };

_$InstitutionActivityModelImpl _$$InstitutionActivityModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionActivityModelImpl(
      title: json['title'] as String,
      timestamp: json['timestamp'] as String,
      actor: json['actor'] as String,
    );

Map<String, dynamic> _$$InstitutionActivityModelImplToJson(
        _$InstitutionActivityModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'timestamp': instance.timestamp,
      'actor': instance.actor,
    };

_$InstitutionAlertModelImpl _$$InstitutionAlertModelImplFromJson(
        Map<String, dynamic> json) =>
    _$InstitutionAlertModelImpl(
      title: json['title'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$InstitutionAlertModelImplToJson(
        _$InstitutionAlertModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'severity': instance.severity,
      'status': instance.status,
    };
