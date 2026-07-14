import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_sizes.dart';
import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showActionLabel = constraints.maxWidth >= 760;

          return Row(
            children: [
              Flexible(
                flex: 2,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: TextField(
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: compact
                          ? 'Search'
                          : 'Search institutions, subscriptions, alerts',
                      prefixIcon: const Icon(Icons.search),
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Theme',
                onPressed: () {},
                icon: const Icon(Icons.contrast_outlined),
              ),
              IconButton(
                tooltip: 'Notifications',
                onPressed: () => context.go(AppRoutes.notifications),
                icon: const Badge(
                  label: Text('6'),
                  child: Icon(Icons.notifications_none_outlined),
                ),
              ),
              const SizedBox(width: AppSizes.sm),
              if (showActionLabel)
                FilledButton.icon(
                  onPressed: () =>
                      context.go('${AppRoutes.institutions}/onboarding'),
                  icon: const Icon(Icons.add),
                  label: const Text('Onboard Institution'),
                )
              else
                IconButton.filled(
                  tooltip: 'Onboard Institution',
                  onPressed: () =>
                      context.go('${AppRoutes.institutions}/onboarding'),
                  icon: const Icon(Icons.add),
                ),
            ],
          );
        },
      ),
    );
  }
}
