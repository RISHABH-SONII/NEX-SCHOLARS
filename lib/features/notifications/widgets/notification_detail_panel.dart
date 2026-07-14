import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/status_chip.dart';
import '../controller/notifications_controller.dart';

class NotificationDetailPanel extends ConsumerWidget {
  const NotificationDetailPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final item =
        ref.watch(notificationsControllerProvider).selectedNotification;
    final controller = ref.read(notificationsControllerProvider.notifier);

    if (item == null) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(AppSizes.lg),
          child: Text('Select a notification to view details.'),
        ),
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Notification Detail'),
            const SizedBox(height: AppSizes.md),
            Text(item.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSizes.sm),
            Text(item.body),
            const SizedBox(height: AppSizes.md),
            Wrap(
              spacing: AppSizes.sm,
              children: [
                StatusChip(
                  label: item.category,
                  color: Theme.of(context).colorScheme.primary,
                ),
                StatusChip(label: item.priority, color: AppColors.warning),
                StatusChip(
                  label: item.read ? 'Read' : 'Unread',
                  color: item.read ? AppColors.greenDark : AppColors.blueDark,
                ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            FilledButton.icon(
              onPressed: item.read ? null : controller.markSelectedRead,
              icon: const Icon(Icons.mark_email_read_outlined),
              label: const Text('Mark as read'),
            ),
          ],
        ),
      ),
    );
  }
}
