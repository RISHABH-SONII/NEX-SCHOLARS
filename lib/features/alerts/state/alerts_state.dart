import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/alert_model.dart';

part 'alerts_state.freezed.dart';

@freezed
abstract class AlertsState with _$AlertsState {
  const factory AlertsState({
    @Default(false) bool loading,
    String? error,
    @Default(<AlertModel>[]) List<AlertModel> data,
    AlertModel? selectedAlert,
    @Default('') String searchQuery,
    @Default('All') String severityFilter,
    @Default('All') String statusFilter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('timestamp') String sortBy,
    @Default(true) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _AlertsState;
}
