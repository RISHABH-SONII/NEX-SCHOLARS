// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionModelImpl _$$SubscriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SubscriptionModelImpl(
      id: json['id'] as String,
      institutionId: json['institutionId'] as String,
      institution: json['institution'] as String,
      scopeType: json['scopeType'] as String? ?? 'Institution Group',
      scopeEntityId: json['scopeEntityId'] as String? ?? '',
      scopeName: json['scopeName'] as String? ?? '',
      examType: json['examType'] as String? ?? 'JEE Main',
      grade: json['grade'] as String? ?? 'Grade 11',
      subject: json['subject'] as String?,
      studentLimit: (json['studentLimit'] as num?)?.toInt() ?? 1,
      weeklyTestLimit: (json['weeklyTestLimit'] as num?)?.toInt() ?? 0,
      monthlyTestLimit: (json['monthlyTestLimit'] as num?)?.toInt() ?? 0,
      yearlyTestLimit: (json['yearlyTestLimit'] as num?)?.toInt() ?? 0,
      currentStudentCount: (json['currentStudentCount'] as num?)?.toInt() ?? 0,
      currentWeekTestCount:
          (json['currentWeekTestCount'] as num?)?.toInt() ?? 0,
      currentMonthTestCount:
          (json['currentMonthTestCount'] as num?)?.toInt() ?? 0,
      currentYearTestCount:
          (json['currentYearTestCount'] as num?)?.toInt() ?? 0,
      plan: json['plan'] as String,
      startDate: json['startDate'] as String,
      expiryDate: json['expiryDate'] as String,
      usageUsed: (json['usageUsed'] as num).toInt(),
      usageTotal: (json['usageTotal'] as num).toInt(),
      status: json['status'] as String,
      renewalStatus: json['renewalStatus'] as String,
      mrr: (json['mrr'] as num).toDouble(),
      usageTrend: (json['usageTrend'] as List<dynamic>)
          .map((e) => UsagePointModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      renewalHistory: (json['renewalHistory'] as List<dynamic>)
          .map((e) => RenewalHistoryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      alerts:
          (json['alerts'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$SubscriptionModelImplToJson(
        _$SubscriptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'institutionId': instance.institutionId,
      'institution': instance.institution,
      'scopeType': instance.scopeType,
      'scopeEntityId': instance.scopeEntityId,
      'scopeName': instance.scopeName,
      'examType': instance.examType,
      'grade': instance.grade,
      'subject': instance.subject,
      'studentLimit': instance.studentLimit,
      'weeklyTestLimit': instance.weeklyTestLimit,
      'monthlyTestLimit': instance.monthlyTestLimit,
      'yearlyTestLimit': instance.yearlyTestLimit,
      'currentStudentCount': instance.currentStudentCount,
      'currentWeekTestCount': instance.currentWeekTestCount,
      'currentMonthTestCount': instance.currentMonthTestCount,
      'currentYearTestCount': instance.currentYearTestCount,
      'plan': instance.plan,
      'startDate': instance.startDate,
      'expiryDate': instance.expiryDate,
      'usageUsed': instance.usageUsed,
      'usageTotal': instance.usageTotal,
      'status': instance.status,
      'renewalStatus': instance.renewalStatus,
      'mrr': instance.mrr,
      'usageTrend': instance.usageTrend,
      'renewalHistory': instance.renewalHistory,
      'alerts': instance.alerts,
    };

_$UsagePointModelImpl _$$UsagePointModelImplFromJson(
        Map<String, dynamic> json) =>
    _$UsagePointModelImpl(
      label: json['label'] as String,
      value: (json['value'] as num).toDouble(),
    );

Map<String, dynamic> _$$UsagePointModelImplToJson(
        _$UsagePointModelImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'value': instance.value,
    };

_$RenewalHistoryModelImpl _$$RenewalHistoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RenewalHistoryModelImpl(
      date: json['date'] as String,
      event: json['event'] as String,
      actor: json['actor'] as String,
    );

Map<String, dynamic> _$$RenewalHistoryModelImplToJson(
        _$RenewalHistoryModelImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      'event': instance.event,
      'actor': instance.actor,
    };
