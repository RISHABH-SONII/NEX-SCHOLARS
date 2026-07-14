import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/status_chip.dart';
import '../controller/exam_config_controller.dart';
import '../models/exam_config_model.dart';

class ExamConfigWorkspace extends ConsumerWidget {
  const ExamConfigWorkspace({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(examConfigControllerProvider);
    final controller = ref.read(examConfigControllerProvider.notifier);

    return Column(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Row(
              children: [
                for (final tab in _tabs)
                  Padding(
                    padding: const EdgeInsets.only(right: AppSizes.sm),
                    child: ChoiceChip(
                      label: Text(tab),
                      selected: state.selectedTab == tab,
                      onSelected: (_) => controller.selectTab(tab),
                    ),
                  ),
                const Spacer(),
                if (state.dependencyWarnings)
                  StatusChip(
                    label: 'Dependency checks active',
                    color: AppColors.warning,
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: _BodyForTab(tab: state.selectedTab)),
            const SizedBox(width: AppSizes.lg),
            const Expanded(child: _PreviewPanel()),
          ],
        ),
      ],
    );
  }
}

class _BodyForTab extends ConsumerWidget {
  const _BodyForTab({required this.tab});

  final String tab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(examConfigControllerProvider);
    return switch (tab) {
      'UI Configuration' => _UiConfigPanel(items: state.data!.uiConfigs),
      'Behavior Configuration' => _BehaviorConfigPanel(
          items: state.data!.behaviorConfigs,
        ),
      'Section Configuration' => const _SectionConfigPanel(),
      _ => const _QuestionRulesPanel(),
    };
  }
}

class _QuestionRulesPanel extends ConsumerWidget {
  const _QuestionRulesPanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(examConfigControllerProvider.notifier);
    final state = ref.watch(examConfigControllerProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Question Rules'),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: controller.search,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Search rules',
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                DropdownMenu<String>(
                  initialSelection: state.filter,
                  label: const Text('Status'),
                  onSelected: (value) {
                    if (value != null) controller.filter(value);
                  },
                  dropdownMenuEntries: const [
                    DropdownMenuEntry(value: 'All', label: 'All'),
                    DropdownMenuEntry(value: 'Active', label: 'Active'),
                    DropdownMenuEntry(value: 'Draft', label: 'Draft'),
                    DropdownMenuEntry(value: 'Review', label: 'Review'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSizes.md),
            for (final rule in controller.filteredRules)
              _RuleTile(
                rule: rule,
                selected: state.selectedRule?.id == rule.id,
                onTap: () => controller.selectRule(rule),
              ),
          ],
        ),
      ),
    );
  }
}

class _RuleTile extends StatelessWidget {
  const _RuleTile({
    required this.rule,
    required this.selected,
    required this.onTap,
  });

  final ExamRuleModel rule;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.sm),
      child: ListTile(
        selected: selected,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        tileColor: selected
            ? Theme.of(
                context,
              ).colorScheme.primaryContainer.withValues(alpha: .45)
            : null,
        leading: const Icon(Icons.rule_outlined),
        title: Text(rule.name),
        subtitle: Text(
          '${rule.category} · ${rule.maxQuestions} questions · ${rule.durationMinutes} min',
        ),
        trailing: StatusChip(
          label: rule.status,
          color:
              rule.status == 'Active' ? AppColors.greenDark : AppColors.warning,
        ),
        onTap: onTap,
      ),
    );
  }
}

class _UiConfigPanel extends StatelessWidget {
  const _UiConfigPanel({required this.items});

  final List<UiConfigModel> items;

  @override
  Widget build(BuildContext context) {
    return _ConfigFormCard(
      title: 'UI Configuration',
      children: [
        for (final item in items)
          _ConfigBlock(
            title: item.name,
            subtitle: item.theme,
            toggles: {
              'Calculator': item.calculator,
              'Section Timer': item.sectionTimer,
              'Question Palette': item.questionPalette,
            },
          ),
      ],
    );
  }
}

class _BehaviorConfigPanel extends StatelessWidget {
  const _BehaviorConfigPanel({required this.items});

  final List<BehaviorConfigModel> items;

  @override
  Widget build(BuildContext context) {
    return _ConfigFormCard(
      title: 'Behavior Configuration',
      children: [
        for (final item in items)
          _ConfigBlock(
            title: item.name,
            subtitle:
                '${item.warningThresholdMinutes} minute warning threshold',
            toggles: {
              'Shuffle Questions': item.shuffleQuestions,
              'Allow Review': item.allowReview,
              'Auto Submit': item.autoSubmit,
            },
          ),
      ],
    );
  }
}

class _SectionConfigPanel extends StatelessWidget {
  const _SectionConfigPanel();

  @override
  Widget build(BuildContext context) {
    return const _ConfigFormCard(
      title: 'Section Configuration',
      children: [
        _ConfigBlock(
          title: 'Aptitude Section',
          subtitle: '40 questions · adaptive section timer',
          toggles: {'Required': true, 'Adaptive ordering': false},
        ),
        _ConfigBlock(
          title: 'Technical Section',
          subtitle: '60 questions · topic weighted',
          toggles: {'Required': true, 'Topic randomization': true},
        ),
      ],
    );
  }
}

class _ConfigFormCard extends StatelessWidget {
  const _ConfigFormCard({required this.title, required this.children});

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
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ConfigBlock extends StatelessWidget {
  const _ConfigBlock({
    required this.title,
    required this.subtitle,
    required this.toggles,
  });

  final String title;
  final String subtitle;
  final Map<String, bool> toggles;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
            Text(subtitle),
            const SizedBox(height: AppSizes.sm),
            Wrap(
              spacing: AppSizes.md,
              runSpacing: AppSizes.sm,
              children: [
                for (final entry in toggles.entries)
                  SizedBox(
                    width: 220,
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      value: entry.value,
                      onChanged: (_) {},
                      title: Text(entry.key),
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

class _PreviewPanel extends ConsumerWidget {
  const _PreviewPanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(examConfigControllerProvider);
    final rule = state.selectedRule;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Preview & Summary'),
            const SizedBox(height: AppSizes.md),
            Text(
              'Version ${state.version}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSizes.md),
            if (rule == null)
              const Text('Select a rule to preview its exam behavior.')
            else ...[
              Text(rule.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSizes.sm),
              Text(
                '${rule.maxQuestions} questions in ${rule.durationMinutes} minutes',
              ),
              const SizedBox(height: AppSizes.sm),
              StatusChip(
                label: rule.negativeMarking
                    ? 'Negative marking enabled'
                    : 'No negative marking',
                color: rule.negativeMarking
                    ? AppColors.warning
                    : AppColors.greenDark,
              ),
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'Dependency Checks'),
              const SizedBox(height: AppSizes.sm),
              if (rule.dependencies.isEmpty)
                const Text('No blocking dependencies.')
              else
                for (final dependency in rule.dependencies)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.warning_amber_outlined),
                    title: Text(dependency),
                  ),
            ],
          ],
        ),
      ),
    );
  }
}

const _tabs = [
  'Question Rules',
  'Section Configuration',
  'UI Configuration',
  'Behavior Configuration',
];
