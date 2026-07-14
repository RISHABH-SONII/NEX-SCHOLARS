import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/status_chip.dart';
import '../controller/alerts_controller.dart';
import '../models/alert_model.dart';

class AlertListPanel extends ConsumerWidget {
  const AlertListPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(alertsControllerProvider.notifier);
    final state = ref.watch(alertsControllerProvider);
    final alerts = controller.filteredData;

    return Column(
      children: [
        for (final alert in alerts)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSizes.md),
            child: _AlertCard(
              alert: alert,
              selected: state.selectedAlert?.id == alert.id,
              onTap: () => controller.select(alert),
            ),
          ),
      ],
    );
  }
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({
    required this.alert,
    required this.selected,
    required this.onTap,
  });

  final AlertModel alert;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = _severityColor(alert.severity);
    return Card(
      color: selected
          ? Theme.of(
              context,
            ).colorScheme.primaryContainer.withValues(alpha: .38)
          : null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Row(
            children: [
              Icon(Icons.warning_amber_outlined, color: color),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert.title,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: AppSizes.xs),
                    Text(
                      '${alert.institution} · ${alert.category} · ${alert.timestamp}',
                    ),
                  ],
                ),
              ),
              StatusChip(label: alert.severity, color: color),
              const SizedBox(width: AppSizes.sm),
              StatusChip(label: alert.status, color: AppColors.blueGrey),
            ],
          ),
        ),
      ),
    );
  }

  Color _severityColor(String severity) {
    return switch (severity) {
      'Critical' => AppColors.redDark,
      'High' => AppColors.warning,
      _ => AppColors.blueDark,
    };
  }
}
