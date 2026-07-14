import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../models/dashboard_metrics_model.dart';

class CapacityPanel extends StatelessWidget {
  const CapacityPanel({super.key, required this.items});

  final List<CapacityInsightModel> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Capacity Insights'),
            const SizedBox(height: AppSizes.md),
            for (final item in items) _CapacityRow(item: item),
          ],
        ),
      ),
    );
  }
}

class _CapacityRow extends StatelessWidget {
  const _CapacityRow({required this.item});

  final CapacityInsightModel item;

  @override
  Widget build(BuildContext context) {
    final percent = item.used / item.total;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Text('${item.used}/${item.total}'),
            ],
          ),
          const SizedBox(height: AppSizes.sm),
          LinearProgressIndicator(value: percent.clamp(0, 1)),
        ],
      ),
    );
  }
}
