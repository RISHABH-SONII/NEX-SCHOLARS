import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/subscription_detail_repository.dart';
import '../state/subscription_detail_state.dart';

final subscriptionDetailControllerProvider =
    NotifierProvider.family<
      SubscriptionDetailController,
      SubscriptionDetailState,
      String
    >(SubscriptionDetailController.new);

class SubscriptionDetailController extends FamilyNotifier<SubscriptionDetailState, String> {
  @override
  SubscriptionDetailState build(String arg) {
    Future.microtask(() => load(arg));
    return const SubscriptionDetailState(loading: true);
  }

  Future<void> load(String id) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ref
          .read(subscriptionDetailRepositoryProvider)
          .getSubscriptionById(id)
          .timeout(const Duration(seconds: 5));
      state = state.copyWith(loading: false, data: data);
    } on SubscriptionDetailRepositoryException catch (error) {
      state = state.copyWith(loading: false, error: error.message);
    } on TimeoutException {
      state = state.copyWith(
        loading: false,
        error: 'Subscription details timed out. Please retry.',
      );
    } catch (_) {
      state = state.copyWith(
        loading: false,
        error: 'Unexpected subscription detail error.',
      );
    }
  }

  void selectTab(String tab) => state = state.copyWith(selectedTab: tab);
}
