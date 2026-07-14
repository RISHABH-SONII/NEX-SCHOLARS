import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/settings_model.dart';

part 'settings_state.freezed.dart';

@freezed
abstract class SettingsState with _$SettingsState {
  const factory SettingsState({
    @Default(false) bool loading,
    String? error,
    SettingsModel? data,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('section') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
    @Default(false) bool saved,
  }) = _SettingsState;
}
