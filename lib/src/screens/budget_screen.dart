import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/spending_pie.dart';
import '../widgets/tutorial_pointer.dart';
import 'inflation_screen.dart';
import 'loans_screen.dart';
import 'purchases_screen.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final guidePurchases =
        TutorialTargets.pointsTo(context, TutorialTarget.purchases);
    final essentialTargets = controller.engine.essentialTargetsFor(player);
    final categories = [
      ...essentialTargets.keys,
      ...ProductType.values
          .where((type) => !essentialTargets.containsKey(type)),
    ];
    return ListView(
      padding: const EdgeInsets.only(bottom: 30),
      children: [
        const SectionTitle('Monthly spending',
            subtitle:
                'Cover your monthly essentials to improve your Budget Score. Purchases appear here automatically.'),
        Card(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              ListTile(
                title: const AppText('Spent so far'),
                trailing: AppText(ringgit(player.purchaseTotal)),
              ),
              ListTile(
                title: const AppText('Monthly income less spending so far'),
                trailing:
                    AppText(ringgit(player.takeHome - player.purchaseTotal)),
              ),
              if (player.education.studying)
                ListTile(title: const AppText('Monthly tuition you pay'),
                    trailing: Text(ringgit(player.education.payable(player.age)))),
              TutorialPointer(
                active: guidePurchases,
                child: ListTile(
                  leading: const Icon(Icons.receipt_long_outlined),
                  title: Text(appStrings(context).monthlyPurchasesTitle),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () async {
                    await Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => PurchasesScreen(controller: controller, guideRefund: guidePurchases),
                    ));
                    if(context.mounted) TutorialTargets.report(context, TutorialTarget.purchases);
                  },
                ),
              ),
            ],
          ),
        ),
        SpendingPie(spending: player.purchaseSpending),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => InflationScreen(data: controller.cpiData))),
            icon: const Icon(Icons.trending_up_rounded),
            label: const AppText('View inflation by category'),
          ),
        ),
        Card(
          color: Theme.of(context).colorScheme.secondaryContainer,
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.account_balance_rounded),
                SizedBox(width: 10),
                AppText('Loans', style: TextStyle(fontWeight: FontWeight.w800))
              ]),
              const SizedBox(height: 12),
              AppText(appStrings(context).dueAtMonthEnd(translate(context, (ringgit(player.loanPaymentDue + player.education.repayment)).toString())),
                  style: Theme.of(context).textTheme.titleMedium),
              if (player.premiums > 0) ...[
                Text('${appStrings(context).coverBills} · ${ringgit(player.premiums)}'),
                Text('${appStrings(context).coverSpend} · ${ringgit(player.takeHome - player.purchaseTotal - player.loanPaymentDue - player.education.repayment - player.premiums)}'),
              ] else
                AppText(
                  appStrings(context).incomeAfterPurchasesAndLoanRepayments(translate(context, (ringgit(player.takeHome - player.purchaseTotal - player.loanPaymentDue - player.education.repayment)).toString()))),
              const SizedBox(height: 8),
              if (player.isMinor)
                const AppText('Loans are unavailable to players under 18.')
              else
                OutlinedButton.icon(
                  onPressed: () {
                    controller.recordQuestAction('debt_check');
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (_) => LoansScreen(controller: controller)));
                  },
                  icon: const Icon(Icons.account_balance_wallet_outlined),
                  label: const AppText('View loans'),
                ),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final unit = MediaQuery.textScalerOf(context).scale(14) / 14;
              final columns = constraints.maxWidth >= 900 * unit
                  ? 3
                  : constraints.maxWidth >= 600 * unit
                      ? 2
                      : 1;
              final width =
                  (constraints.maxWidth - (columns - 1) * 12) / columns;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final type in categories)
                    SizedBox(
                      width: width,
                      child: _SpendingCategoryCard(
                        type: type,
                        coverage: controller.engine.essentialCredit(player, type),
                        spent: player.purchaseSpending[type.label] ?? 0,
                        target: essentialTargets[type],
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: AppText(
              'Essential targets are monthly game goals. Extra spending above a target earns no extra coverage. Month-end costs appear in spending history.'),
        ),
      ],
    );
  }
}

class _SpendingCategoryCard extends StatelessWidget {
  const _SpendingCategoryCard(
      {required this.type, required this.spent, required this.coverage, this.target});

  final ProductType type;
  final double spent;
  final double coverage;
  final double? target;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final accent = dark
        ? Color.lerp(type.categoryColor, Colors.white, .40)!
        : type.categoryColor;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Color.alphaBlend(accent.withValues(alpha: dark ? .10 : .08),
            theme.colorScheme.surface),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: .35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: .13),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(type.categoryIcon, color: accent),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: AppText(type.label,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800))),
          ]),
          const SizedBox(height: 16),
          AppText(ringgit(spent),
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          if (target == 0)
            AppText('No minimum · RM 0.00 target\nCovered by parents or guardians',
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant))
          else if (target != null) ...[
            LinearProgressIndicator(
              value: (coverage / target!).clamp(0.0, 1.0),
              color: accent,
              backgroundColor: accent.withValues(alpha: .13),
              borderRadius: BorderRadius.circular(6),
              minHeight: 6,
            ),
            const SizedBox(height: 8),
            AppText(
                coverage >= target!
                    ? appStrings(context).essentialCoveredTarget(translate(context, (ringgit(target!)).toString()))
                    : appStrings(context).essentialStillNeeded(translate(context, (ringgit((target! - coverage).clamp(0.0, target!))).toString())),
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ] else
            AppText('This month’s purchases',
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ],
      ),
    );
  }
}
