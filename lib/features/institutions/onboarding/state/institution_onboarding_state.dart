import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/onboarding_draft_model.dart';

part 'institution_onboarding_state.freezed.dart';

@freezed
abstract class InstitutionOnboardingState with _$InstitutionOnboardingState {
  const factory InstitutionOnboardingState({
    @Default(false) bool loading,
    String? error,
    @Default(OnboardingDraftModel()) OnboardingDraftModel draft,
    @Default(0) int currentStep,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('step') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
    @Default(false) bool draftSaved,
  }) = _InstitutionOnboardingState;
}
