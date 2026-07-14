import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/status_chip.dart';
import '../controller/academic_master_controller.dart';
import '../models/academic_master_model.dart';

class AcademicMasterWorkspace extends ConsumerWidget {
  const AcademicMasterWorkspace({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(academicMasterControllerProvider.notifier);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.md),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: controller.search,
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.search),
                            hintText: 'Search subjects, codes, or domains',
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSizes.md),
                      DropdownMenu<String>(
                        label: const Text('Status'),
                        initialSelection: 'All',
                        onSelected: (value) {
                          if (value != null) controller.filter(value);
                        },
                        dropdownMenuEntries: const [
                          DropdownMenuEntry(value: 'All', label: 'All'),
                          DropdownMenuEntry(value: 'Active', label: 'Active'),
                          DropdownMenuEntry(value: 'Draft', label: 'Draft'),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSizes.md),
                  const _TreePanel(),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSizes.lg),
        const Expanded(child: _MappingPanel()),
      ],
    );
  }
}

class _TreePanel extends ConsumerWidget {
  const _TreePanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(academicMasterControllerProvider);
    final controller = ref.read(academicMasterControllerProvider.notifier);

    return Column(
      children: [
        for (final subject in controller.filteredSubjects)
          _SubjectNode(subject: subject),
        if (state.bulkMode) ...[
          const Divider(),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.file_upload_outlined),
                label: const Text('Import'),
              ),
              const SizedBox(width: AppSizes.sm),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.merge_type_outlined),
                label: const Text('Bulk Map'),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _SubjectNode extends ConsumerWidget {
  const _SubjectNode({required this.subject});

  final SubjectModel subject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(academicMasterControllerProvider);
    final controller = ref.read(academicMasterControllerProvider.notifier);
    final expanded = state.expandedSubjects.contains(subject.id);
    final topics = controller.topicsFor(subject.id);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.sm),
        child: Column(
          children: [
            ListTile(
              leading: IconButton(
                onPressed: () => controller.toggleSubject(subject.id),
                icon: Icon(expanded ? Icons.expand_less : Icons.expand_more),
              ),
              title: Text(subject.name),
              subtitle: Text('${subject.code} · ${subject.domain}'),
              trailing: StatusChip(
                label: subject.status,
                color: subject.status == 'Active'
                    ? AppColors.greenDark
                    : AppColors.warning,
              ),
              onTap: () => controller.selectSubject(subject),
            ),
            if (expanded)
              Padding(
                padding: const EdgeInsets.only(left: AppSizes.xl),
                child: Column(
                  children: [
                    for (final topic in topics) _TopicNode(topic: topic),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add),
                        label: const Text('Add topic'),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TopicNode extends ConsumerWidget {
  const _TopicNode({required this.topic});

  final TopicModel topic;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(academicMasterControllerProvider.notifier);
    final concepts = controller.conceptsFor(topic.id);

    return ExpansionTile(
      title: Text(topic.name),
      subtitle: Text('${topic.weightage}% weightage · ${topic.status}'),
      onExpansionChanged: (_) => controller.selectTopic(topic),
      children: [
        for (final concept in concepts)
          ListTile(
            dense: true,
            leading: const Icon(Icons.bubble_chart_outlined),
            title: Text(concept.name),
            subtitle: Text(
              '${concept.difficulty} · ${concept.questionCount} questions',
            ),
            trailing: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.edit_outlined),
            ),
          ),
      ],
    );
  }
}

class _MappingPanel extends ConsumerWidget {
  const _MappingPanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(academicMasterControllerProvider);
    final subject = state.selectedSubject;
    final topic = state.selectedTopic;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Mapping Workspace'),
            const SizedBox(height: AppSizes.md),
            if (subject == null)
              const Text('Select a subject to inspect mappings.')
            else ...[
              Text(subject.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSizes.sm),
              Text('Domain: ${subject.domain}'),
              const SizedBox(height: AppSizes.lg),
              const SectionHeader(title: 'Selected Topic'),
              const SizedBox(height: AppSizes.sm),
              Text(topic?.name ?? 'No topic selected'),
              const SizedBox(height: AppSizes.lg),
              Wrap(
                spacing: AppSizes.sm,
                runSpacing: AppSizes.sm,
                children: [
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.link_outlined),
                    label: const Text('Map to Exam Group'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                    label: const Text('Create Concept'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
