// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_draft_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OnboardingDraftModelImpl _$$OnboardingDraftModelImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingDraftModelImpl(
      institutionName: json['institutionName'] as String? ?? '',
      institutionCode: json['institutionCode'] as String? ?? '',
      region: json['region'] as String? ?? '',
      colleges: (json['colleges'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      examGroups: (json['examGroups'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      mappingProfile: json['mappingProfile'] as String? ?? 'Standard Mapping',
      subscriptionPlan: json['subscriptionPlan'] as String? ?? 'Enterprise',
      activated: json['activated'] as bool? ?? false,
    );

Map<String, dynamic> _$$OnboardingDraftModelImplToJson(
        _$OnboardingDraftModelImpl instance) =>
    <String, dynamic>{
      'institutionName': instance.institutionName,
      'institutionCode': instance.institutionCode,
      'region': instance.region,
      'colleges': instance.colleges,
      'examGroups': instance.examGroups,
      'mappingProfile': instance.mappingProfile,
      'subscriptionPlan': instance.subscriptionPlan,
      'activated': instance.activated,
    };
