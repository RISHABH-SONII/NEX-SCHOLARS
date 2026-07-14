import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../shared/widgets/error_state.dart';
import '../../../shared/widgets/page_header.dart';
import '../../../shared/widgets/skeleton_loader.dart';
import '../controller/settings_controller.dart';
import '../widgets/settings_sections.dart';

class SettingsView extends ConsumerWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(settingsControllerProvider);

    ref.listen(settingsControllerProvider, (previous, next) {
      if (next.saved && previous?.saved != true) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Settings saved')));
      }
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: 'Settings',
          subtitle:
              'Manage UI preferences, notification rules, profile defaults, and admin console behavior.',
          trailing: FilledButton.icon(
            onPressed: state.loading
                ? null
                : () => ref.read(settingsControllerProvider.notifier).save(),
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save Settings'),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        if (state.loading)
          const SkeletonLoader(height: 520)
        else if (state.error != null)
          ErrorState(
            message: state.error!,
            onRetry: () => ref.read(settingsControllerProvider.notifier).load(),
          )
        else
          const SettingsSections(),
      ],
    );
  }
}
