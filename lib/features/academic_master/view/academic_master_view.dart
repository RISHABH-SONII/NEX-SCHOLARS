import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/skeleton_loader.dart';
import '../controller/academic_master_controller.dart';
import '../widgets/academic_master_workspace.dart';

class AcademicMasterView extends ConsumerWidget {
  const AcademicMasterView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(academicMasterControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Academic Master',
          subtitle:
              'Manage subject, topic, and concept hierarchies with mapping and bulk actions.',
          trailing: FilledButton.icon(
            onPressed: () => ref
                .read(academicMasterControllerProvider.notifier)
                .toggleBulkMode(),
            icon: const Icon(Icons.select_all_outlined),
            label: Text(state.bulkMode ? 'Exit Bulk Mode' : 'Bulk Actions'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        if (state.loading)
          const SkeletonLoader(height: 560)
        else if (state.error != null)
          ErrorState(
            message: state.error!,
            onRetry: () =>
                ref.read(academicMasterControllerProvider.notifier).load(),
          )
        else if (state.data == null)
          const EmptyState(
            title: 'No academic data',
            message: 'Subjects, topics, and concepts are unavailable.',
          )
        else
          const AcademicMasterWorkspace(),
      ],
    );
  }
}
