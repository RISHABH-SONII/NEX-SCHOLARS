import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/empty_state.dart';
import '../../../../../shared/widgets/error_state.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../../../../../shared/widgets/skeleton_loader.dart';
import '../controller/institutions_list_controller.dart';
import '../widgets/institution_filters.dart';
import '../widgets/institutions_table.dart';

class InstitutionsListView extends ConsumerWidget {
  const InstitutionsListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionsListControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Institutions',
          subtitle:
              'Search, filter, monitor capacity, and manage institution operations.',
          trailing: FilledButton.icon(
            onPressed: () => context.go('${AppRoutes.institutions}/onboarding'),
            icon: const Icon(Icons.add_business_outlined),
            label: const Text('Onboard Institution'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        const InstitutionFilters(),
        const SizedBox(height: AppSizes.lg),
        if (state.loading) ...[
          const SkeletonLoader(height: 460),
        ] else if (state.error != null) ...[
          ErrorState(
            message: state.error!,
            onRetry: () =>
                ref.read(institutionsListControllerProvider.notifier).load(),
          ),
        ] else if (state.data.isEmpty) ...[
          const EmptyState(
            title: 'No institutions found',
            message: 'Add institutions or adjust your filters to see records.',
          ),
        ] else ...[
          const InstitutionsTable(),
        ],
      ],
    );
  }
}
