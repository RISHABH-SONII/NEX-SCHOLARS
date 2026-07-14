import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/routing/app_routes.dart';
import '../../../../../shared/widgets/section_header.dart';

class QuickActionsPanel extends StatelessWidget {
  const QuickActionsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(title: 'Quick Actions'),
            const SizedBox(height: AppSizes.md),
            _ActionButton(
              icon: Icons.add_business_outlined,
              label: 'Onboard institution',
              onPressed: () =>
                  context.go('${AppRoutes.institutions}/onboarding'),
            ),
            _ActionButton(
              icon: Icons.warning_amber_outlined,
              label: 'Open alerts center',
              onPressed: () => context.go(AppRoutes.alerts),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.sm),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}
