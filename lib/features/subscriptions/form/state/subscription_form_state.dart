import 'package:freezed_annotation/freezed_annotation.dart';

import '../../list/models/subscription_model.dart';

part 'subscription_form_state.freezed.dart';

@freezed
abstract class SubscriptionFormState with _$SubscriptionFormState {
  const factory SubscriptionFormState({
    @Default(false) bool loading,
    @Default(false) bool saving,
    @Default(false) bool saved,
    @Default(false) bool editMode,
    String? error,
    required SubscriptionModel draft,
  }) = _SubscriptionFormState;
}
