import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/error_state.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../../../../shared/widgets/skeleton_loader.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../../list/models/subscription_model.dart';
import '../controller/subscription_detail_controller.dart';
import '../models/subscription_detail_model.dart';

class SubscriptionDetailView extends ConsumerWidget {
  const SubscriptionDetailView({super.key, required this.subscriptionId});

  final String subscriptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(
      subscriptionDetailControllerProvider(subscriptionId),
    );

    if (state.loading) {
      return const Column(
        children: [
          SkeletonLoader(height: 124),
          SizedBox(height: AppSizes.md),
          SkeletonLoader(height: 420),
        ],
      );
    }

    if (state.error != null) {
      return ErrorState(
        message: state.error!,
        onRetry: () => ref
            .read(subscriptionDetailControllerProvider(subscriptionId).notifier)
            .load(subscriptionId),
      );
    }

    final detail = state.data;
    if (detail == null) {
      return ErrorState(
        message: 'Subscription data is unavailable.',
        onRetry: () => ref
            .read(subscriptionDetailControllerProvider(subscriptionId).notifier)
            .load(subscriptionId),
      );
    }

    final subscription = detail.overview;
    final scopeName = subscription.scopeName.isEmpty
        ? detail.institution.name
        : subscription.scopeName;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: scopeName,
          subtitle:
              '${subscription.scopeType} · ${subscription.examType} · ${subscription.grade}',
          trailing: Wrap(
            spacing: AppSizes.sm,
            children: [
              OutlinedButton.icon(
                onPressed: () => context.go(AppRoutes.subscriptions),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),
              FilledButton.icon(
                onPressed: () => context.go(
                  '${AppRoutes.subscriptions}/$subscriptionId/edit',
                ),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Edit'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        _OverviewCards(subscription: subscription, detail: detail),
        const SizedBox(height: AppSizes.lg),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _LimitsPanel(subscription: subscription)),
            const SizedBox(width: AppSizes.lg),
            Expanded(child: _UsagePanel(subscription: subscription)),
          ],
        ),
        const SizedBox(height: AppSizes.lg),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _ActivityPanel(detail: detail)),
            const SizedBox(width: AppSizes.lg),
            Expanded(child: _AlertsPanel(detail: detail)),
          ],
        ),
      ],
    );
  }
}

class _OverviewCards extends StatelessWidget {
  const _OverviewCards({required this.subscription, required this.detail});

  final SubscriptionModel subscription;
  final SubscriptionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    final subject = subscription.subject?.trim().isEmpty ?? true
        ? 'All subjects'
        : subscription.subject!;
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 300,
        mainAxisExtent: 124,
        crossAxisSpacing: AppSizes.md,
        mainAxisSpacing: AppSizes.md,
      ),
      children: [
        _InfoCard('Scope Type', subscription.scopeType),
        _InfoCard(
          'Scope Entity',
          subscription.scopeName.isEmpty
              ? detail.institution.name
              : subscription.scopeName,
        ),
        _InfoCard(
          'Academic Access',
          '${subscription.examType} · ${subscription.grade}',
        ),
        _InfoCard('Subject', subject),
        _InfoCard('Valid From', subscription.startDate),
        _InfoCard('Valid To', subscription.expiryDate),
        _StatusCard(subscription: subscription),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            const Spacer(),
            Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.subscription});

  final SubscriptionModel subscription;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Status', style: Theme.of(context).textTheme.bodySmall),
            const Spacer(),
            Align(
              alignment: Alignment.centerLeft,
              child: StatusChip(
                label: subscription.status,
                color: _statusColor(subscription.status),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LimitsPanel extends StatelessWidget {
  const _LimitsPanel({required this.subscription});

  final SubscriptionModel subscription;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Subscription Limits'),
            const SizedBox(height: AppSizes.md),
            _MetricRow('Student Limit', subscription.studentLimit),
            _MetricRow('Weekly Test Limit', subscription.weeklyTestLimit),
            _MetricRow('Monthly Test Limit', subscription.monthlyTestLimit),
            _MetricRow('Yearly Test Limit', subscription.yearlyTestLimit),
          ],
        ),
      ),
    );
  }
}

class _UsagePanel extends StatelessWidget {
  const _UsagePanel({required this.subscription});

  final SubscriptionModel subscription;

  @override
  Widget build(BuildContext context) {
    final canCreateTest =
        subscription.currentWeekTestCount < subscription.weeklyTestLimit &&
        subscription.currentMonthTestCount < subscription.monthlyTestLimit &&
        subscription.currentYearTestCount < subscription.yearlyTestLimit;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Usage'),
            const SizedBox(height: AppSizes.md),
            _MetricRow('Students', subscription.currentStudentCount),
            _MetricRow('Week Tests', subscription.currentWeekTestCount),
            _MetricRow('Month Tests', subscription.currentMonthTestCount),
            _MetricRow('Year Tests', subscription.currentYearTestCount),
            const Divider(),
            StatusChip(
              label: canCreateTest
                  ? 'Test creation allowed'
                  : 'Test creation blocked',
              color: canCreateTest
                  ? Colors.green.shade700
                  : Colors.red.shade700,
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow(this.label, this.value);

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.sm),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Text('$value', style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _ActivityPanel extends StatelessWidget {
  const _ActivityPanel({required this.detail});

  final SubscriptionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Activity'),
            const SizedBox(height: AppSizes.md),
            if (detail.activity.isEmpty)
              const Text('No activity recorded.')
            else
              for (final event in detail.activity)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(event.title),
                  subtitle: Text('${event.actor} · ${event.timestamp}'),
                ),
          ],
        ),
      ),
    );
  }
}

class _AlertsPanel extends StatelessWidget {
  const _AlertsPanel({required this.detail});

  final SubscriptionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(title: 'Alerts'),
            const SizedBox(height: AppSizes.md),
            if (detail.alerts.isEmpty)
              StatusChip(
                label: 'No active alerts',
                color: Colors.green.shade700,
              )
            else
              for (final alert in detail.alerts)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(alert.title),
                  subtitle: Text(alert.status),
                  trailing: StatusChip(
                    label: alert.severity,
                    color: alert.severity == 'Critical'
                        ? Colors.red.shade700
                        : Colors.orange.shade800,
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

Color _statusColor(String status) {
  return switch (status) {
    'ACTIVE' || 'Active' => Colors.green.shade700,
    'SUSPENDED' || 'Suspended' => Colors.red.shade700,
    'EXPIRED' || 'Expiring' => Colors.orange.shade800,
    'INACTIVE' => Colors.grey.shade700,
    _ => Colors.blue.shade700,
  };
}
