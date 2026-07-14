import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/settings_model.dart';
import '../services/settings_service.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(settingsServiceProvider));
});

class SettingsRepository {
  const SettingsRepository(this._service);

  final SettingsService _service;

  Future<SettingsModel> loadSettings() async {
    try {
      return await _service.getSettings();
    } catch (_) {
      throw const SettingsRepositoryException('Settings could not be loaded.');
    }
  }

  Future<SettingsModel> saveSettings(SettingsModel settings) {
    return _service.saveSettings(settings);
  }
}

class SettingsRepositoryException implements Exception {
  const SettingsRepositoryException(this.message);
  final String message;
}
