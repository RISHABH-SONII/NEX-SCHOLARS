import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../controller/subscriptions_list_controller.dart';
import '../models/subscription_model.dart';

class SubscriptionsTable extends ConsumerWidget {
  const SubscriptionsTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriptionsListControllerProvider);
    final controller = ref.read(subscriptionsListControllerProvider.notifier);
    final rows = controller.pagedData;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          children: [
            SizedBox(
              height: 420,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 1600,
                  child: Column(
                    children: [
                      _HeaderRow(controller: controller),
                      const Divider(height: 1),
                      Expanded(
                        child: ListView.separated(
                          itemCount: rows.length,
                          separatorBuilder: (context, index) => const Divider(height: 1),
                          itemBuilder: (context, index) => _SubscriptionRow(
                            item: rows[index],
                            onOpen: () => context.go(
                              '${AppRoutes.subscriptions}/${rows[index].id}',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Text('Page ${state.page} of ${controller.pageCount}'),
                const Spacer(),
                _PagerButton(
                  label: 'Previous',
                  enabled: state.page > 1,
                  onTap: () => controller.changePage(state.page - 1),
                ),
                const SizedBox(width: AppSizes.sm),
                _PagerButton(
                  label: 'Next',
                  enabled: state.page < controller.pageCount,
                  onTap: () => controller.changePage(state.page + 1),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow({required this.controller});

  final SubscriptionsListController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Row(
        children: [
          _HeaderCell('Scope Type', 150, () => controller.sort('scopeType')),
          _HeaderCell('Scope Name', 230, () => controller.sort('scopeName')),
          _HeaderCell('Exam Type', 130, () => controller.sort('examType')),
          _HeaderCell('Grade', 110, () => controller.sort('grade')),
          const _Cell('Subject', 120, header: true),
          _HeaderCell('Valid From', 120, () => controller.sort('validFrom')),
          _HeaderCell('Valid To', 120, () => controller.sort('validTo')),
          _HeaderCell(
            'Student Limit',
            120,
            () => controller.sort('studentLimit'),
            alignEnd: true,
          ),
          _HeaderCell(
            'Weekly',
            90,
            () => controller.sort('weeklyLimit'),
            alignEnd: true,
          ),
          _HeaderCell(
            'Monthly',
            100,
            () => controller.sort('monthlyLimit'),
            alignEnd: true,
          ),
          _HeaderCell(
            'Yearly',
            90,
            () => controller.sort('yearlyLimit'),
            alignEnd: true,
          ),
          _HeaderCell('Status', 120, () => controller.sort('status')),
          const _Cell('Actions', 100, header: true),
        ],
      ),
    );
  }
}

class _SubscriptionRow extends ConsumerWidget {
  const _SubscriptionRow({required this.item, required this.onOpen});

  final SubscriptionModel item;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SizedBox(
      height: 72,
      child: Row(
        children: [
          _Cell(item.scopeType, 150, onTap: onOpen),
          _ScopeCell(item: item, onTap: onOpen),
          _Cell(item.examType, 130, onTap: onOpen),
          _Cell(item.grade, 110, onTap: onOpen),
          _Cell(item.subject ?? '-', 120, onTap: onOpen),
          _Cell(item.startDate, 120, onTap: onOpen),
          _Cell(item.expiryDate, 120, onTap: onOpen),
          _Cell('${item.studentLimit}', 120, onTap: onOpen, alignEnd: true),
          _Cell('${item.weeklyTestLimit}', 90, onTap: onOpen, alignEnd: true),
          _Cell('${item.monthlyTestLimit}', 100, onTap: onOpen, alignEnd: true),
          _Cell('${item.yearlyTestLimit}', 90, onTap: onOpen, alignEnd: true),
          SizedBox(
            width: 120,
            child: Align(
              alignment: Alignment.centerLeft,
              child: StatusChip(label: item.status, color: _statusColor(item)),
            ),
          ),
          SizedBox(
            width: 100,
            child: Row(
              children: [
                _ActionText(label: 'View', onTap: onOpen),
                _ActionText(
                  label: 'Edit',
                  onTap: () =>
                      context.go('${AppRoutes.subscriptions}/${item.id}/edit'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScopeCell extends StatelessWidget {
  const _ScopeCell({required this.item, required this.onTap});

  final SubscriptionModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 230,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.scopeName,
                style: const TextStyle(fontWeight: FontWeight.w800),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                item.scopeEntityId,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell(
    this.label,
    this.width,
    this.onTap, {
    this.alignEnd = false,
  });

  final String label;
  final double width;
  final VoidCallback onTap;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    return _Cell(label, width, header: true, alignEnd: alignEnd, onTap: onTap);
  }
}

class _Cell extends StatelessWidget {
  const _Cell(
    this.text,
    this.width, {
    this.header = false,
    this.alignEnd = false,
    this.onTap,
  });

  final String text;
  final double width;
  final bool header;
  final bool alignEnd;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final child = SizedBox(
      width: width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm),
        child: Align(
          alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: header ? const TextStyle(fontWeight: FontWeight.w800) : null,
          ),
        ),
      ),
    );

    if (onTap == null) return child;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: child,
    );
  }
}

class _ActionText extends StatelessWidget {
  const _ActionText({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.xs,
          vertical: AppSizes.sm,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _PagerButton extends StatelessWidget {
  const _PagerButton({
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.45,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.md,
            vertical: AppSizes.sm,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.outline),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}

Color _statusColor(SubscriptionModel item) {
  return switch (item.status) {
    'ACTIVE' => Colors.green.shade700,
    'SUSPENDED' => Colors.red.shade700,
    'EXPIRED' => Colors.orange.shade800,
    'INACTIVE' => Colors.grey.shade700,
    _ => Colors.blue.shade700,
  };
}
