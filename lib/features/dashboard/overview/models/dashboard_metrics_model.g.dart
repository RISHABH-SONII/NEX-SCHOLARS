// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_metrics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardMetricsModelImpl _$$DashboardMetricsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$DashboardMetricsModelImpl(
      kpis: (json['kpis'] as List<dynamic>)
          .map((e) => KpiMetricModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      institutionGrowth: (json['institutionGrowth'] as List<dynamic>)
          .map((e) => ChartPointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      usageTrend: (json['usageTrend'] as List<dynamic>)
          .map((e) => ChartPointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      subscriptionMetrics: (json['subscriptionMetrics'] as List<dynamic>)
          .map((e) =>
              SubscriptionMetricModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      capacityInsights: (json['capacityInsights'] as List<dynamic>)
          .map((e) => CapacityInsightModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      systemHealth: (json['systemHealth'] as List<dynamic>)
          .map((e) => SystemHealthModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      activityFeed: (json['activityFeed'] as List<dynamic>)
          .map((e) => ActivityItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      alerts: (json['alerts'] as List<dynamic>)
          .map((e) => AlertSummaryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DashboardMetricsModelImplToJson(
        _$DashboardMetricsModelImpl instance) =>
    <String, dynamic>{
      'kpis': instance.kpis,
      'institutionGrowth': instance.institutionGrowth,
      'usageTrend': instance.usageTrend,
      'subscriptionMetrics': instance.subscriptionMetrics,
      'capacityInsights': instance.capacityInsights,
      'systemHealth': instance.systemHealth,
      'activityFeed': instance.activityFeed,
      'alerts': instance.alerts,
    };

_$KpiMetricModelImpl _$$KpiMetricModelImplFromJson(Map<String, dynamic> json) =>
    _$KpiMetricModelImpl(
      label: json['label'] as String,
      value: json['value'] as String,
      trend: (json['trend'] as num).toDouble(),
      trendLabel: json['trendLabel'] as String,
      icon: json['icon'] as String,
    );

Map<String, dynamic> _$$KpiMetricModelImplToJson(
        _$KpiMetricModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
      'trend': instance.trend,
      'trendLabel': instance.trendLabel,
      'icon': instance.icon,
    };

_$ChartPointModelImpl _$$ChartPointModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ChartPointModelImpl(
      label: json['label'] as String,
      value: (json['value'] as num).toDouble(),
    );

Map<String, dynamic> _$$ChartPointModelImplToJson(
        _$ChartPointModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
    };

_$SubscriptionMetricModelImpl _$$SubscriptionMetricModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionMetricModelImpl(
      plan: json['plan'] as String,
      count: (json['count'] as num).toInt(),
      revenueShare: (json['revenueShare'] as num).toDouble(),
    );

Map<String, dynamic> _$$SubscriptionMetricModelImplToJson(
        _$SubscriptionMetricModelImpl instance) =>
    <String, dynamic>{
      'plan': instance.plan,
      'count': instance.count,
      'revenueShare': instance.revenueShare,
    };

_$CapacityInsightModelImpl _$$CapacityInsightModelImplFromJson(
        Map<String, dynamic> json) =>
    _$CapacityInsightModelImpl(
      label: json['label'] as String,
      used: (json['used'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$$CapacityInsightModelImplToJson(
        _$CapacityInsightModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'used': instance.used,
      'total': instance.total,
      'status': instance.status,
    };

_$SystemHealthModelImpl _$$SystemHealthModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SystemHealthModelImpl(
      service: json['service'] as String,
      uptime: (json['uptime'] as num).toDouble(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$$SystemHealthModelImplToJson(
        _$SystemHealthModelImpl instance) =>
    <String, dynamic>{
      'service': instance.service,
      'uptime': instance.uptime,
      'status': instance.status,
    };

_$ActivityItemModelImpl _$$ActivityItemModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ActivityItemModelImpl(
      title: json['title'] as String,
      actor: json['actor'] as String,
      timestamp: json['timestamp'] as String,
      type: json['type'] as String,
    );

Map<String, dynamic> _$$ActivityItemModelImplToJson(
        _$ActivityItemModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'actor': instance.actor,
      'timestamp': instance.timestamp,
      'type': instance.type,
    };

_$AlertSummaryModelImpl _$$AlertSummaryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AlertSummaryModelImpl(
      title: json['title'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$$AlertSummaryModelImplToJson(
        _$AlertSummaryModelImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'severity': instance.severity,
      'status': instance.status,
      'timestamp': instance.timestamp,
    };
