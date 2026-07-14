import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../models/dashboard_metrics_model.dart';

class AlertsPanel extends StatelessWidget {
  const AlertsPanel({super.key, required this.alerts});

  final List<AlertSummaryModel> alerts;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Alerts'),
            const SizedBox(height: AppSizes.md),
            for (final alert in alerts)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(alert.title),
                subtitle: Text(alert.timestamp),
                onTap: () {
                  final route = _routeFor(alert);
                  if (route != null) context.go(route);
                },
                trailing: StatusChip(
                  label: alert.severity,
                  color: alert.severity == 'Critical'
                      ? AppColors.redDark
                      : AppColors.warning,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

String? _routeFor(AlertSummaryModel alert) {
  final title = alert.title.toLowerCase();
  if (title.contains('delta')) {
    return '${AppRoutes.institutions}/inst_delta';
  }
  if (title.contains('westbridge')) {
    return '${AppRoutes.subscriptions}/sub_westbridge';
  }
  return AppRoutes.alerts;
}
