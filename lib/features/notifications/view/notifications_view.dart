import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/skeleton_loader.dart';
import '../controller/notifications_controller.dart';
import '../widgets/notification_detail_panel.dart';
import '../widgets/notification_filter_bar.dart';
import '../widgets/notification_list_panel.dart';

class NotificationsView extends ConsumerWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(notificationsControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Notification Center',
          subtitle:
              'Review operational notifications, read states, and time-grouped updates.',
          trailing: FilledButton.icon(
            onPressed: () =>
                ref.read(notificationsControllerProvider.notifier).load(),
            icon: const Icon(Icons.refresh),
            label: const Text('Refresh'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        const NotificationFilterBar(),
        const SizedBox(height: AppSizes.lg),
        if (state.loading)
          const SkeletonLoader(height: 520)
        else if (state.error != null)
          ErrorState(
            message: state.error!,
            onRetry: () =>
                ref.read(notificationsControllerProvider.notifier).load(),
          )
        else if (state.data.isEmpty)
          const EmptyState(
            title: 'No notifications',
            message: 'Notifications will appear here as system events occur.',
          )
        else
          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: NotificationListPanel()),
              SizedBox(width: AppSizes.lg),
              Expanded(child: NotificationDetailPanel()),
            ],
          ),
      ],
    );
  }
}
