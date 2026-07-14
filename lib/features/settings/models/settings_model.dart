import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_model.freezed.dart';
part 'settings_model.g.dart';

@freezed
abstract class SettingsModel with _$SettingsModel {
  const factory SettingsModel({
    required bool compactTables,
    required bool denseNavigation,
    required bool emailNotifications,
    required bool alertDigest,
    required bool dashboardAnimations,
    required String themeMode,
    required String timezone,
    required String profileName,
    required String profileEmail,
  }) = _SettingsModel;

  factory SettingsModel.fromJson(Map<String, dynamic> json) =>
      _$SettingsModelFromJson(json);
}
