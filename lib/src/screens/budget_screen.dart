import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    return ListView(
      padding: const EdgeInsets.only(bottom: 30),
      children: [
        const SectionTitle('Monthly spending',
            subtitle: 'Shop purchases appear here automatically. Month-end costs appear in spending history.'),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              ListTile(
                title: const Text('Spent so far'),
                trailing: Text(ringgit(player.purchaseTotal)),
              ),
              ListTile(
                title: const Text('Monthly income less spending so far'),
                trailing: Text(ringgit(player.monthlyIncome - player.purchaseTotal)),
              ),
            ],
          ),
        ),
        for (final type in ProductType.values)
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24),
            title: Text(type.label),
            trailing: Text(ringgit(player.purchaseSpending[type.label] ?? 0)),
          ),
      ],
    );
  }
}
