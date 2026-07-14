import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/subscription_detail_model.dart';

part 'subscription_detail_state.freezed.dart';

@freezed
abstract class SubscriptionDetailState with _$SubscriptionDetailState {
  const factory SubscriptionDetailState({
    @Default(false) bool loading,
    String? error,
    SubscriptionDetailModel? data,
    @Default('Overview') String selectedTab,
    @Default('') String searchQuery,
    @Default('All') String filter,
    @Default(1) int page,
    @Default(10) int pageSize,
    @Default('date') String sortBy,
    @Default(true) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _SubscriptionDetailState;
}
