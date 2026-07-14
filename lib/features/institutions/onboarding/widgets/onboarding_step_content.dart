import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../controller/institution_onboarding_controller.dart';
import '../models/onboarding_draft_model.dart';

class OnboardingStepContent extends ConsumerWidget {
  const OnboardingStepContent({super.key, required this.step});

  final int step;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionOnboardingControllerProvider);
    final controller = ref.read(
      institutionOnboardingControllerProvider.notifier,
    );
    final draft = state.draft;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.lg),
      child: switch (step) {
        0 => _BasicStep(draft: draft, onChanged: controller.updateDraft),
        1 => _TokenListStep(
          title: 'Colleges',
          hint: 'Add college name',
          values: draft.colleges,
          onChanged: (values) =>
              controller.updateDraft(draft.copyWith(colleges: values)),
        ),
        2 => _TokenListStep(
          title: 'Exam Groups',
          hint: 'Add exam group',
          values: draft.examGroups,
          onChanged: (values) =>
              controller.updateDraft(draft.copyWith(examGroups: values)),
        ),
        3 => _ReviewStep(),
        _ => _ActivationStep(),
      },
    );
  }
}

class _BasicStep extends StatelessWidget {
  const _BasicStep({required this.draft, required this.onChanged});

  final OnboardingDraftModel draft;
  final ValueChanged<OnboardingDraftModel> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            initialValue: draft.institutionName,
            decoration: const InputDecoration(labelText: 'Institution Name'),
            onChanged: (value) =>
                onChanged(draft.copyWith(institutionName: value)),
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: TextFormField(
            initialValue: draft.institutionCode,
            decoration: const InputDecoration(labelText: 'Institution Code'),
            onChanged: (value) =>
                onChanged(draft.copyWith(institutionCode: value)),
          ),
        ),
        const SizedBox(width: AppSizes.md),
        Expanded(
          child: TextFormField(
            initialValue: draft.region,
            decoration: const InputDecoration(labelText: 'Region'),
            onChanged: (value) => onChanged(draft.copyWith(region: value)),
          ),
        ),
      ],
    );
  }
}

class _TokenListStep extends StatefulWidget {
  const _TokenListStep({
    required this.title,
    required this.hint,
    required this.values,
    required this.onChanged,
  });

  final String title;
  final String hint;
  final List<String> values;
  final ValueChanged<List<String>> onChanged;

  @override
  State<_TokenListStep> createState() => _TokenListStepState();
}

class _TokenListStepState extends State<_TokenListStep> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSizes.md),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(hintText: widget.hint),
              ),
            ),
            const SizedBox(width: AppSizes.sm),
            FilledButton.icon(
              onPressed: _add,
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.md),
        Wrap(
          spacing: AppSizes.sm,
          runSpacing: AppSizes.sm,
          children: [
            for (final value in widget.values)
              InputChip(
                label: Text(value),
                onDeleted: () {
                  widget.onChanged(
                    widget.values.where((item) => item != value).toList(),
                  );
                },
              ),
          ],
        ),
      ],
    );
  }

  void _add() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    widget.onChanged([...widget.values, value]);
    _controller.clear();
  }
}

class _ReviewStep extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(institutionOnboardingControllerProvider).draft;
    return Wrap(
      spacing: AppSizes.md,
      runSpacing: AppSizes.md,
      children: [
        _ReviewTile('Institution', draft.institutionName),
        _ReviewTile('Code', draft.institutionCode),
        _ReviewTile('Region', draft.region),
        _ReviewTile('Colleges', '${draft.colleges.length}'),
        _ReviewTile('Exam Groups', '${draft.examGroups.length}'),
      ],
    );
  }
}

class _ActivationStep extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activated = ref
        .watch(institutionOnboardingControllerProvider)
        .draft
        .activated;
    return Center(
      child: Column(
        children: [
          Icon(
            activated
                ? Icons.verified_outlined
                : Icons.pending_actions_outlined,
            size: 48,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            activated ? 'Institution activated' : 'Ready for activation',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: AppSizes.sm),
              Text(value.isEmpty ? 'Not provided' : value),
            ],
          ),
        ),
      ),
    );
  }
}
