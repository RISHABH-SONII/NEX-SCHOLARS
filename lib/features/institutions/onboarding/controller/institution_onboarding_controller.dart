import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/onboarding_draft_model.dart';
import '../repositories/institution_onboarding_repository.dart';
import '../state/institution_onboarding_state.dart';

final institutionOnboardingControllerProvider =
    NotifierProvider<
      InstitutionOnboardingController,
      InstitutionOnboardingState
    >(InstitutionOnboardingController.new);

class InstitutionOnboardingController
    extends Notifier<InstitutionOnboardingState> {
  @override
  InstitutionOnboardingState build() => const InstitutionOnboardingState();

  bool get canContinue {
    final draft = state.draft;
    return switch (state.currentStep) {
      0 =>
        draft.institutionName.trim().isNotEmpty &&
            draft.institutionCode.trim().isNotEmpty &&
            draft.region.trim().isNotEmpty,
      1 => draft.colleges.isNotEmpty,
      2 => draft.examGroups.isNotEmpty,
      _ => true,
    };
  }

  void updateDraft(OnboardingDraftModel draft) {
    state = state.copyWith(draft: draft, draftSaved: false, error: null);
  }

  void next() {
    if (!canContinue) {
      state = state.copyWith(
        error: 'Complete the required fields before continuing.',
      );
      return;
    }
    state = state.copyWith(
      currentStep: (state.currentStep + 1).clamp(0, 4),
      error: null,
    );
  }

  void previous() {
    state = state.copyWith(currentStep: (state.currentStep - 1).clamp(0, 4));
  }

  void jumpTo(int step) {
    state = state.copyWith(currentStep: step.clamp(0, 4));
  }

  Future<void> saveDraft() async {
    state = state.copyWith(loading: true, error: null, draftSaved: false);
    try {
      final draft = await ref
          .read(institutionOnboardingRepositoryProvider)
          .saveDraft(state.draft);
      state = state.copyWith(loading: false, draft: draft, draftSaved: true);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Draft could not be saved.',
      );
    }
  }

  Future<void> activate() async {
    state = state.copyWith(loading: true, error: null);
    try {
      final draft = await ref
          .read(institutionOnboardingRepositoryProvider)
          .activate(state.draft);
      state = state.copyWith(loading: false, draft: draft, currentStep: 4);
    } catch (_) {
      state = state.copyWith(loading: false, error: 'Activation failed.');
    }
  }
}
