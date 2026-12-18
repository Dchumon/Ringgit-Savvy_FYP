import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import '../glossary.dart';
import '../screens/glossary_screen.dart';
import 'common.dart';
import 'month_recap.dart';

/// Previous months are newest first, excluding this result.
List<String> monthlyInsights(AppLocalizations s, PlayerState player,
    MonthResult result, Iterable<SpendingMonth> previous) {
  final income = player.availableIncome;
  final net = result.balanceChange;
  final last = previous.take(2).toList();
  final priorDeficit = player.month > 1 &&
      last.isNotEmpty &&
      last.first.month == player.month - 1 &&
      last.first.balanceChange < 0;
  final streak = priorDeficit &&
      player.month > 2 &&
      last.length == 2 &&
      last.last.month == player.month - 2 &&
      last.last.balanceChange < 0;
  final debt = result.loanPayments + player.education.repayment;
  final meals = money(player.purchases
      .where((line) =>
          line.menuPrice != null && Restaurant.forId(line.itemId) != null)
      .fold<double>(0, (total, line) => total + line.total));
  String percent(double value) => (100 * value / income).toStringAsFixed(1);
  return [
    if (net < 0)
      streak ? s.insightsRun : s.insightsGap(ringgit(-net))
    else if (net > 0 && priorDeficit)
      s.insightsRecovered,
    if (result.unmetEssentials.isNotEmpty) s.insightsNeeds,
    if (income > 0 && debt >= income * .30) s.insightsDebt(percent(debt)),
    if (income > 0 && meals >= income * .25) s.insightsDining(percent(meals)),
    if (result.youthScore?.decision == 0) s.insightsLesson,
    if (net > 0 && income > 0 && !priorDeficit) s.insightsSaved(percent(net)),
    if (net == 0) s.insightsFlat,
  ].take(3).toList();
}

class FinancialInsights extends StatelessWidget {
  const FinancialInsights(
      {super.key,
      required this.player,
      required this.result,
      required this.previous});
  final PlayerState player;
  final MonthResult result;
  final Iterable<SpendingMonth> previous;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final tips = monthlyInsights(s, player, result, previous);
    final score = result.youthScore;
    return RecapPanel(
        tint: const Color(0xff296c83),
        icon: Icons.lightbulb_outline_rounded,
        label: s.insightsTitle,
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (score != null) ...[
            for (final (label, value) in [
              (s.allowance, '${score.allowance}/30'),
              (s.youthSave, '${score.savings}/25'),
              (s.youthDecision, '${score.decision}/25'),
              (s.youthLearn, '${score.learning}/20'),
            ])
              Row(children: [
                Expanded(child: Text(label)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold))
              ]),
            const Divider(),
          ],
          for (final tip in tips)
            Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('•  '),
                      Expanded(child: Text(tip)),
                    ])),
          if (result.balanceChange < 0)
            Wrap(spacing: 4, children: [
              for (final (term, title) in [
                (GlossaryTerm.shortfall, s.shortfallTitle),
                (GlossaryTerm.deficit, s.deficitTitle),
              ])
                TextButton.icon(
                  onPressed: () => showGlossaryTerm(context, term),
                  icon: const Icon(Icons.info_outline, size: 17),
                  label: Text(title),
                ),
            ]),
        ]));
  }
}
