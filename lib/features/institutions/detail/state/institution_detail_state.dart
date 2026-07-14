import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/institution_detail_model.dart';

part 'institution_detail_state.freezed.dart';

@freezed
abstract class InstitutionDetailState with _$InstitutionDetailState {
  const factory InstitutionDetailState({
    @Default(false) bool loading,
    String? error,
    InstitutionDetailModel? data,
    @Default('Overview') String selectedTab,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('timestamp') String sortBy,
    @Default(true) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _InstitutionDetailState;
}
