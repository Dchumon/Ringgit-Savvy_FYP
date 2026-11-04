import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final months = controller.spendingHistory;
    return Scaffold(
      appBar: AppBar(title: const Text('Spending history')),
      body: months.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  controller.historyError ??
                      'No completed months yet. End a month to see your spending here.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: months.length,
              itemBuilder: (context, index) => _MonthCard(month: months[index]),
            ),
    );
  }
}

class _MonthCard extends StatelessWidget {
  const _MonthCard({required this.month});
  final SpendingMonth month;

  @override
  Widget build(BuildContext context) {
    final entries = month.expenses.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final maxExpense = entries.isEmpty ? 1.0 : entries.first.value;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text('Month ${month.month}',
            style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: Text('Spent ${ringgit(month.totalSpent)} · Score ${month.score}/100'),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
        children: [
          const Divider(),
          _AmountRow('Income', month.income),
          _AmountRow('Net for the month', month.balanceChange),
          if (!month.fullBreakdown)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'This older record has category spending only; event and asset costs were not saved separately.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Expenditures',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 10),
          ...entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(children: [
                  Row(children: [
                    Expanded(child: Text(entry.key)),
                    Text(ringgit(entry.value),
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                  ]),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: maxExpense == 0 ? 0 : entry.value / maxExpense,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ]),
              )),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Event: ${month.eventTitle}',
                style: Theme.of(context).textTheme.bodySmall),
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow(this.label, this.amount);
  final String label;
  final double amount;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(children: [
          Expanded(child: Text(label)),
          Text(ringgit(amount),
              style: const TextStyle(fontWeight: FontWeight.w700)),
        ]),
      );
}
