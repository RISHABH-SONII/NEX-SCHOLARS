import 'package:flutter/material.dart';

class BreadcrumbBar extends StatelessWidget {
  const BreadcrumbBar({super.key, required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    final parts = location.split('/').where((part) => part.isNotEmpty).toList();
    final labels = <String>['Dashboard'];
    if (parts.isNotEmpty && parts.first != 'dashboard') {
      labels.add(_labelFor(parts.first));
    }
    if (parts.length > 1) {
      labels.add(switch (parts.first) {
        'institutions' => 'Institution Detail',
        'subscriptions' => 'Subscription Detail',
        _ => _labelFor(parts.last),
      });
    }
    final label = labels.join(' > ');

    return Row(
      children: [
        Icon(
          Icons.home_outlined,
          size: 18,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Text(label, style: Theme.of(context).textTheme.labelLarge),
      ],
    );
  }

  String _labelFor(String part) {
    final value = part.replaceAll('-', ' ');
    return value[0].toUpperCase() + value.substring(1);
  }
}
