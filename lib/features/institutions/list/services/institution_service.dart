import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/institution_model.dart';

final institutionServiceProvider = Provider<InstitutionService>((ref) {
  return MockInstitutionService();
});

abstract class InstitutionService {
  Future<List<InstitutionModel>> getInstitutions();
  Future<InstitutionModel?> getInstitutionById(String id);
}

class MockInstitutionService implements InstitutionService {
  @override
  Future<List<InstitutionModel>> getInstitutions() async {
    await Future.delayed(const Duration(milliseconds: 800));
    final jsonText = await rootBundle.loadString(
      'assets/mock/institutions/institutions.json',
    );
    final list = jsonDecode(jsonText) as List<dynamic>;
    return list
        .map((item) => InstitutionModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<InstitutionModel?> getInstitutionById(String id) async {
    final institutions = await getInstitutions();
    return institutions
        .where((institution) => institution.id == id)
        .firstOrNull;
  }
}
