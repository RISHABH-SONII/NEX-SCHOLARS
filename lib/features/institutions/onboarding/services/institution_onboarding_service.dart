import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/onboarding_draft_model.dart';

final institutionOnboardingServiceProvider =
    Provider<InstitutionOnboardingService>((ref) {
      return MockInstitutionOnboardingService();
    });

abstract class InstitutionOnboardingService {
  Future<OnboardingDraftModel> saveDraft(OnboardingDraftModel draft);
  Future<OnboardingDraftModel> activate(OnboardingDraftModel draft);
}

class MockInstitutionOnboardingService implements InstitutionOnboardingService {
  @override
  Future<OnboardingDraftModel> saveDraft(OnboardingDraftModel draft) async {
    await Future.delayed(const Duration(milliseconds: 650));
    return draft;
  }

  @override
  Future<OnboardingDraftModel> activate(OnboardingDraftModel draft) async {
    await Future.delayed(const Duration(milliseconds: 900));
    return draft.copyWith(activated: true);
  }
}
