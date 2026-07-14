import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../shared/widgets/section_header.dart';
import '../controller/settings_controller.dart';
import '../models/settings_model.dart';

class SettingsSections extends ConsumerWidget {
  const SettingsSections({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(settingsControllerProvider).data!;
    final controller = ref.read(settingsControllerProvider.notifier);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _SettingsCard(
            title: 'Theme & UI',
            children: [
              _ThemeModeMenu(data: data, onChanged: controller.update),
              _ToggleTile(
                title: 'Compact tables',
                value: data.compactTables,
                onChanged: (value) =>
                    controller.update(data.copyWith(compactTables: value)),
              ),
              _ToggleTile(
                title: 'Dense navigation',
                value: data.denseNavigation,
                onChanged: (value) =>
                    controller.update(data.copyWith(denseNavigation: value)),
              ),
              _ToggleTile(
                title: 'Dashboard animations',
                value: data.dashboardAnimations,
                onChanged: (value) => controller.update(
                  data.copyWith(dashboardAnimations: value),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSizes.lg),
        Expanded(
          child: _SettingsCard(
            title: 'Notifications',
            children: [
              _ToggleTile(
                title: 'Email notifications',
                value: data.emailNotifications,
                onChanged: (value) =>
                    controller.update(data.copyWith(emailNotifications: value)),
              ),
              _ToggleTile(
                title: 'Daily alert digest',
                value: data.alertDigest,
                onChanged: (value) =>
                    controller.update(data.copyWith(alertDigest: value)),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSizes.lg),
        Expanded(
          child: _SettingsCard(
            title: 'Profile & Preferences',
            children: [
              _InfoLine('Name', data.profileName),
              _InfoLine('Email', data.profileEmail),
              _InfoLine('Timezone', data.timezone),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.person_outline),
                label: const Text('Edit Profile'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: title),
            const SizedBox(height: AppSizes.md),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ThemeModeMenu extends StatelessWidget {
  const _ThemeModeMenu({required this.data, required this.onChanged});

  final SettingsModel data;
  final ValueChanged<SettingsModel> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      label: const Text('Theme mode'),
      initialSelection: data.themeMode,
      onSelected: (value) {
        if (value != null) onChanged(data.copyWith(themeMode: value));
      },
      dropdownMenuEntries: const [
        DropdownMenuEntry(value: 'System', label: 'System'),
        DropdownMenuEntry(value: 'Light', label: 'Light'),
        DropdownMenuEntry(value: 'Dark', label: 'Dark'),
      ],
    );
  }
}

class _ToggleTile extends StatelessWidget {
  const _ToggleTile({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      value: value,
      onChanged: onChanged,
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: AppSizes.xs),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}
