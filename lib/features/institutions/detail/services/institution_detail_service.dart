import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/institution_detail_model.dart';

final institutionDetailServiceProvider = Provider<InstitutionDetailService>((
  ref,
) {
  return MockInstitutionDetailService();
});

abstract class InstitutionDetailService {
  Future<InstitutionDetailModel?> getInstitutionById(String id);
}

class MockInstitutionDetailService implements InstitutionDetailService {
  @override
  Future<InstitutionDetailModel?> getInstitutionById(String id) async {
    await Future.delayed(const Duration(milliseconds: 650));

    final jsonText = await rootBundle.loadString(
      'assets/mock/institutions/institution_details.json',
    );
    final list = jsonDecode(jsonText) as List<dynamic>;
    final items = list
        .map(
          (item) =>
              InstitutionDetailModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    return items.where((item) => item.overview.id == id).firstOrNull;
  }
}
