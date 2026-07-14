import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_detail_model.dart';
import '../services/subscription_detail_service.dart';

final subscriptionDetailRepositoryProvider =
    Provider<SubscriptionDetailRepository>((ref) {
      return SubscriptionDetailRepository(
        ref.watch(subscriptionDetailServiceProvider),
      );
    });

class SubscriptionDetailRepository {
  const SubscriptionDetailRepository(this._service);

  final SubscriptionDetailService _service;

  Future<SubscriptionDetailModel> getSubscriptionById(String id) async {
    if (id.trim().isEmpty) {
      throw const SubscriptionDetailRepositoryException(
        'Subscription ID is invalid.',
      );
    }

    try {
      final subscription = await _service.getSubscriptionById(id);
      if (subscription == null) {
        throw const SubscriptionDetailRepositoryException(
          'Subscription was not found.',
        );
      }
      return subscription;
    } on SubscriptionDetailRepositoryException {
      rethrow;
    } catch (_) {
      throw const SubscriptionDetailRepositoryException(
        'Subscription details could not be loaded.',
      );
    }
  }
}

class SubscriptionDetailRepositoryException implements Exception {
  const SubscriptionDetailRepositoryException(this.message);

  final String message;
}
