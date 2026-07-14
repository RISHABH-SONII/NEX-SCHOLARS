import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/empty_state.dart';
import '../../../../../shared/widgets/error_state.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../../../../../shared/widgets/skeleton_loader.dart';
import '../controller/subscriptions_list_controller.dart';
import '../widgets/subscription_filters.dart';
import '../widgets/subscriptions_table.dart';

class SubscriptionsListView extends ConsumerWidget {
  const SubscriptionsListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionsListControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Subscriptions',
          subtitle:
              'Manage subscription scope, academic access, limits, validity, and status.',
          trailing: FilledButton.icon(
            onPressed: () => context.go(AppRoutes.createSubscription),
            icon: const Icon(Icons.add),
            label: const Text('Create Subscription'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        const SubscriptionFilters(),
        const SizedBox(height: AppSizes.lg),
        if (state.loading)
          const SkeletonLoader(height: 460)
        else if (state.error != null)
          ErrorState(
            message: state.error!,
            onRetry: () =>
                ref.read(subscriptionsListControllerProvider.notifier).load(),
          )
        else if (state.data.isEmpty)
          const EmptyState(
            title: 'No subscriptions found',
            message:
                'Subscription records will appear after institutions are onboarded.',
          )
        else
          const SubscriptionsTable(),
      ],
    );
  }
}
