import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/settings_model.dart';
import '../repositories/settings_repository.dart';
import '../state/settings_state.dart';

final settingsControllerProvider =
    NotifierProvider<SettingsController, SettingsState>(SettingsController.new);

class SettingsController extends Notifier<SettingsState> {
  @override
  SettingsState build() {
    Future.microtask(load);
    return const SettingsState(loading: true);
  }

  Future<void> load() async {
    state = state.copyWith(loading: true, error: null, saved: false);
    try {
      final data = await ref.read(settingsRepositoryProvider).loadSettings();
      state = state.copyWith(loading: false, data: data);
    } on SettingsRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected settings error.',
      );
    }
  }

  void update(SettingsModel data) {
    state = state.copyWith(data: data, saved: false);
  }

  Future<void> save() async {
    final data = state.data;
    if (data == null) return;
    state = state.copyWith(loading: true, error: null, saved: false);
    try {
      final saved = await ref
          .read(settingsRepositoryProvider)
          .saveSettings(data);
      state = state.copyWith(loading: false, data: saved, saved: true);
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Settings could not be saved.',
      );
    }
  }
}
