import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/academic_master_model.dart';
import '../services/academic_master_service.dart';

final academicMasterRepositoryProvider = Provider<AcademicMasterRepository>((
  ref,
) {
  return AcademicMasterRepository(ref.watch(academicMasterServiceProvider));
});

class AcademicMasterRepository {
  const AcademicMasterRepository(this._service);

  final AcademicMasterService _service;

  Future<AcademicMasterBundleModel> loadAcademicMaster() async {
    try {
      return await _service.getAcademicMaster();
    } catch (_) {
      throw const AcademicMasterRepositoryException(
        'Academic master data could not be loaded.',
      );
    }
  }
}

class AcademicMasterRepositoryException implements Exception {
  const AcademicMasterRepositoryException(this.message);
  final String message;
}
