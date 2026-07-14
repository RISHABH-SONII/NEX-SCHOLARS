import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../controller/subscriptions_list_controller.dart';

class SubscriptionFilters extends ConsumerWidget {
  const SubscriptionFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionsListControllerProvider);
    final controller = ref.read(subscriptionsListControllerProvider.notifier);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              SizedBox(
                width: 360,
                child: TextField(
                  onChanged: controller.search,
                  decoration: const InputDecoration(
                    isDense: true,
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search scope, exam, grade, or subject',
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.md),
              DropdownMenu<String>(
                label: const Text('Status'),
                initialSelection: state.statusFilter,
                onSelected: (value) {
                  if (value != null) controller.setStatusFilter(value);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'All', label: 'All'),
                  DropdownMenuEntry(value: 'ACTIVE', label: 'ACTIVE'),
                  DropdownMenuEntry(value: 'INACTIVE', label: 'INACTIVE'),
                  DropdownMenuEntry(value: 'EXPIRED', label: 'EXPIRED'),
                  DropdownMenuEntry(value: 'SUSPENDED', label: 'SUSPENDED'),
                ],
              ),
              const SizedBox(width: AppSizes.sm),
              DropdownMenu<String>(
                label: const Text('Scope Type'),
                initialSelection: state.scopeTypeFilter,
                onSelected: (value) {
                  if (value != null) controller.setScopeTypeFilter(value);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'All', label: 'All'),
                  DropdownMenuEntry(
                    value: 'Institution Group',
                    label: 'Institution Group',
                  ),
                  DropdownMenuEntry(value: 'College', label: 'College'),
                  DropdownMenuEntry(
                    value: 'Institution Exam Group',
                    label: 'Institution Exam Group',
                  ),
                ],
              ),
              const SizedBox(width: AppSizes.sm),
              DropdownMenu<String>(
                label: const Text('Exam Type'),
                enableFilter: true,
                initialSelection: state.examTypeFilter,
                onSelected: (value) {
                  if (value != null) controller.setExamTypeFilter(value);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'All', label: 'All'),
                  DropdownMenuEntry(value: 'JEE Main', label: 'JEE Main'),
                  DropdownMenuEntry(value: 'NEET', label: 'NEET'),
                  DropdownMenuEntry(value: 'Foundation', label: 'Foundation'),
                ],
              ),
              const SizedBox(width: AppSizes.sm),
              DropdownMenu<String>(
                label: const Text('Grade'),
                enableFilter: true,
                initialSelection: state.gradeFilter,
                onSelected: (value) {
                  if (value != null) controller.setGradeFilter(value);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'All', label: 'All'),
                  DropdownMenuEntry(value: 'Grade 8', label: 'Grade 8'),
                  DropdownMenuEntry(value: 'Grade 9', label: 'Grade 9'),
                  DropdownMenuEntry(value: 'Grade 10', label: 'Grade 10'),
                  DropdownMenuEntry(value: 'Grade 11', label: 'Grade 11'),
                  DropdownMenuEntry(value: 'Grade 12', label: 'Grade 12'),
                ],
              ),
              const SizedBox(width: AppSizes.lg),
              Text('${controller.filteredData.length} subscriptions'),
            ],
          ),
        ),
      ),
    );
  }
}
