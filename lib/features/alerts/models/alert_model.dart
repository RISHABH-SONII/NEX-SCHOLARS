import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert_model.freezed.dart';
part 'alert_model.g.dart';

@freezed
abstract class AlertModel with _$AlertModel {
  const factory AlertModel({
    required String id,
    required String title,
    required String institution,
    required String severity,
    required String status,
    required String category,
    required String timestamp,
    required String description,
    required List<String> timeline,
  }) = _AlertModel;

  factory AlertModel.fromJson(Map<String, dynamic> json) =>
      _$AlertModelFromJson(json);
}
