import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/exam_config_model.dart';

final examConfigServiceProvider = Provider<ExamConfigService>(
  (ref) => MockExamConfigService(),
);

abstract class ExamConfigService {
  Future<ExamConfigBundleModel> getConfiguration();
  Future<String> publishVersion(String currentVersion);
}

class MockExamConfigService implements ExamConfigService {
  @override
  Future<ExamConfigBundleModel> getConfiguration() async {
    await Future.delayed(const Duration(milliseconds: 760));
    final rulesText = await rootBundle.loadString(
      'assets/mock/exam_config/exam_rules.json',
    );
    final uiText = await rootBundle.loadString(
      'assets/mock/exam_config/ui_configs.json',
    );
    final behaviorText = await rootBundle.loadString(
      'assets/mock/exam_config/behavior_configs.json',
    );

    return ExamConfigBundleModel(
      rules: (jsonDecode(rulesText) as List<dynamic>)
          .map((item) => ExamRuleModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      uiConfigs: (jsonDecode(uiText) as List<dynamic>)
          .map((item) => UiConfigModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      behaviorConfigs: (jsonDecode(behaviorText) as List<dynamic>)
          .map(
            (item) =>
                BehaviorConfigModel.fromJson(item as Map<String, dynamic>),
          )
          .toList(),
    );
  }

  @override
  Future<String> publishVersion(String currentVersion) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return currentVersion.replaceAll('draft', 'published');
  }
}
