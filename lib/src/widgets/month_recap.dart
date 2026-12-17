import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'common.dart';
import '../avatar_mood.dart';
import 'mood_portrait.dart';

class WorkloadRecap extends StatelessWidget {
  const WorkloadRecap(this.player, {super.key});
  final PlayerState player;
  @override
  Widget build(BuildContext context) => Text(
      "${appStrings(context).workLoadLabel} · +${player.workloadStress} ${translate(context, 'Stress')}${player.activeShifts == null ? '' : ' · ${translate(context, player.activeShifts!.label)} +${ringgit(player.activeShifts!.monthlyPay)}'}");
}

class RecapHeader extends StatelessWidget {
  const RecapHeader(
      {super.key,
      required this.result,
      required this.avatarId,
      required this.wellbeing});
  final String avatarId;
  final HouseholdWellbeing wellbeing;
  final MonthResult result;

  @override
  Widget build(BuildContext context) {
    final mood = AvatarMood.forRecap(result, wellbeing);
    final positive = result.positive;
    final color = positive ? const Color(0xff164d40) : const Color(0xff492840);
    return DecoratedBox(
      decoration: BoxDecoration(
          color: color,
          image: DecorationImage(
            image: const AssetImage('assets/images/street/grocer.jpg'),
            fit: BoxFit.cover,
            alignment: Alignment.centerRight,
            colorFilter: ColorFilter.mode(
                color.withValues(alpha: .38), BlendMode.srcATop),
          )),
      child: DecoratedBox(
          decoration: BoxDecoration(
              gradient: LinearGradient(
            colors: [
              color,
              color.withValues(alpha: .96),
              color.withValues(alpha: .24)
            ],
            stops: const [0, .60, 1],
          )),
          child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(children: [
                Expanded(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(appStrings(context).recapHeading,
                          style: const TextStyle(color: Colors.white)),
                      const SizedBox(height: 4),
                      AppText(
                          positive ? 'Month complete!' : 'A difficult month',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900)),
                      if (result.graduated)
                        Text(appStrings(context).moodGraduation,
                            style: const TextStyle(
                                color: Color(0xffffe5ac),
                                fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      DecoratedBox(
                          decoration: BoxDecoration(
                              color: const Color(0xffffe5ac),
                              borderRadius: BorderRadius.circular(14)),
                          child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              child: Wrap(spacing: 10, children: [
                                const AppText('Budget Score',
                                    style: TextStyle(color: Color(0xff483126))),
                                Text('${result.score}/100',
                                    style: const TextStyle(
                                        color: Color(0xff483126),
                                        fontWeight: FontWeight.w900)),
                              ]))),
                    ])),
                const SizedBox(width: 10),
                MoodPortrait(
                    id: avatarId,
                    mood: mood,
                    size: MediaQuery.sizeOf(context).width < 380 ? 62 : 84),
              ]))),
    );
  }
}

class RecapPanel extends StatelessWidget {
  const RecapPanel(
      {super.key,
      required this.tint,
      required this.icon,
      required this.label,
      required this.child});
  final Color tint;
  final IconData icon;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final accent = dark ? Color.lerp(tint, Colors.white, .58)! : tint;
    return DecoratedBox(
      decoration: BoxDecoration(
          color: Color.alphaBlend(accent.withValues(alpha: dark ? .16 : .09),
              theme.colorScheme.surface),
          borderRadius: BorderRadius.circular(16)),
      child: Padding(
          padding: const EdgeInsets.all(12),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Icon(icon, color: accent, size: 20),
              const SizedBox(width: 7),
              Expanded(
                  child: Text(label,
                      style: theme.textTheme.labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700)))
            ]),
            const SizedBox(height: 6),
            child,
          ])),
    );
  }
}

class RecapTotals extends StatelessWidget {
  const RecapTotals({super.key, required this.result});
  final MonthResult result;
  @override
  Widget build(BuildContext context) {
    final gain = result.balanceChange >= 0;
    final style = Theme.of(context)
        .textTheme
        .titleLarge
        ?.copyWith(fontWeight: FontWeight.w900);
    final money = RecapPanel(
        tint: gain ? const Color(0xff137353) : const Color(0xff99372a),
        icon: Icons.account_balance_wallet_rounded,
        label: translate(context, 'Net for the month'),
        child: Text(
            '${result.balanceChange > 0 ? '+' : ''}${ringgit(result.balanceChange)}',
            style: style));
    final xp = RecapPanel(
        tint: const Color(0xff643e96),
        icon: Icons.stars_rounded,
        label: translate(context, 'XP gained'),
        child: Text('+${result.xpGained} XP', style: style));
    if (MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(16) > 22) {
      return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [money, const SizedBox(height: 8), xp]);
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(flex: 3, child: money),
      const SizedBox(width: 8),
      Expanded(flex: 2, child: xp)
    ]);
  }
}

class RecapMoney extends StatelessWidget {
  const RecapMoney(
      {super.key,
      required this.player,
      required this.result,
      required this.shoppingGoal,
      required this.featuredSpending});

  final PlayerState player;
  final MonthResult result;
  final double shoppingGoal, featuredSpending;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final dark = t.brightness == Brightness.dark;
    final pay = player.payslip;
    final purchases = money(player.purchaseTotal - player.earlyDebtSettlements);
    final costs = result.actualExpenses;

