import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/institution_detail_model.dart';
import '../services/institution_detail_service.dart';

final institutionDetailRepositoryProvider =
    Provider<InstitutionDetailRepository>((ref) {
      return InstitutionDetailRepository(
        ref.watch(institutionDetailServiceProvider),
      );
    });

class InstitutionDetailRepository {
  const InstitutionDetailRepository(this._service);

  final InstitutionDetailService _service;

  Future<InstitutionDetailModel> getInstitutionById(String id) async {
    if (id.trim().isEmpty) {
      throw const InstitutionDetailRepositoryException(
        'Institution ID is invalid.',
      );
    }

    try {
      final institution = await _service.getInstitutionById(id);
      if (institution == null) {
        throw const InstitutionDetailRepositoryException(
          'Institution was not found.',
        );
      }
      return institution;
    } on InstitutionDetailRepositoryException {
      rethrow;
    } catch (_) {
      throw const InstitutionDetailRepositoryException(
        'Institution details could not be loaded.',
      );
    }
  }
}

class InstitutionDetailRepositoryException implements Exception {
  const InstitutionDetailRepositoryException(this.message);

  final String message;
}
