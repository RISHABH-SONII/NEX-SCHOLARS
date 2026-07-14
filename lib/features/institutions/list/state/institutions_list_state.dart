import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/institution_model.dart';

part 'institutions_list_state.freezed.dart';

@freezed
abstract class InstitutionsListState with _$InstitutionsListState {
  const factory InstitutionsListState({
    @Default(false) bool loading,
    String? error,
    @Default(<InstitutionModel>[]) List<InstitutionModel> data,
    @Default('') String searchQuery,
    @Default('All') String statusFilter,
    @Default('All') String subscriptionFilter,
    @Default(1) int page,
    @Default(6) int pageSize,
    @Default('name') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _InstitutionsListState;
}
