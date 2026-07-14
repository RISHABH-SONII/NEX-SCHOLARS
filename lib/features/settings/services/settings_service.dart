import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/settings_model.dart';

final settingsServiceProvider = Provider<SettingsService>(
  (ref) => MockSettingsService(),
);

abstract class SettingsService {
  Future<SettingsModel> getSettings();
  Future<SettingsModel> saveSettings(SettingsModel settings);
}

class MockSettingsService implements SettingsService {
  @override
  Future<SettingsModel> getSettings() async {
    await Future.delayed(const Duration(milliseconds: 520));
    return const SettingsModel(
      compactTables: false,
      denseNavigation: false,
      emailNotifications: true,
      alertDigest: true,
      dashboardAnimations: true,
      themeMode: 'System',
      timezone: 'Asia/Kolkata',
      profileName: 'NexScholars',
      profileEmail: 'admin@nexscholars.com',
    );
  }

  @override
  Future<SettingsModel> saveSettings(SettingsModel settings) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return settings;
  }
}
