import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app.dart';
import '../widgets/common.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  late final Map<String, TextEditingController> controllers;

  @override
  void initState() {
    super.initState();
    controllers = {
      for (final entry in widget.controller.player!.budgets.entries)
        entry.key: TextEditingController(text: entry.value == 0 ? '0' : entry.value.toStringAsFixed(0)),
    };
  }

  @override
  void dispose() {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final player = widget.controller.player!;
    final total = player.budgets.values.fold<double>(0, (sum, value) => sum + value);
    final remaining = player.monthlyIncome - total;
    return ListView(
      padding: const EdgeInsets.only(bottom: 30),
      children: [
        SectionTitle('Monthly budget', subtitle: 'All fields begin at 0. Set limits before ending the month.'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Unallocated', style: TextStyle(fontWeight: FontWeight.w700)), Text(ringgit(remaining), style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900, color: remaining < 0 ? Theme.of(context).colorScheme.error : Theme.of(context).colorScheme.primary))])),
                Text('of ${ringgit(player.monthlyIncome)}'),
              ]),
            ),
          ),
        ),
        ...player.budgets.keys.map((category) => Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                controller: controllers[category],
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))],
                decoration: InputDecoration(labelText: category, prefixText: 'RM ', suffixIcon: const Icon(Icons.edit_rounded)),
                onChanged: (value) => widget.controller.updateBudget(category, double.tryParse(value) ?? 0),
                onTap: () {
                  if (controllers[category]!.text == '0') controllers[category]!.selection = const TextSelection(baseOffset: 0, extentOffset: 1);
                },
              ),
            )),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Text('Actual spending varies by ±12–16% at month end, and a random life event may add another cost.', style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}
