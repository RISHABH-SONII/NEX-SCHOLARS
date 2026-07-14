import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

@freezed
abstract class SubscriptionModel with _$SubscriptionModel {
  const factory SubscriptionModel({
    required String id,
    required String institutionId,
    required String institution,
    @Default('Institution Group') String scopeType,
    @Default('') String scopeEntityId,
    @Default('') String scopeName,
    @Default('JEE Main') String examType,
    @Default('Grade 11') String grade,
    String? subject,
    @Default(1) int studentLimit,
    @Default(0) int weeklyTestLimit,
    @Default(0) int monthlyTestLimit,
    @Default(0) int yearlyTestLimit,
    @Default(0) int currentStudentCount,
    @Default(0) int currentWeekTestCount,
    @Default(0) int currentMonthTestCount,
    @Default(0) int currentYearTestCount,
    required String plan,
    required String startDate,
    required String expiryDate,
    required int usageUsed,
    required int usageTotal,
    required String status,
    required String renewalStatus,
    required double mrr,
    required List<UsagePointModel> usageTrend,
    required List<RenewalHistoryModel> renewalHistory,
    required List<String> alerts,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);
}

@freezed
abstract class UsagePointModel with _$UsagePointModel {
  const factory UsagePointModel({
    required String label,
    required double value,
  }) = _UsagePointModel;

  factory UsagePointModel.fromJson(Map<String, dynamic> json) =>
      _$UsagePointModelFromJson(json);
}

@freezed
abstract class RenewalHistoryModel with _$RenewalHistoryModel {
  const factory RenewalHistoryModel({
    required String date,
    required String event,
    required String actor,
  }) = _RenewalHistoryModel;

  factory RenewalHistoryModel.fromJson(Map<String, dynamic> json) =>
      _$RenewalHistoryModelFromJson(json);
}
