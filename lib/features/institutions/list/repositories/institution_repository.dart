import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/institution_model.dart';
import '../services/institution_service.dart';

final institutionRepositoryProvider = Provider<InstitutionRepository>((ref) {
  return InstitutionRepository(ref.watch(institutionServiceProvider));
});

class InstitutionRepository {
  const InstitutionRepository(this._service);

  final InstitutionService _service;

  Future<List<InstitutionModel>> loadInstitutions() async {
    try {
      return await _service.getInstitutions();
    } catch (_) {
      throw const InstitutionRepositoryException(
        'Institutions could not be loaded.',
      );
    }
  }

  Future<InstitutionModel> loadInstitution(String id) async {
    return getInstitutionById(id);
  }

  Future<InstitutionModel> getInstitutionById(String id) async {
    try {
      final institution = await _service.getInstitutionById(id);
      if (institution == null) {
        throw const InstitutionRepositoryException(
          'Institution was not found.',
        );
      }
      return institution;
    } on InstitutionRepositoryException {
      rethrow;
    } catch (_) {
      throw const InstitutionRepositoryException(
        'Institution details could not be loaded.',
      );
    }
  }
}

class InstitutionRepositoryException implements Exception {
  const InstitutionRepositoryException(this.message);

  final String message;
}