    Color accent(MaterialColor color) => dark ? color.shade200 : color.shade800;
    Color wash(Color color) =>
        Color.alphaBlend(color.withValues(alpha: dark ? .16 : .09), c.surface);

    Widget entry(IconData icon, MaterialColor tone, String title, double amount,
        {bool income = false, List<(String, double)> notes = const []}) {
      final color = accent(tone);
      return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                    color: wash(color),
                    borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, size: 18, color: color)),
            const SizedBox(width: 10),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                  Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 8,
                          children: [
                            Text(title,
                                style: t.textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600)),
                            Text(ringgit(amount),
                                style: (income
                                        ? t.textTheme.titleMedium
                                        : t.textTheme.bodyMedium)
                                    ?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        color: income ? color : c.onSurface)),
                          ])),
                  for (final (label, value) in notes)
                    DefaultTextStyle(
                        style: t.textTheme.bodySmall!
                            .copyWith(color: c.onSurfaceVariant),
                        child: Wrap(
                            spacing: 6,
                            children: [Text(label), Text(ringgit(value))]))
                ]))
          ]));
    }

    final expenses = [
      if (purchases > 0)
        entry(Icons.shopping_bag_rounded, Colors.blue, s.recapPurchases,
            purchases,
            notes: [
              if (featuredSpending > 0) (s.recapFeatured, featuredSpending),
              if (player.diningCharges > 0)
                (s.recapDining, player.diningCharges),
            ]),
      if (result.assetPayments > 0)
        entry(Icons.home_rounded, Colors.indigo, s.assetPayments,
            result.assetPayments),
      if (costs['Tuition'] case final amount?)
        entry(Icons.school_rounded, Colors.purple, s.eduTuition, amount),
      if (costs['PTPTN repayment'] case final amount?)
        entry(Icons.menu_book_rounded, Colors.deepPurple, s.eduPTPTNRepayment,
            amount),
      if (costs['Insurance premiums'] case final amount?)
        entry(Icons.shield_rounded, Colors.teal, s.coverBills, amount),
      if (result.loanPayments > 0)
        entry(Icons.account_balance_rounded, Colors.deepPurple,
            s.loanRepayments, result.loanPayments),
      if (player.earlyDebtSettlements > 0)
        entry(Icons.task_alt_rounded, Colors.indigo, s.earlyDebtSettlements,
            player.earlyDebtSettlements),
      if (costs['Previous event'] case final amount?)
        entry(Icons.history_rounded, Colors.orange, s.townPrior, amount),
    ];
    final net = result.balanceChange;
    final deficit = net < -.005;
    final reached = net + 1e-8 >= shoppingGoal;
    final statusColor = accent(deficit
        ? Colors.red
        : reached
            ? Colors.teal
            : Colors.orange);
    final status = deficit
        ? s.recapSavingsUsed
        : reached
            ? s.recapReached
            : s.recapRemaining;
    final statusAmount = deficit
        ? -net
        : reached
            ? shoppingGoal
            : shoppingGoal - net;

    return Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    entry(Icons.account_balance_wallet_rounded, Colors.teal,
                        s.payIncome, pay.takeHome,
                        income: true,
                        notes: [
                          if (pay.deductions > 0)
                            (s.payDeduct, -pay.deductions),
                        ]),
                    if (player.savingsBalance > 0)
                      entry(Icons.savings_outlined, Colors.teal, s.bankInterest,
                          player.savingsInterest, income: true),
                    if (result.savingsUsed > 0)
                      Text(s.bankCovered(ringgit(result.savingsUsed))),
                    if (player.education.refundDue > 0)
                      entry(
                          Icons.replay_rounded,
                          Colors.teal,
                          s.adultEmployerReimbursement,
                          player.education.refundDue,
                          income: true),
                    if (expenses.isNotEmpty) const Divider(height: 10),
                    ...expenses,
                  ])),
          if (deficit || shoppingGoal > 0)
            ColoredBox(
                color: wash(statusColor),
                child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(children: [
                            Icon(
                                deficit
                                    ? Icons.savings_outlined
                                    : reached
                                        ? Icons.emoji_events_rounded
                                        : Icons.flag_rounded,
                                color: statusColor,
                                size: 22),
                            const SizedBox(width: 8),
                            Expanded(
                                child: Wrap(
                                    spacing: 8,
                                    alignment: WrapAlignment.spaceBetween,
                                    children: [
                                  for (final value in [
                                    status,
                                    ringgit(statusAmount)
                                  ])
                                    Text(value,
                                        style: t.textTheme.labelLarge?.copyWith(
                                            color: statusColor,
                                            fontWeight: FontWeight.w800))
                                ])),
                          ]),
                          if (!deficit && shoppingGoal > 0) ...[
                            const SizedBox(height: 9),
                            LinearProgressIndicator(
                                value: reached
                                    ? 1
                                    : (net / shoppingGoal).clamp(0.0, 1.0),
                                color: statusColor,
                                backgroundColor:
                                    statusColor.withValues(alpha: .17),
                                semanticsLabel:
                                    s.shopSavingsGoal(ringgit(shoppingGoal)),
                                minHeight: 7,
                                borderRadius: BorderRadius.circular(8)),
                          ]
                        ]))),
        ]));
  }
}
