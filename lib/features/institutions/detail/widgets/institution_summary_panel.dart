import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../../list/models/institution_model.dart';

class InstitutionSummaryPanel extends StatelessWidget {
  const InstitutionSummaryPanel({super.key, required this.institution});

  final InstitutionModel institution;

  @override
  Widget build(BuildContext context) {
    final capacity = institution.capacityUsed / institution.capacityTotal;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.lg),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              child: Text(institution.code.substring(0, 2)),
            ),
            const SizedBox(width: AppSizes.lg),
            Expanded(
              child: Wrap(
                spacing: AppSizes.xl,
                runSpacing: AppSizes.md,
                children: [
                  _SummaryItem(
                    label: 'Colleges',
                    value: '${institution.colleges}',
                  ),
                  _SummaryItem(
                    label: 'Exam Groups',
                    value: '${institution.examGroups}',
                  ),
                  _SummaryItem(
                    label: 'Plan',
                    value: institution.subscriptionPlan,
                  ),
                  _SummaryItem(
                    label: 'Last Activity',
                    value: institution.lastActivity,
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusChip(
                    label: institution.status,
                    color: institution.status == 'Active'
                        ? AppColors.greenDark
                        : AppColors.warning,
                  ),
                  const SizedBox(height: AppSizes.md),
                  Text('Capacity ${(capacity * 100).round()}%'),
                  const SizedBox(height: AppSizes.sm),
                  LinearProgressIndicator(value: capacity),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  const _SummaryItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
