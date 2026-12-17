import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import 'common.dart';
import 'home_dashboard.dart';

class SpendingOverview extends StatelessWidget {
  const SpendingOverview(
      {super.key, required this.controller, required this.purchases});
  final GameController controller;
  final Widget purchases;

  void _showPlan(BuildContext context) {
    controller.recordQuestAction('review_plan');
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      constraints: const BoxConstraints(maxWidth: 620),
      builder: (sheet) => SafeArea(
          child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
                child: Text(appStrings(sheet).dashFinance,
                    style: Theme.of(sheet).textTheme.titleLarge)),
            const CloseButton(),
          ]),
          MonthlyPlan(controller: controller),
        ]),
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = controller.player!;
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final income = p.availableIncome;
    final spent = p.purchaseTotal;
    final net = controller.engine.projectedShoppingNet(p);
    final fraction = income > 0 ? spent / income : 0.0;
    final ratioLabel = income > 0
        ? s.spendShare((fraction * 100).toStringAsFixed(1))
        : s.spendNoIncome;
    final accent = net < 0 ? c.error : c.primary;
    final figures = [
      (Icons.account_balance_wallet_outlined, s.payIncome, income),
      (Icons.shopping_bag_outlined, s.spentSoFar, spent),
      if (p.education.studying)
        (
          Icons.school_outlined,
          s.eduMonthlyTuitionYouPay,
          p.education.payable(p.age)
        ),
    ];

    Widget figure(IconData icon, String title, double value, bool stack) {
      final label = Row(children: [
        Icon(icon, color: c.primary, size: 18),
        const SizedBox(width: 7),
        Expanded(
            child: Text(title,
                style: t.textTheme.bodyMedium
                    ?.copyWith(color: c.onSurfaceVariant))),
      ]);
      final amount = Text(ringgit(value),
          style:
              t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800));
      return stack
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              label,
              const SizedBox(height: 4),
              amount,
            ])
          : Row(children: [
              Expanded(child: label),
              const SizedBox(width: 8),
              Flexible(
                  child:
                      Align(alignment: Alignment.centerRight, child: amount)),
            ]);
    }

    final projection = Material(
      color: Color.alphaBlend(accent.withValues(alpha: .11), c.surface),
      borderRadius: BorderRadius.circular(17),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showPlan(context),
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(children: [
                  Expanded(
                      child: Text(s.dashNet, style: t.textTheme.labelLarge)),
                  const SizedBox(width: 6),
                  Icon(Icons.north_east_rounded, color: accent, size: 19),
                ]),
                const SizedBox(height: 5),
                Text(ringgit(net),
                    style: t.textTheme.headlineSmall
                        ?.copyWith(color: accent, fontWeight: FontWeight.w900)),
              ],
            )),
      ),
    );
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
            padding: const EdgeInsets.all(14),
            child: LayoutBuilder(builder: (context, limits) {
              final scaledWidth = limits.maxWidth /
                  (MediaQuery.textScalerOf(context).scale(14) / 14);
              final wide = scaledWidth >= 780;
              final stack =
                  (scaledWidth - (wide ? 310 : 0)) / figures.length >= 150 ||
                      scaledWidth < 235;
              final values = [
                for (final (icon, label, value) in figures)
                  figure(icon, label, value, stack),
              ];
              final totals = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (stack && scaledWidth >= 235)
                      Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final item in values)
                              Expanded(
                                  child: Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: item)),
                          ])
                    else
                      for (final item in values)
                        Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: item),
                    const SizedBox(height: 12),
                    if (income > 0)
                      LinearProgressIndicator(
                        value: fraction.clamp(0.0, 1.0),
                        semanticsLabel: s.spentSoFar,
                        color: spent > income ? c.error : c.primary,
                        backgroundColor: c.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(6),
                        minHeight: 8,
                      ),
                    const SizedBox(height: 6),
                    Text(ratioLabel,
                        style: t.textTheme.labelMedium?.copyWith(
                            color:
                                spent > income ? c.error : c.onSurfaceVariant)),
                  ]);
              if (wide) {
                return Row(children: [
                  SizedBox(width: 285, child: projection),
                  const SizedBox(width: 22),
                  Expanded(child: totals)
                ]);
              }
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [projection, const SizedBox(height: 14), totals]);
            })),
        const Divider(height: 1),
        purchases,
      ]),
    );
  }
}
