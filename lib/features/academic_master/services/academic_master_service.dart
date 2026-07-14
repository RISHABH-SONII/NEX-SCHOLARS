import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/academic_master_model.dart';

final academicMasterServiceProvider = Provider<AcademicMasterService>(
  (ref) => MockAcademicMasterService(),
);

abstract class AcademicMasterService {
  Future<AcademicMasterBundleModel> getAcademicMaster();
}

class MockAcademicMasterService implements AcademicMasterService {
  @override
  Future<AcademicMasterBundleModel> getAcademicMaster() async {
    await Future.delayed(const Duration(milliseconds: 720));
    final subjectsText = await rootBundle.loadString(
      'assets/mock/academic_master/subjects.json',
    );
    final topicsText = await rootBundle.loadString(
      'assets/mock/academic_master/topics.json',
    );
    final conceptsText = await rootBundle.loadString(
      'assets/mock/academic_master/concepts.json',
    );
    return AcademicMasterBundleModel(
      subjects: (jsonDecode(subjectsText) as List<dynamic>)
          .map((item) => SubjectModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      topics: (jsonDecode(topicsText) as List<dynamic>)
          .map((item) => TopicModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      concepts: (jsonDecode(conceptsText) as List<dynamic>)
          .map((item) => ConceptModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}
