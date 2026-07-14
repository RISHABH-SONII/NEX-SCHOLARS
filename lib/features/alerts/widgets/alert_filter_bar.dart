import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../controller/alerts_controller.dart';

class AlertFilterBar extends ConsumerWidget {
  const AlertFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(alertsControllerProvider);
    final controller = ref.read(alertsControllerProvider.notifier);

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
                    hintText: 'Search alerts',
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.md),
              DropdownMenu<String>(
                label: const Text('Severity'),
                initialSelection: state.severityFilter,
                onSelected: (value) {
                  if (value != null) controller.setSeverityFilter(value);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'All', label: 'All'),
                  DropdownMenuEntry(value: 'Critical', label: 'Critical'),
                  DropdownMenuEntry(value: 'High', label: 'High'),
                  DropdownMenuEntry(value: 'Medium', label: 'Medium'),
                ],
              ),
              const SizedBox(width: AppSizes.sm),
              DropdownMenu<String>(
                label: const Text('Status'),
                initialSelection: state.statusFilter,
                onSelected: (value) {
                  if (value != null) controller.setStatusFilter(value);
                },
                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: 'All', label: 'All'),
                  DropdownMenuEntry(value: 'Open', label: 'Open'),
                  DropdownMenuEntry(
                    value: 'Investigating',
                    label: 'Investigating',
                  ),
                  DropdownMenuEntry(
                    value: 'Acknowledged',
                    label: 'Acknowledged',
                  ),
                ],
              ),
              const SizedBox(width: AppSizes.lg),
              Text('${controller.filteredData.length} alerts'),
            ],
          ),
        ),
      ),
    );
  }
}
