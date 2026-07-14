import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/onboarding_draft_model.dart';
import '../services/institution_onboarding_service.dart';

final institutionOnboardingRepositoryProvider =
    Provider<InstitutionOnboardingRepository>((ref) {
      return InstitutionOnboardingRepository(
        ref.watch(institutionOnboardingServiceProvider),
      );
    });

class InstitutionOnboardingRepository {
  const InstitutionOnboardingRepository(this._service);

  final InstitutionOnboardingService _service;

  Future<OnboardingDraftModel> saveDraft(OnboardingDraftModel draft) {
    return _service.saveDraft(draft);
  }

  Future<OnboardingDraftModel> activate(OnboardingDraftModel draft) {
    return _service.activate(draft);
  }
}
