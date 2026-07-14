import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../controller/notifications_controller.dart';
import '../models/notification_model.dart';

class NotificationListPanel extends ConsumerWidget {
  const NotificationListPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(notificationsControllerProvider.notifier);
    final state = ref.watch(notificationsControllerProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final entry in controller.groupedData.entries) ...[
              Text(entry.key, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSizes.sm),
              for (final item in entry.value)
                _NotificationTile(
                  item: item,
                  selected: state.selectedNotification?.id == item.id,
                  onTap: () => controller.select(item),
                ),
              const SizedBox(height: AppSizes.md),
            ],
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NotificationModel item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      selected: selected,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
      leading: Icon(
        item.read
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
      ),
      title: Text(
        item.title,
        style: TextStyle(
          fontWeight: item.read ? FontWeight.w500 : FontWeight.w800,
        ),
      ),
      subtitle: Text('${item.category} · ${item.timestamp}'),
      trailing: item.read ? null : const Icon(Icons.circle, size: 10),
      onTap: onTap,
    );
  }
}
