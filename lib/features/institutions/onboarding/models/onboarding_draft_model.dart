import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_draft_model.freezed.dart';
part 'onboarding_draft_model.g.dart';

@freezed
abstract class OnboardingDraftModel with _$OnboardingDraftModel {
  const factory OnboardingDraftModel({
    @Default('') String institutionName,
    @Default('') String institutionCode,
    @Default('') String region,
    @Default(<String>[]) List<String> colleges,
    @Default(<String>[]) List<String> examGroups,
    @Default('Standard Mapping') String mappingProfile,
    @Default('Enterprise') String subscriptionPlan,
    @Default(false) bool activated,
  }) = _OnboardingDraftModel;

  factory OnboardingDraftModel.fromJson(Map<String, dynamic> json) =>
      _$OnboardingDraftModelFromJson(json);
}
