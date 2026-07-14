import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/section_header.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../controller/institution_detail_controller.dart';
import '../models/institution_detail_model.dart';

class InstitutionDetailTabs extends ConsumerWidget {
  const InstitutionDetailTabs({
    super.key,
    required this.institutionId,
    required this.detail,
  });

  final String institutionId;
  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionDetailControllerProvider(institutionId));
    final controller = ref.read(
      institutionDetailControllerProvider(institutionId).notifier,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppSizes.sm,
              children: [
                for (final tab in _tabs)
                  ChoiceChip(
                    label: Text(tab),
                    selected: state.selectedTab == tab,
                    onSelected: (_) => controller.selectTab(tab),
                  ),
              ],
            ),
            const SizedBox(height: AppSizes.lg),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _TabBody(
                key: ValueKey(state.selectedTab),
                tab: state.selectedTab,
                detail: detail,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabBody extends StatelessWidget {
  const _TabBody({super.key, required this.tab, required this.detail});

  final String tab;
  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    return switch (tab) {
      'Analytics' => _AnalyticsTab(detail: detail),
      'Activity' => _ActivityTab(detail: detail),
      'Colleges' => _CollegesTab(detail: detail),
      'Exam Groups' => _ExamGroupsTab(detail: detail),
      'Mappings' => _MappingsTab(detail: detail),
      'Subscription' => _SubscriptionsTab(detail: detail),
      'Configuration' => const _SimpleTab(
          title: 'Configuration',
          children: [
            _InfoTile('Exam UI version', 'v12'),
            _InfoTile('Behavior profile', 'Strict assessment'),
            _InfoTile('Proctoring mode', 'Hybrid'),
          ],
        ),
      _ => _OverviewTab(detail: detail),
    };
  }
}

class _CollegesTab extends StatelessWidget {
  const _CollegesTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    if (detail.colleges.isEmpty) {
      return const _SimpleTab(
        title: 'Colleges',
        children: [_InfoTile('No colleges', 'Nothing mapped yet')],
      );
    }
    return _SimpleTab(
      title: 'Colleges',
      children: [
        for (final college in detail.colleges)
          _InfoTile(
            college.name,
            '${college.students} students · ${college.status}',
          ),
      ],
    );
  }
}

class _ExamGroupsTab extends StatelessWidget {
  const _ExamGroupsTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    if (detail.examGroups.isEmpty) {
      return const _SimpleTab(
        title: 'Exam Groups',
        children: [_InfoTile('No exam groups', 'Nothing configured yet')],
      );
    }
    return _SimpleTab(
      title: 'Exam Groups',
      children: [
        for (final group in detail.examGroups)
          _InfoTile(group.name, '${group.schedule} · ${group.status}'),
      ],
    );
  }
}

class _MappingsTab extends StatelessWidget {
  const _MappingsTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    if (detail.mappings.isEmpty) {
      return const _SimpleTab(
        title: 'Mappings',
        children: [_InfoTile('No mappings', 'Nothing mapped yet')],
      );
    }
    return _SimpleTab(
      title: 'Mappings',
      children: [
        for (final mapping in detail.mappings)
          _InfoTile(
            mapping.college,
            '${mapping.examGroup} · ${mapping.academicScope} · ${mapping.status}',
          ),
      ],
    );
  }
}

class _SubscriptionsTab extends StatelessWidget {
  const _SubscriptionsTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    if (detail.subscriptions.isEmpty) {
      return const _SimpleTab(
        title: 'Subscriptions',
        children: [
          _InfoTile('No subscription records', 'No active subscription'),
        ],
      );
    }
    return _SimpleTab(
      title: 'Subscriptions',
      children: [
        for (final subscription in detail.subscriptions)
          _InfoTile(
            subscription.plan,
            '${subscription.status} · expires ${subscription.expiryDate}',
          ),
      ],
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'KPI Metrics'),
        const SizedBox(height: AppSizes.md),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: detail.overview.metrics.length,
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 260,
            mainAxisExtent: 120,
            crossAxisSpacing: AppSizes.md,
            mainAxisSpacing: AppSizes.md,
          ),
          itemBuilder: (context, index) {
            final metric = detail.overview.metrics[index];
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(metric.label),
                    const Spacer(),
                    Text(
                      metric.value,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    Text(
                      '${metric.trend >= 0 ? '+' : ''}${metric.trend}% trend',
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _AnalyticsTab extends StatelessWidget {
  const _AnalyticsTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Usage Analytics'),
        const SizedBox(height: AppSizes.md),
        SizedBox(
          height: 260,
          child: BarChart(
            BarChartData(
              borderData: FlBorderData(show: false),
              titlesData: const FlTitlesData(
                topTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              barGroups: [
                for (var i = 0; i < detail.analytics.length; i++)
                  BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: detail.analytics[i].attempts,
                        width: 24,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ActivityTab extends StatelessWidget {
  const _ActivityTab({required this.detail});

  final InstitutionDetailModel detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Activity History'),
        const SizedBox(height: AppSizes.md),
        for (final item in detail.activity)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const CircleAvatar(child: Icon(Icons.history)),
            title: Text(item.title),
            subtitle: Text('${item.actor} · ${item.timestamp}'),
          ),
        const Divider(),
        const SectionHeader(title: 'Alerts'),
        const SizedBox(height: AppSizes.md),
        for (final alert in detail.alerts)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(alert.title),
            trailing: StatusChip(
              label: alert.severity,
              color: alert.severity == 'Critical'
                  ? AppColors.redDark
                  : AppColors.warning,
            ),
          ),
      ],
    );
  }
}

class _SimpleTab extends StatelessWidget {
  const _SimpleTab({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title),
        const SizedBox(height: AppSizes.md),
        Wrap(spacing: AppSizes.md, runSpacing: AppSizes.md, children: children),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: AppSizes.sm),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }
}

const _tabs = [
  'Overview',
  'Analytics',
  'Activity',
  'Colleges',
  'Exam Groups',
  'Mappings',
  'Subscription',
  'Configuration',
];
