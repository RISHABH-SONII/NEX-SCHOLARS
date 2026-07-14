import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/status_chip.dart';
import '../controller/alerts_controller.dart';

class AlertDetailPanel extends ConsumerWidget {
  const AlertDetailPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alert = ref.watch(alertsControllerProvider).selectedAlert;

    if (alert == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.lg),
          child: Text('Select an alert to inspect details.'),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Alert Details'),
            const SizedBox(height: AppSizes.md),
            Text(alert.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSizes.sm),
            Text(alert.description),
            const SizedBox(height: AppSizes.md),
            Wrap(
              spacing: AppSizes.sm,
              runSpacing: AppSizes.sm,
              children: [
                StatusChip(label: alert.severity, color: AppColors.redDark),
                StatusChip(
                  label: alert.status,
                  color: AppColors.blueGrey,
                ),
                StatusChip(
                  label: alert.category,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            const SectionHeader(title: 'Timeline'),
            const SizedBox(height: AppSizes.sm),
            for (final event in alert.timeline)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  radius: 14,
                  child: Icon(Icons.check, size: 14),
                ),
                title: Text(event),
              ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Acknowledge'),
                  ),
                ),
                const SizedBox(width: AppSizes.sm),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.task_alt),
                    label: const Text('Resolve'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
