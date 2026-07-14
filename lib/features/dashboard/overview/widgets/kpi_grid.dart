import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../models/dashboard_metrics_model.dart';

class KpiGrid extends StatelessWidget {
  const KpiGrid({super.key, required this.kpis});

  final List<KpiMetricModel> kpis;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: kpis.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 360,
        mainAxisExtent: 150,
        crossAxisSpacing: AppSizes.md,
        mainAxisSpacing: AppSizes.md,
      ),
      itemBuilder: (context, index) => _KpiCard(metric: kpis[index]),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({required this.metric});

  final KpiMetricModel metric;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final positive = metric.trend >= 0;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.zero,
        child: InkWell(
          onTap: () => context.go(_routeFor(metric.icon)),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _iconFor(metric.icon),
                      color: theme.colorScheme.primary,
                    ),
                    const Spacer(),
                    StatusChip(
                      label:
                          '${positive ? '+' : ''}${metric.trend.toStringAsFixed(1)}%',
                      color: positive ? AppColors.greenDark : AppColors.redDark,
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  metric.value,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: AppSizes.xs),
                Text(metric.label, style: theme.textTheme.titleSmall),
                Text(metric.trendLabel, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _routeFor(String key) {
    return switch (key) {
      'institution' => AppRoutes.institutions,
      'subscription' => AppRoutes.subscriptions,
      'alert' => AppRoutes.alerts,
      _ => AppRoutes.dashboard,
    };
  }

  IconData _iconFor(String key) {
    return switch (key) {
      'institution' => Icons.account_balance_outlined,
      'subscription' => Icons.workspace_premium_outlined,
      'capacity' => Icons.storage_outlined,
      'alert' => Icons.warning_amber_outlined,
      _ => Icons.analytics_outlined,
    };
  }
}
