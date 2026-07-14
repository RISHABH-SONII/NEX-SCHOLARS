import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../models/dashboard_metrics_model.dart';

class ActivityPanel extends StatelessWidget {
  const ActivityPanel({super.key, required this.items});

  final List<ActivityItemModel> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Activity Feed'),
            const SizedBox(height: AppSizes.md),
            for (final item in items)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(child: Icon(Icons.history)),
                title: Text(item.title),
                subtitle: Text('${item.actor} · ${item.timestamp}'),
                onTap: () {
                  final route = _routeFor(item);
                  if (route != null) context.go(route);
                },
              ),
          ],
        ),
      ),
    );
  }
}

String? _routeFor(ActivityItemModel item) {
  final title = item.title.toLowerCase();
  if (title.contains('veda engineering')) {
    return '${AppRoutes.institutions}/inst_veda';
  }
  if (title.contains('north valley')) {
    return '${AppRoutes.subscriptions}/sub_nvu';
  }
  if (title.contains('scholarnet')) {
    return '${AppRoutes.institutions}/inst_scholarnet';
  }
  return null;
}
