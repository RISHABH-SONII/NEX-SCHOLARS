import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../shared/widgets/status_chip.dart';
import '../controller/institutions_list_controller.dart';
import '../models/institution_model.dart';

class InstitutionsTable extends ConsumerWidget {
  const InstitutionsTable({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionsListControllerProvider);
    final controller = ref.read(institutionsListControllerProvider.notifier);
    final rows = controller.pagedData;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          children: [
            SizedBox(
              height: 420,
              child: DataTable2(
                columnSpacing: 18,
                dataRowHeight: 72,
                horizontalMargin: 12,
                minWidth: 980,
                sortColumnIndex: _sortColumnIndex(state.sortBy),
                sortAscending: !state.sortDescending,
                columns: [
                  DataColumn2(
                    label: const Text('Institution Name'),
                    size: ColumnSize.L,
                    onSort: (_, __) => controller.sort('name'),
                  ),
                  DataColumn(
                    label: const Text('Code'),
                    onSort: (_, __) => controller.sort('code'),
                  ),
                  DataColumn(
                    label: const Text('Subscription'),
                    onSort: (_, __) => controller.sort('subscription'),
                  ),
                  DataColumn(
                    label: const Text('Capacity'),
                    onSort: (_, __) => controller.sort('capacity'),
                  ),
                  DataColumn2(
                    label: const Text('Status'),
                    fixedWidth: 128,
                    onSort: (_, __) => controller.sort('status'),
                  ),
                  DataColumn(
                    label: const Text('Last Activity'),
                    onSort: (_, __) => controller.sort('lastActivity'),
                  ),
                  const DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final institution in rows)
                    DataRow(
                      onSelectChanged: (_) => context.go(
                        '${AppRoutes.institutions}/${institution.id}',
                      ),
                      cells: [
                        DataCell(
                          _InstitutionName(institution: institution),
                          onTap: () => context.go(
                            '${AppRoutes.institutions}/${institution.id}',
                          ),
                        ),
                        DataCell(Text(institution.code)),
                        DataCell(_SubscriptionCell(institution: institution)),
                        DataCell(_CapacityCell(institution: institution)),
                        DataCell(_StatusCell(status: institution.status)),
                        DataCell(Text(institution.lastActivity)),
                        DataCell(_ActionsCell(institution: institution)),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Row(
              children: [
                Text('Page ${state.page} of ${controller.pageCount}'),
                const Spacer(),
                IconButton(
                  tooltip: 'Previous page',
                  onPressed: state.page == 1
                      ? null
                      : () => controller.changePage(state.page - 1),
                  icon: const Icon(Icons.chevron_left),
                ),
                IconButton(
                  tooltip: 'Next page',
                  onPressed: state.page == controller.pageCount
                      ? null
                      : () => controller.changePage(state.page + 1),
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  int _sortColumnIndex(String sortBy) {
    return switch (sortBy) {
      'code' => 1,
      'subscription' => 2,
      'capacity' => 3,
      'status' => 4,
      'lastActivity' => 5,
      _ => 0,
    };
  }
}

class _InstitutionName extends StatelessWidget {
  const _InstitutionName({required this.institution});

  final InstitutionModel institution;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(child: Text(institution.code.substring(0, 2))),
        const SizedBox(width: AppSizes.sm),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                institution.name,
                style: const TextStyle(fontWeight: FontWeight.w800),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                institution.region,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SubscriptionCell extends StatelessWidget {
  const _SubscriptionCell({required this.institution});

  final InstitutionModel institution;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(institution.subscriptionPlan),
        Text(
          institution.subscriptionStatus,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _CapacityCell extends StatelessWidget {
  const _CapacityCell({required this.institution});

  final InstitutionModel institution;

  @override
  Widget build(BuildContext context) {
    final percent = institution.capacityUsed / institution.capacityTotal;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${(percent * 100).round()}%'),
        const SizedBox(height: 6),
        SizedBox(width: 120, child: LinearProgressIndicator(value: percent)),
      ],
    );
  }
}

class _StatusCell extends StatelessWidget {
  const _StatusCell({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Active' => AppColors.greenDark,
      'Suspended' => AppColors.redDark,
      _ => AppColors.warning,
    };
    return Align(
      alignment: Alignment.centerLeft,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: StatusChip(label: status, color: color),
      ),
    );
  }
}

class _ActionsCell extends StatelessWidget {
  const _ActionsCell({required this.institution});

  final InstitutionModel institution;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Institution actions',
      onSelected: (value) {
        if (value == 'view') {
          context.go('${AppRoutes.institutions}/${institution.id}');
        }
      },
      itemBuilder: (context) => const [
        PopupMenuItem(value: 'view', child: Text('View')),
        PopupMenuItem(value: 'edit', child: Text('Edit')),
        PopupMenuItem(value: 'suspend', child: Text('Suspend')),
        PopupMenuItem(value: 'analytics', child: Text('Analytics')),
      ],
    );
  }
}
