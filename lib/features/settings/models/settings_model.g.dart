// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SettingsModelImpl _$$SettingsModelImplFromJson(Map<String, dynamic> json) =>
    _$SettingsModelImpl(
      compactTables: json['compactTables'] as bool,
      denseNavigation: json['denseNavigation'] as bool,
      emailNotifications: json['emailNotifications'] as bool,
      alertDigest: json['alertDigest'] as bool,
      dashboardAnimations: json['dashboardAnimations'] as bool,
      themeMode: json['themeMode'] as String,
      timezone: json['timezone'] as String,
      profileName: json['profileName'] as String,
      profileEmail: json['profileEmail'] as String,
    );

Map<String, dynamic> _$$SettingsModelImplToJson(_$SettingsModelImpl instance) =>
    <String, dynamic>{
      'compactTables': instance.compactTables,
      'denseNavigation': instance.denseNavigation,
      'emailNotifications': instance.emailNotifications,
      'alertDigest': instance.alertDigest,
      'dashboardAnimations': instance.dashboardAnimations,
      'themeMode': instance.themeMode,
      'timezone': instance.timezone,
      'profileName': instance.profileName,
      'profileEmail': instance.profileEmail,
    };
