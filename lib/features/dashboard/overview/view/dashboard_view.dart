import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../shared/widgets/empty_state.dart';
import '../../../../../shared/widgets/error_state.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../../../../../shared/widgets/skeleton_loader.dart';
import '../controller/dashboard_controller.dart';
import '../widgets/activity_panel.dart';
import '../widgets/alerts_panel.dart';
import '../widgets/capacity_panel.dart';
import '../widgets/dashboard_filter_bar.dart';
import '../widgets/kpi_grid.dart';
import '../widgets/quick_actions_panel.dart';
import '../widgets/system_health_panel.dart';
import '../widgets/trend_charts_panel.dart';

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Dashboard',
          subtitle:
              'Operational intelligence across institutions, subscriptions, capacity, and alerts.',
          trailing: FilledButton.icon(
            onPressed: () =>
                ref.read(dashboardControllerProvider.notifier).load(),
            icon: const Icon(Icons.refresh),
            label: const Text('Refresh'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        const DashboardFilterBar(),
        const SizedBox(height: AppSizes.lg),
        if (state.loading) ...[
          const SkeletonLoader(height: 132),
          const SizedBox(height: AppSizes.md),
          const SkeletonLoader(height: 360),
        ] else if (state.error != null) ...[
          ErrorState(
            message: state.error!,
            onRetry: () =>
                ref.read(dashboardControllerProvider.notifier).load(),
          ),
        ] else if (state.data == null) ...[
          const EmptyState(
            title: 'No dashboard data',
            message: 'Mock dashboard metrics returned no records.',
          ),
        ] else ...[
          KpiGrid(kpis: state.data!.kpis),
          const SizedBox(height: AppSizes.lg),
          TrendChartsPanel(metrics: state.data!),
          const SizedBox(height: AppSizes.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: CapacityPanel(items: state.data!.capacityInsights),
              ),
              const SizedBox(width: AppSizes.lg),
              Expanded(child: AlertsPanel(alerts: state.data!.alerts)),
            ],
          ),
          const SizedBox(height: AppSizes.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: ActivityPanel(items: state.data!.activityFeed)),
              const SizedBox(width: AppSizes.lg),
              Expanded(
                child: SystemHealthPanel(items: state.data!.systemHealth),
              ),
              const SizedBox(width: AppSizes.lg),
              const Expanded(child: QuickActionsPanel()),
            ],
          ),
        ],
      ],
    );
  }
}
