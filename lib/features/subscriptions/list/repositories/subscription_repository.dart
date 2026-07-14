import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_model.dart';
import '../services/subscription_service.dart';

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  return SubscriptionRepository(ref.watch(subscriptionServiceProvider));
});

class SubscriptionRepository {
  const SubscriptionRepository(this._service);

  final SubscriptionService _service;

  Future<List<SubscriptionModel>> loadSubscriptions() async {
    try {
      return await _service.getSubscriptions();
    } catch (_) {
      throw const SubscriptionRepositoryException(
        'Subscriptions could not be loaded.',
      );
    }
  }

  Future<SubscriptionModel> loadSubscription(String id) async {
    return getSubscriptionById(id);
  }

  Future<SubscriptionModel> getSubscriptionById(String id) async {
    try {
      final subscription = await _service.getSubscriptionById(id);
      if (subscription == null) {
        throw const SubscriptionRepositoryException(
          'Subscription was not found.',
        );
      }
      return subscription;
    } on SubscriptionRepositoryException {
      rethrow;
    } catch (_) {
      throw const SubscriptionRepositoryException(
        'Subscription details could not be loaded.',
      );
    }
  }

  Future<SubscriptionModel> createSubscription(
    SubscriptionModel subscription,
  ) async {
    try {
      final items = await _service.getSubscriptions();
      _validate(subscription, items);
      return await _service.createSubscription(subscription);
    } on SubscriptionRepositoryException {
      rethrow;
    } catch (_) {
      throw const SubscriptionRepositoryException(
        'Subscription could not be created.',
      );
    }
  }

  Future<SubscriptionModel> updateSubscription(
    SubscriptionModel subscription,
  ) async {
    try {
      final items = await _service.getSubscriptions();
      _validate(subscription, items);
      return await _service.updateSubscription(subscription);
    } on SubscriptionRepositoryException {
      rethrow;
    } catch (_) {
      throw const SubscriptionRepositoryException(
        'Subscription could not be updated.',
      );
    }
  }

  Future<SubscriptionModel> softDeleteSubscription(String id) async {
    try {
      return await _service.softDeleteSubscription(id);
    } catch (_) {
      throw const SubscriptionRepositoryException(
        'Subscription could not be deleted.',
      );
    }
  }

  bool canCreateTest(SubscriptionModel subscription) {
    return subscription.currentWeekTestCount < subscription.weeklyTestLimit &&
        subscription.currentMonthTestCount < subscription.monthlyTestLimit &&
        subscription.currentYearTestCount < subscription.yearlyTestLimit;
  }

  void _validate(
    SubscriptionModel subscription,
    List<SubscriptionModel> existing,
  ) {
    if (subscription.studentLimit < 1) {
      throw const SubscriptionRepositoryException(
        'Student limit must be at least 1.',
      );
    }
    if (subscription.weeklyTestLimit < 0) {
      throw const SubscriptionRepositoryException(
        'Weekly test limit cannot be negative.',
      );
    }
    if (subscription.monthlyTestLimit < subscription.weeklyTestLimit) {
      throw const SubscriptionRepositoryException(
        'Monthly test limit must be greater than or equal to weekly limit.',
      );
    }
    if (subscription.yearlyTestLimit < subscription.monthlyTestLimit) {
      throw const SubscriptionRepositoryException(
        'Yearly test limit must be greater than or equal to monthly limit.',
      );
    }
    final validFrom = DateTime.tryParse(subscription.startDate);
    final validTo = DateTime.tryParse(subscription.expiryDate);
    if (validFrom == null || validTo == null || validFrom.isAfter(validTo)) {
      throw const SubscriptionRepositoryException(
        'Valid dates must be provided in a valid range.',
      );
    }

    final overlaps = existing.any((item) {
      if (item.id == subscription.id || item.status != 'ACTIVE') return false;
      if (item.scopeType != subscription.scopeType ||
          item.scopeEntityId != subscription.scopeEntityId ||
          item.examType != subscription.examType ||
          item.grade != subscription.grade ||
          (item.subject ?? '') != (subscription.subject ?? '')) {
        return false;
      }
      final itemFrom = DateTime.tryParse(item.startDate);
      final itemTo = DateTime.tryParse(item.expiryDate);
      if (itemFrom == null || itemTo == null) return false;
      return !validTo.isBefore(itemFrom) && !validFrom.isAfter(itemTo);
    });

    if (subscription.status == 'ACTIVE' && overlaps) {
      throw const SubscriptionRepositoryException(
        'An active subscription already exists for this scope and academic access in the selected date range.',
      );
    }
  }
}

class SubscriptionRepositoryException implements Exception {
  const SubscriptionRepositoryException(this.message);

  final String message;
}
