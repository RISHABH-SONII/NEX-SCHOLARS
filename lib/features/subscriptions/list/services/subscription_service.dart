import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_model.dart';

final subscriptionServiceProvider = Provider<SubscriptionService>((ref) {
  return MockSubscriptionService();
});

abstract class SubscriptionService {
  Future<List<SubscriptionModel>> getSubscriptions();
  Future<SubscriptionModel?> getSubscriptionById(String id);
  Future<SubscriptionModel> createSubscription(SubscriptionModel subscription);
  Future<SubscriptionModel> updateSubscription(SubscriptionModel subscription);
  Future<SubscriptionModel> softDeleteSubscription(String id);
}

class MockSubscriptionService implements SubscriptionService {
  static List<SubscriptionModel>? _cache;

  @override
  Future<List<SubscriptionModel>> getSubscriptions() async {
    await Future.delayed(const Duration(milliseconds: 760));
    if (_cache != null) return List<SubscriptionModel>.from(_cache!);

    final jsonText = await rootBundle.loadString(
      'assets/mock/subscriptions/subscriptions.json',
    );
    final items = jsonDecode(jsonText) as List<dynamic>;
    _cache = items
        .map((item) => SubscriptionModel.fromJson(item as Map<String, dynamic>))
        .toList();
    return List<SubscriptionModel>.from(_cache!);
  }

  @override
  Future<SubscriptionModel?> getSubscriptionById(String id) async {
    final items = await getSubscriptions();
    return items.where((item) => item.id == id).firstOrNull;
  }

  @override
  Future<SubscriptionModel> createSubscription(
    SubscriptionModel subscription,
  ) async {
    await Future.delayed(const Duration(milliseconds: 720));
    final items = await getSubscriptions();
    final created = subscription.copyWith(
      id: 'sub_${DateTime.now().millisecondsSinceEpoch}',
      currentStudentCount: 0,
      currentWeekTestCount: 0,
      currentMonthTestCount: 0,
      currentYearTestCount: 0,
    );
    _cache = [created, ...items];
    return created;
  }

  @override
  Future<SubscriptionModel> updateSubscription(
    SubscriptionModel subscription,
  ) async {
    await Future.delayed(const Duration(milliseconds: 640));
    final items = await getSubscriptions();
    _cache = [
      for (final item in items)
        if (item.id == subscription.id) subscription else item,
    ];
    return subscription;
  }

  @override
  Future<SubscriptionModel> softDeleteSubscription(String id) async {
    await Future.delayed(const Duration(milliseconds: 520));
    final existing = await getSubscriptionById(id);
    if (existing == null) {
      throw StateError('Subscription was not found.');
    }
    final updated = existing.copyWith(status: 'INACTIVE');
    return updateSubscription(updated);
  }
}
