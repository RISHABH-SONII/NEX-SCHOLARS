import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/exam_config_model.dart';
import '../services/exam_config_service.dart';

final examConfigRepositoryProvider = Provider<ExamConfigRepository>((ref) {
  return ExamConfigRepository(ref.watch(examConfigServiceProvider));
});

class ExamConfigRepository {
  const ExamConfigRepository(this._service);

  final ExamConfigService _service;

  Future<ExamConfigBundleModel> loadConfiguration() async {
    try {
      return await _service.getConfiguration();
    } catch (_) {
      throw const ExamConfigRepositoryException(
        'Exam configuration could not be loaded.',
      );
    }
  }

  Future<String> publishVersion(String version) =>
      _service.publishVersion(version);
}

class ExamConfigRepositoryException implements Exception {
  const ExamConfigRepositoryException(this.message);
  final String message;
}
