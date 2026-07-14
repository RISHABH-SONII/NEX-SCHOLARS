import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../shared/widgets/error_state.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../../../../../shared/widgets/skeleton_loader.dart';
import '../controller/institution_detail_controller.dart';
import '../widgets/institution_detail_tabs.dart';
import '../widgets/institution_summary_panel.dart';

class InstitutionDetailView extends ConsumerWidget {
  const InstitutionDetailView({super.key, required this.institutionId});

  final String institutionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(institutionDetailControllerProvider(institutionId));

    if (state.loading) {
      return const Column(
        children: [
          SkeletonLoader(height: 120),
          SizedBox(height: AppSizes.md),
          SkeletonLoader(height: 420),
        ],
      );
    }

    if (state.error != null) {
      return ErrorState(
        message: state.error!,
        onRetry: () => ref
            .read(institutionDetailControllerProvider(institutionId).notifier)
            .load(institutionId),
      );
    }

    final detail = state.data;
    if (detail == null) {
      return ErrorState(
        message: 'Institution data is unavailable.',
        onRetry: () => ref
            .read(institutionDetailControllerProvider(institutionId).notifier)
            .load(institutionId),
      );
    }
    final institution = detail.overview;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: institution.name,
          subtitle:
              '${institution.code} · ${institution.region} · ${institution.status}',
          trailing: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Edit Institution'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        InstitutionSummaryPanel(institution: institution),
        const SizedBox(height: AppSizes.lg),
        InstitutionDetailTabs(institutionId: institutionId, detail: detail),
      ],
    );
  }
}
