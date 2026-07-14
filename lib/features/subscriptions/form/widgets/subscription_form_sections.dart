import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../list/models/subscription_model.dart';
import '../controller/subscription_form_controller.dart';
import '../state/subscription_form_state.dart';

class SubscriptionFormSections extends StatelessWidget {
  const SubscriptionFormSections({
    super.key,
    required this.state,
    required this.controller,
  });

  final SubscriptionFormState state;
  final SubscriptionFormController controller;

  @override
  Widget build(BuildContext context) {
    final draft = state.draft;
    final locked = state.editMode;

    return Column(
      children: [
        _Section(
          title: 'Subscription Information',
          children: [
            _DropdownField(
              label: 'Scope Type',
              value: draft.scopeType,
              enabled: !locked,
              values: SubscriptionFormController.scopeTypes,
              onSelected: controller.changeScopeType,
            ),
            _DropdownField(
              label: 'Scope Entity',
              value: draft.scopeEntityId,
              enabled: !locked,
              entries: [
                for (final item
                    in SubscriptionFormController.scopeOptions[draft
                        .scopeType]!)
                  DropdownMenuEntry(value: item.$1, label: item.$2),
              ],
              onSelected: controller.changeScopeEntity,
            ),
            _DropdownField(
              label: 'Exam Type',
              value: draft.examType,
              enabled: !locked,
              values: SubscriptionFormController.examTypes,
              onSelected: (value) =>
                  controller.update(draft.copyWith(examType: value)),
            ),
            _DropdownField(
              label: 'Grade',
              value: draft.grade,
              enabled: !locked,
              values: SubscriptionFormController.grades,
              onSelected: (value) =>
                  controller.update(draft.copyWith(grade: value)),
            ),
            _TextField(
              label: 'Subject',
              value: draft.subject ?? '',
              enabled: !locked,
              onChanged: (value) => controller.update(
                draft.copyWith(subject: value.trim().isEmpty ? null : value),
              ),
            ),
            _DateField(
              label: 'Valid From',
              value: draft.startDate,
              onChanged: (value) =>
                  controller.update(draft.copyWith(startDate: value)),
            ),
            _DateField(
              label: 'Valid To',
              value: draft.expiryDate,
              onChanged: (value) =>
                  controller.update(draft.copyWith(expiryDate: value)),
            ),
            _DropdownField(
              label: 'Status',
              value: draft.status,
              values: SubscriptionFormController.statuses,
              onSelected: (value) =>
                  controller.update(draft.copyWith(status: value)),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.lg),
        _Section(
          title: 'Subscription Limits',
          children: [
            _NumberField(
              label: 'Student Limit',
              value: draft.studentLimit,
              onChanged: (value) => controller.update(
                draft.copyWith(
                  studentLimit: value,
                  usageTotal: value < 1 ? 1 : value,
                ),
              ),
            ),
            _NumberField(
              label: 'Weekly Test Limit',
              value: draft.weeklyTestLimit,
              onChanged: (value) =>
                  controller.update(draft.copyWith(weeklyTestLimit: value)),
            ),
            _NumberField(
              label: 'Monthly Test Limit',
              value: draft.monthlyTestLimit,
              onChanged: (value) =>
                  controller.update(draft.copyWith(monthlyTestLimit: value)),
            ),
            _NumberField(
              label: 'Yearly Test Limit',
              value: draft.yearlyTestLimit,
              onChanged: (value) =>
                  controller.update(draft.copyWith(yearlyTestLimit: value)),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.lg),
        _BusinessRulePanel(draft: draft),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: title),
            const SizedBox(height: AppSizes.md),
            Wrap(
              spacing: AppSizes.md,
              runSpacing: AppSizes.md,
              children: children
                  .map((child) => SizedBox(width: 280, child: child))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.onSelected,
    this.values,
    this.entries,
    this.enabled = true,
  });

  final String label;
  final String value;
  final List<String>? values;
  final List<DropdownMenuEntry<String>>? entries;
  final ValueChanged<String> onSelected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      enabled: enabled,
      requestFocusOnTap: true,
      enableFilter: true,
      label: Text(label),
      initialSelection: value,
      expandedInsets: EdgeInsets.zero,
      dropdownMenuEntries:
          entries ??
          [
            for (final value in values!)
              DropdownMenuEntry(value: value, label: value),
          ],
      onSelected: (value) {
        if (value != null) onSelected(value);
      },
    );
  }
}

class _TextField extends StatelessWidget {
  const _TextField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: ValueKey('$label$value$enabled'),
      enabled: enabled,
      initialValue: value,
      decoration: InputDecoration(labelText: label),
      onChanged: onChanged,
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: ValueKey('$label$value'),
      initialValue: value,
      decoration: InputDecoration(labelText: label, helperText: 'YYYY-MM-DD'),
      onChanged: onChanged,
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: ValueKey('$label$value'),
      initialValue: '$value',
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label),
      onChanged: (value) => onChanged(int.tryParse(value) ?? 0),
    );
  }
}

class _BusinessRulePanel extends StatelessWidget {
  const _BusinessRulePanel({required this.draft});

  final SubscriptionModel draft;

  @override
  Widget build(BuildContext context) {
    final canCreateTest =
        draft.currentWeekTestCount < draft.weeklyTestLimit &&
        draft.currentMonthTestCount < draft.monthlyTestLimit &&
        draft.currentYearTestCount < draft.yearlyTestLimit;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Usage Initialization'),
            const SizedBox(height: AppSizes.sm),
            Text(
              'New subscriptions initialize usage at 0 students, 0 weekly tests, 0 monthly tests, and 0 yearly tests.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSizes.md),
            Wrap(
              spacing: AppSizes.sm,
              children: [
                Chip(label: Text('Week: ${draft.currentWeekTestCount}')),
                Chip(label: Text('Month: ${draft.currentMonthTestCount}')),
                Chip(label: Text('Year: ${draft.currentYearTestCount}')),
                Chip(
                  avatar: Icon(
                    canCreateTest ? Icons.check_circle : Icons.block,
                    size: 18,
                  ),
                  label: Text(
                    canCreateTest
                        ? 'Test creation allowed'
                        : 'Test creation blocked by limits',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
