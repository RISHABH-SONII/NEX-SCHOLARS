import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/dashboard_metrics_model.dart';

part 'dashboard_state.freezed.dart';

@freezed
abstract class DashboardState with _$DashboardState {
  const factory DashboardState({
    @Default(false) bool loading,
    String? error,
    DashboardMetricsModel? data,
    @Default('') String searchQuery,
    @Default('All') String selectedFilter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('updatedAt') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _DashboardState;
}
