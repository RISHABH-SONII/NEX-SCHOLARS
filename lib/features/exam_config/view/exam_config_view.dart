import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../shared/widgets/empty_state.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/skeleton_loader.dart';
import '../controller/exam_config_controller.dart';
import '../widgets/exam_config_workspace.dart';

class ExamConfigView extends ConsumerWidget {
  const ExamConfigView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(examConfigControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Exam Configuration',
          subtitle:
              'Configure question rules, section UI, behavior policies, dependency checks, and version previews.',
          trailing: FilledButton.icon(
            onPressed: state.loading
                ? null
                : () =>
                      ref.read(examConfigControllerProvider.notifier).publish(),
            icon: const Icon(Icons.publish_outlined),
            label: Text('Publish ${state.version}'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        if (state.loading)
          const SkeletonLoader(height: 560)
        else if (state.error != null)
          ErrorState(
            message: state.error!,
            onRetry: () =>
                ref.read(examConfigControllerProvider.notifier).load(),
          )
        else if (state.data == null)
          const EmptyState(
            title: 'No configuration',
            message: 'Mock configuration data is unavailable.',
          )
        else
          const ExamConfigWorkspace(),
      ],
    );
  }
}
