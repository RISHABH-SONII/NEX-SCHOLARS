import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/subscription_model.dart';

part 'subscriptions_list_state.freezed.dart';

@freezed
abstract class SubscriptionsListState with _$SubscriptionsListState {
  const factory SubscriptionsListState({
    @Default(false) bool loading,
    String? error,
    @Default(<SubscriptionModel>[]) List<SubscriptionModel> data,
    @Default('') String searchQuery,
    @Default('All') String statusFilter,
    @Default('All') String scopeTypeFilter,
    @Default('All') String examTypeFilter,
    @Default('All') String gradeFilter,
    @Default(1) int page,
    @Default(6) int pageSize,
    @Default('institution') String sortBy,
    @Default(false) bool sortDescending,
    @Default(<String>[]) List<String> selectedItems,
  }) = _SubscriptionsListState;
}
