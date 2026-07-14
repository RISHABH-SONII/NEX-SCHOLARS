// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'academic_master_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubjectModelImpl _$$SubjectModelImplFromJson(Map<String, dynamic> json) =>
    _$SubjectModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      domain: json['domain'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$SubjectModelImplToJson(_$SubjectModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'domain': instance.domain,
      'status': instance.status,
    };

_$TopicModelImpl _$$TopicModelImplFromJson(Map<String, dynamic> json) =>
    _$TopicModelImpl(
      id: json['id'] as String,
      subjectId: json['subjectId'] as String,
      name: json['name'] as String,
      weightage: (json['weightage'] as num).toInt(),
      status: json['status'] as String,
    );

Map<String, dynamic> _$$TopicModelImplToJson(_$TopicModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'subjectId': instance.subjectId,
      'name': instance.name,
      'weightage': instance.weightage,
      'status': instance.status,
    };

_$ConceptModelImpl _$$ConceptModelImplFromJson(Map<String, dynamic> json) =>
    _$ConceptModelImpl(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      name: json['name'] as String,
      difficulty: json['difficulty'] as String,
      questionCount: (json['questionCount'] as num).toInt(),
    );

Map<String, dynamic> _$$ConceptModelImplToJson(_$ConceptModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'name': instance.name,
      'difficulty': instance.difficulty,
      'questionCount': instance.questionCount,
    };

_$AcademicMasterBundleModelImpl _$$AcademicMasterBundleModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AcademicMasterBundleModelImpl(
      subjects: (json['subjects'] as List<dynamic>)
          .map((e) => SubjectModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      topics: (json['topics'] as List<dynamic>)
          .map((e) => TopicModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      concepts: (json['concepts'] as List<dynamic>)
          .map((e) => ConceptModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$AcademicMasterBundleModelImplToJson(
        _$AcademicMasterBundleModelImpl instance) =>
    <String, dynamic>{
      'subjects': instance.subjects,
      'topics': instance.topics,
      'concepts': instance.concepts,
    };
