import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../controller/institution_onboarding_controller.dart';
import '../widgets/onboarding_step_content.dart';

class InstitutionOnboardingView extends ConsumerWidget {
  const InstitutionOnboardingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionOnboardingControllerProvider);
    final controller = ref.read(
      institutionOnboardingControllerProvider.notifier,
    );

    ref.listen(institutionOnboardingControllerProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
      if (next.draftSaved && previous?.draftSaved != true) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Draft saved')));
      }
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageHeader(
          title: 'Institution Onboarding',
          subtitle:
              'Create an institution, add colleges and exam groups, review, and activate access.',
        ),
        const SizedBox(height: AppSizes.lg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSizes.sm,
                  runSpacing: AppSizes.sm,
                  children: [
                    for (var i = 0; i < _labels.length; i++)
                      ChoiceChip(
                        avatar: Icon(
                          state.currentStep > i
                              ? Icons.check
                              : Icons.circle_outlined,
                          size: 16,
                        ),
                        label: Text('${i + 1}. ${_labels[i]}'),
                        selected: state.currentStep == i,
                        onSelected: (_) => controller.jumpTo(i),
                      ),
                  ],
                ),
                const SizedBox(height: AppSizes.lg),
                LinearProgressIndicator(
                  value: (state.currentStep + 1) / _labels.length,
                ),
                OnboardingStepContent(step: state.currentStep),
                const Divider(),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: state.currentStep == 0
                          ? null
                          : controller.previous,
                      icon: const Icon(Icons.chevron_left),
                      label: const Text('Previous'),
                    ),
                    const SizedBox(width: AppSizes.sm),
                    OutlinedButton.icon(
                      onPressed: state.loading ? null : controller.saveDraft,
                      icon: state.loading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.save_outlined),
                      label: const Text('Save Draft'),
                    ),
                    const Spacer(),
                    FilledButton.icon(
                      onPressed: state.currentStep == 4
                          ? null
                          : state.currentStep == 3
                          ? controller.activate
                          : controller.next,
                      icon: Icon(
                        state.currentStep == 3
                            ? Icons.rocket_launch_outlined
                            : Icons.chevron_right,
                      ),
                      label: Text(state.currentStep == 3 ? 'Activate' : 'Next'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

const _labels = ['Basic', 'Colleges', 'Exam Groups', 'Review', 'Activation'];
