import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../controller/notifications_controller.dart';

class NotificationFilterBar extends ConsumerWidget {
  const NotificationFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationsControllerProvider);
    final controller = ref.read(notificationsControllerProvider.notifier);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Row(
          children: [
            SizedBox(
              width: 360,
              child: TextField(
                onChanged: controller.search,
                decoration: const InputDecoration(
                  isDense: true,
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search notifications',
                ),
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final filter in const [
                      'All',
                      'Unread',
                      'Read',
                      'Subscription',
                      'Alert',
                      'Configuration',
                    ])
                      Padding(
                        padding: const EdgeInsets.only(right: AppSizes.sm),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: state.filter == filter,
                          onSelected: (_) => controller.setFilter(filter),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Text(
              '${controller.filteredData.where((item) => !item.read).length} unread',
            ),
          ],
        ),
      ),
    );
  }
}
