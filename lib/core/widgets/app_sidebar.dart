import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_sizes.dart';
import '../routing/app_routes.dart';
import '../theme/app_colors.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key, required this.location, this.compact = false});

  final String location;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: compact ? AppSizes.collapsedSidebarWidth : AppSizes.sidebarWidth,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(right: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _BrandHeader(compact: compact),
              const SizedBox(height: AppSizes.lg),
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return _SidebarItem(
                      item: item,
                      compact: compact,
                      selected: location == item.route ||
                          location.startsWith('${item.route}/'),
                      onTap: () => context.go(item.route),
                    );
                  },
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSizes.xs),
                  itemCount: _items.length,
                ),
              ),
              const Divider(),
              Tooltip(
                message: 'NexScholars · Operations Lead',
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.primaryContainer,
                    child: Text(
                      'NS',
                      style: TextStyle(
                        color: theme.colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  title: compact ? null : const Text('NexScholars'),
                  subtitle: compact ? null : const Text('Operations Lead'),
                  dense: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: compact ? 44.0 : 188.0,
      height: 44.0,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.radius),
      ),
      child: Image.asset(
        'assets/images/logo.png',
        fit: BoxFit.cover,
        alignment: Alignment.centerLeft,
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.item,
    required this.compact,
    required this.selected,
    required this.onTap,
  });

  final _NavigationItem item;
  final bool compact;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: item.label,
      waitDuration: const Duration(milliseconds: 500),
      child: Material(
        color: selected ? AppColors.navySelected : AppColors.transparent,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        child: ListTile(
          contentPadding: compact
              ? const EdgeInsets.symmetric(horizontal: AppSizes.md)
              : null,
          leading: Icon(
            item.icon,
            color: selected ? AppColors.white : AppColors.gray600,
          ),
          title: compact
              ? null
              : Text(
                  item.label,
                  style: TextStyle(
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                    color: selected ? AppColors.white : AppColors.gray700,
                  ),
                ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radius),
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}

class _NavigationItem {
  const _NavigationItem(this.label, this.route, this.icon);

  final String label;
  final String route;
  final IconData icon;
}

const _items = [
  _NavigationItem('Dashboard', AppRoutes.dashboard, Icons.dashboard_outlined),
  _NavigationItem(
    'Institutions',
    AppRoutes.institutions,
    Icons.account_balance_outlined,
  ),
  _NavigationItem(
    'Subscriptions',
    AppRoutes.subscriptions,
    Icons.workspace_premium_outlined,
  ),
  _NavigationItem('Alerts', AppRoutes.alerts, Icons.warning_amber_outlined),
  _NavigationItem(
    'Notifications',
    AppRoutes.notifications,
    Icons.notifications_outlined,
  ),
  _NavigationItem('Settings', AppRoutes.settings, Icons.settings_outlined),
];
