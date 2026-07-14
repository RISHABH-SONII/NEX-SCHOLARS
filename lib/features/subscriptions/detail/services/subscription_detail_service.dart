import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/subscription_detail_model.dart';

final subscriptionDetailServiceProvider = Provider<SubscriptionDetailService>((
  ref,
) {
  return MockSubscriptionDetailService();
});

abstract class SubscriptionDetailService {
  Future<SubscriptionDetailModel?> getSubscriptionById(String id);
}

class MockSubscriptionDetailService implements SubscriptionDetailService {
  @override
  Future<SubscriptionDetailModel?> getSubscriptionById(String id) async {
    await Future.delayed(const Duration(milliseconds: 650));

    final jsonText = await rootBundle.loadString(
      'assets/mock/subscriptions/subscription_details.json',
    );
    final list = jsonDecode(jsonText) as List<dynamic>;
    final items = list
        .map(
          (item) =>
              SubscriptionDetailModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();

    return items.where((item) => item.overview.id == id).firstOrNull;
  }
}
