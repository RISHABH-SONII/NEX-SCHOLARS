// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AlertModelImpl _$$AlertModelImplFromJson(Map<String, dynamic> json) =>
    _$AlertModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      institution: json['institution'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
      category: json['category'] as String,
      timestamp: json['timestamp'] as String,
      description: json['description'] as String,
      timeline:
          (json['timeline'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$AlertModelImplToJson(_$AlertModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'institution': instance.institution,
      'severity': instance.severity,
      'status': instance.status,
      'category': instance.category,
      'timestamp': instance.timestamp,
      'description': instance.description,
      'timeline': instance.timeline,
    };
