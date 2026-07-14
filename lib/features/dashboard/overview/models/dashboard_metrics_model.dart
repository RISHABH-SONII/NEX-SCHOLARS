import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_metrics_model.freezed.dart';
part 'dashboard_metrics_model.g.dart';

@freezed
abstract class DashboardMetricsModel with _$DashboardMetricsModel {
  const factory DashboardMetricsModel({
    required List<KpiMetricModel> kpis,
    required List<ChartPointModel> institutionGrowth,
    required List<ChartPointModel> usageTrend,
    required List<SubscriptionMetricModel> subscriptionMetrics,
    required List<CapacityInsightModel> capacityInsights,
    required List<SystemHealthModel> systemHealth,
    required List<ActivityItemModel> activityFeed,
    required List<AlertSummaryModel> alerts,
  }) = _DashboardMetricsModel;

  factory DashboardMetricsModel.fromJson(Map<String, dynamic> json) =>
      _$DashboardMetricsModelFromJson(json);
}

@freezed
abstract class KpiMetricModel with _$KpiMetricModel {
  const factory KpiMetricModel({
    required String label,
    required String value,
    required double trend,
    required String trendLabel,
    required String icon,
  }) = _KpiMetricModel;

  factory KpiMetricModel.fromJson(Map<String, dynamic> json) =>
      _$KpiMetricModelFromJson(json);
}

@freezed
abstract class ChartPointModel with _$ChartPointModel {
  const factory ChartPointModel({
    required String label,
    required double value,
  }) = _ChartPointModel;

  factory ChartPointModel.fromJson(Map<String, dynamic> json) =>
      _$ChartPointModelFromJson(json);
}

@freezed
abstract class SubscriptionMetricModel with _$SubscriptionMetricModel {
  const factory SubscriptionMetricModel({
    required String plan,
    required int count,
    required double revenueShare,
  }) = _SubscriptionMetricModel;

  factory SubscriptionMetricModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionMetricModelFromJson(json);
}

@freezed
abstract class CapacityInsightModel with _$CapacityInsightModel {
  const factory CapacityInsightModel({
    required String label,
    required int used,
    required int total,
    required String status,
  }) = _CapacityInsightModel;

  factory CapacityInsightModel.fromJson(Map<String, dynamic> json) =>
      _$CapacityInsightModelFromJson(json);
}

@freezed
abstract class SystemHealthModel with _$SystemHealthModel {
  const factory SystemHealthModel({
    required String service,
    required double uptime,
    required String status,
  }) = _SystemHealthModel;

  factory SystemHealthModel.fromJson(Map<String, dynamic> json) =>
      _$SystemHealthModelFromJson(json);
}

@freezed
abstract class ActivityItemModel with _$ActivityItemModel {
  const factory ActivityItemModel({
    required String title,
    required String actor,
    required String timestamp,
    required String type,
  }) = _ActivityItemModel;

  factory ActivityItemModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityItemModelFromJson(json);
}

@freezed
abstract class AlertSummaryModel with _$AlertSummaryModel {
  const factory AlertSummaryModel({
    required String title,
    required String severity,
    required String status,
    required String timestamp,
  }) = _AlertSummaryModel;

  factory AlertSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$AlertSummaryModelFromJson(json);
}
