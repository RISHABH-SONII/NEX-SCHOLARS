import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../controller/institutions_list_controller.dart';

class InstitutionFilters extends ConsumerWidget {
  const InstitutionFilters({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionsListControllerProvider);
    final controller = ref.read(institutionsListControllerProvider.notifier);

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
                    hintText: 'Search name, code, or region',
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.md),
              _FilterMenu(
                label: 'Status',
                value: state.statusFilter,
                values: const ['All', 'Active', 'Implementation', 'Suspended'],
                onChanged: controller.setStatusFilter,
              ),
              const SizedBox(width: AppSizes.sm),
              _FilterMenu(
                label: 'Plan',
                value: state.subscriptionFilter,
                values: const ['All', 'Enterprise', 'Professional', 'Pilot'],
                onChanged: controller.setSubscriptionFilter,
              ),
              const SizedBox(width: AppSizes.lg),
              Text('${controller.filteredData.length} institutions'),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterMenu extends StatelessWidget {
  const _FilterMenu({
    required this.label,
    required this.value,
    required this.values,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> values;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      label: Text(label),
      initialSelection: value,
      onSelected: (value) {
        if (value != null) onChanged(value);
      },
      dropdownMenuEntries: [
        for (final item in values) DropdownMenuEntry(value: item, label: item),
      ],
    );
  }
}
