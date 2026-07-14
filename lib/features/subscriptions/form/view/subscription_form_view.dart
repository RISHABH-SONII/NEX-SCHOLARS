import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/error_state.dart';
import '../../../../../shared/widgets/page_header.dart';
import '../../../../../shared/widgets/skeleton_loader.dart';
import '../controller/subscription_form_controller.dart';
import '../widgets/subscription_form_sections.dart';

class SubscriptionFormView extends ConsumerWidget {
  const SubscriptionFormView({super.key, this.subscriptionId});

  final String? subscriptionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = subscriptionFormControllerProvider(subscriptionId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);

    if (state.loading) return const SkeletonLoader(height: 520);
    if (state.error != null && state.editMode && state.draft.id.isEmpty) {
      return ErrorState(
        message: state.error!,
        onRetry: () => context.go(AppRoutes.subscriptions),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PageHeader(
          title: state.editMode ? 'Edit Subscription' : 'Create Subscription',
          subtitle: state.editMode
              ? 'Update validity, status, and limits. Scope and academic access are locked.'
              : 'Assign academic access and limits to an institution group, college, or exam group.',
        ),
        const SizedBox(height: AppSizes.lg),
        if (state.error != null) ...[
          _ErrorBanner(message: state.error!),
          const SizedBox(height: AppSizes.lg),
        ],
        SubscriptionFormSections(state: state, controller: controller),
        const SizedBox(height: AppSizes.lg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.md),
            child: Row(
              children: [
                _PlainActionButton(
                  label: 'Cancel',
                  icon: Icons.close,
                  enabled: !state.saving,
                  onTap: () => _goAfterFrame(context, AppRoutes.subscriptions),
                ),
                const Spacer(),
                _PlainActionButton(
                  label: state.saving
                      ? 'Saving...'
                      : state.editMode
                      ? 'Save Changes'
                      : 'Save',
                  icon: Icons.save_outlined,
                  primary: true,
                  enabled: !state.saving,
                  onTap: () async {
                    final saved = await controller.save();
                    if (saved && context.mounted) {
                      _goAfterFrame(context, AppRoutes.subscriptions);
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        message,
        style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer),
      ),
    );
  }
}

class _PlainActionButton extends StatelessWidget {
  const _PlainActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.primary = false,
    this.enabled = true,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool primary;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = primary ? colors.onPrimary : colors.primary;
    final background = primary ? colors.primary : colors.surface;
    final border = primary ? colors.primary : colors.outlineVariant;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.55,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.md,
            vertical: AppSizes.sm,
          ),
          decoration: BoxDecoration(
            color: background,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: AppSizes.sm),
              Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _goAfterFrame(BuildContext context, String location) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (context.mounted) context.go(location);
  });
}
