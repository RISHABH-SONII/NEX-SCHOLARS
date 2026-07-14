import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/skeleton_loader.dart';
import '../controller/alerts_controller.dart';
import '../widgets/alert_detail_panel.dart';
import '../widgets/alert_filter_bar.dart';
import '../widgets/alert_list_panel.dart';

class AlertsView extends ConsumerWidget {
  const AlertsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(alertsControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Alerts Center',
          subtitle:
              'Triage operational, capacity, subscription, and configuration alerts.',
          trailing: FilledButton.icon(
            onPressed: () => ref.read(alertsControllerProvider.notifier).load(),
            icon: const Icon(Icons.refresh),
            label: const Text('Refresh'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        const AlertFilterBar(),
        const SizedBox(height: AppSizes.lg),
        if (state.loading)
          const SkeletonLoader(height: 520)
        else if (state.error != null)
          ErrorState(
            message: state.error!,
            onRetry: () => ref.read(alertsControllerProvider.notifier).load(),
          )
        else if (state.data.isEmpty)
          const EmptyState(
            title: 'No alerts',
            message: 'There are no active alerts.',
          )
        else
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: AlertListPanel()),
              SizedBox(width: AppSizes.lg),
              Expanded(child: AlertDetailPanel()),
            ],
          ),
      ],
    );
  }
}
