import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../models/dashboard_metrics_model.dart';

class SystemHealthPanel extends StatelessWidget {
  const SystemHealthPanel({super.key, required this.items});

  final List<SystemHealthModel> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'System Health'),
            const SizedBox(height: AppSizes.md),
            for (final item in items)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(item.service),
                subtitle: Text('${item.uptime.toStringAsFixed(2)}% uptime'),
                trailing: StatusChip(
                  label: item.status,
                  color: item.status == 'Healthy'
                      ? AppColors.greenDark
                      : AppColors.warning,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
