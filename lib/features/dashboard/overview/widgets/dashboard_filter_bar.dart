import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../controller/dashboard_controller.dart';

class DashboardFilterBar extends ConsumerWidget {
  const DashboardFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardControllerProvider);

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
                  onChanged: ref
                      .read(dashboardControllerProvider.notifier)
                      .search,
                  decoration: const InputDecoration(
                    isDense: true,
                    hintText: 'Search dashboard insights',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.md),
              for (final filter in const [
                'All',
                'Institutions',
                'Subscriptions',
                'Alerts',
              ])
                Padding(
                  padding: const EdgeInsets.only(right: AppSizes.sm),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: state.selectedFilter == filter,
                    onSelected: (_) {
                      ref
                          .read(dashboardControllerProvider.notifier)
                          .filter(filter);
                    },
                  ),
                ),
              const SizedBox(width: AppSizes.lg),
              Text('Page ${state.page} · ${state.pageSize} rows'),
            ],
          ),
        ),
      ),
    );
  }
}
