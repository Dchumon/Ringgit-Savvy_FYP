import 'package:flutter/material.dart';
import '../app.dart';
import '../glossary.dart';
import '../localization.dart';
import '../models.dart';
import '../screens/glossary_screen.dart';
import 'avatar_picker.dart';
import '../avatar_mood.dart';
import 'mood_portrait.dart';
import 'common.dart';
import 'payslip_sheet.dart';
import 'residence_scene.dart';
import 'tutorial_pointer.dart';
import 'shopping_impact.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard(
      {super.key,
      required this.controller,
      required this.onCareer,
      required this.onStudy,
      required this.onBills,
      required this.onHistory,
      required this.onBalance,
      required this.onWellbeing,
      required this.alerts});
  final GameController controller;
  final VoidCallback onCareer,
      onStudy,
      onBills,
      onHistory,
      onBalance,
      onWellbeing;
  final List<Widget> alerts;

  @override
  Widget build(BuildContext context) {
    final p = controller.player!;
    final s = appStrings(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final quests = controller.engine.currentQuests(p);
    final completed = quests.where((q) => q.complete).length;
    final due = controller.utilityBillOutstanding;
    final gaps = controller.engine
        .essentialGapsFor(p)
        .entries
        .where((e) => e.value > 0 && e.key != ProductType.utilities);
    final billStep = TutorialTargets.pointsTo(context, TutorialTarget.bill);
    final shortcutItems = [
      if (!p.isMinor)
        (s.dashCareer, Icons.work_rounded, const Color(0xff4275cc), onCareer),
      (s.education, Icons.school_rounded, const Color(0xff935dd0), onStudy),
      if (!p.isMinor)
        (
          s.dashBills,
          Icons.receipt_long_rounded,
          const Color(0xffd68125),
          onBills
        ),
      (
        s.dashHistory,
        Icons.history_rounded,
        const Color(0xff15866f),
        onHistory
      ),
    ];
    final shortcuts =
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final (label, icon, color, open) in shortcutItems)
        Expanded(
            child: InkWell(
                onTap: open,
                borderRadius: BorderRadius.circular(18),
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(children: [
                      Badge(
                          isLabelVisible: label == s.dashBills && due > 0,
                          child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  color: color.withValues(alpha: .14),
                                  borderRadius: BorderRadius.circular(16)),
                              child: Icon(icon,
                                  color: theme.brightness == Brightness.dark
                                      ? Color.lerp(color, Colors.white, .45)
                                      : color))),
                      const SizedBox(height: 5),
                      Text(label,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelMedium)
                    ])))),
    ]);
    final finance =
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TutorialPointer(
          active: TutorialTargets.pointsTo(context, TutorialTarget.balance),
          child: _BalanceScene(
              active: controller.selectedTab == 0,
              onPayslip: () => controller.recordQuestAction('read_payslip'),
              player: p,
              net: controller.engine.projectedShoppingNet(p),
              onTap: onBalance)),
      const SizedBox(height: 4),
      shortcuts,
      if (p.dueEffect != FollowUp.none) EventReminder(p.dueEffect, s.townLater),
    ]);
    final wide = MediaQuery.sizeOf(context).width >= 832;
    final summary = Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: BorderSide(color: colors.outlineVariant)),
        margin: EdgeInsets.zero,
        child: Padding(
            padding:
                EdgeInsets.symmetric(horizontal: 16, vertical: wide ? 16 : 6),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      children: [
                        Text(s.budgetScore, style: theme.textTheme.titleMedium),
                        Text('${p.healthScore}/100',
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w900)),
                        const GlossaryInfoButton(GlossaryTerm.budget),
                        TextButton.icon(
                            onPressed: () => controller.setTab(3),
                            icon: const Icon(Icons.flag_rounded, size: 17),
                            label: Text('$completed/${quests.length}')),
                      ]),
                  TutorialPointer(
                      active: TutorialTargets.pointsTo(
                          context, TutorialTarget.wellbeing),
                      child: InkWell(
                          onTap: onWellbeing,
                          borderRadius: BorderRadius.circular(14),
                          child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (wide)
                                      Row(children: [
                                        Expanded(
                                            child: Text(s.wellbeingHousehold,
                                                style: theme
                                                    .textTheme.titleMedium)),
                                        const Icon(Icons.chevron_right_rounded)
                                      ]),
                                    if (wide) const SizedBox(height: 10),
                                    Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          for (final (label, value, icon, color)
                                              in [
                                            (
                                              s.health,
                                              p.wellbeing.health,
                                              Icons.favorite_rounded,
                                              const Color(0xffe75b71)
                                            ),
                                            (
                                              s.wellbeingStress,
                                              p.wellbeing.stress,
                                              Icons.bolt_rounded,
                                              const Color(0xffe88b31)
                                            ),
                                            (
                                              s.wellbeingJoy,
                                              p.wellbeing.joy,
                                              Icons.wb_sunny_rounded,
                                              const Color(0xffe4b32f)
                                            )
                                          ])
                                            Expanded(
                                                child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 4),
                                                    child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Wrap(
                                                              spacing: 4,
                                                              crossAxisAlignment:
                                                                  WrapCrossAlignment
                                                                      .center,
                                                              children: [
                                                                Icon(icon,
                                                                    color:
                                                                        color,
                                                                    size: 18),
                                                                Text('$value',
                                                                    style: theme
                                                                        .textTheme
                                                                        .titleMedium)
                                                              ]),
                                                          const SizedBox(
                                                              height: 5),
                                                          LinearProgressIndicator(
                                                              value:
                                                                  value / 100,
                                                              color: color,
                                                              backgroundColor:
                                                                  color.withValues(
                                                                      alpha:
                                                                          .16),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              minHeight: 7),
                                                          const SizedBox(
                                                              height: 4),
                                                          Text(label,
                                                              style: theme
                                                                  .textTheme
                                                                  .labelMedium),
                                                        ])))
                                        ]),
                                    Text(s.wellbeingStressHint,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                                color:
                                                    colors.onSurfaceVariant)),
                                  ])))),
                  Divider(height: wide ? 24 : 12),
                  if (wide)
                    Text(s.dashNext, style: theme.textTheme.titleMedium),
                  if (due > 0)
                    TutorialPointer(
                        active: billStep,
                        child: _TaskRow(
                            icon: Icons.receipt_long_rounded,
                            label: s.dashDue,
                            value: ringgit(due),
                            onTap: onBills,
                            urgent: true)),
                  if (gaps.isNotEmpty)
                    _TaskRow(
                        icon: Icons.shopping_bag_outlined,
                        label: s.dashLeft,
                        value: gaps
                            .map((e) =>
                                '${translate(context, e.key.label)} ${ringgit(e.value)}')
                            .join(' · '),
                        onTap: () => controller.setTab(2))
                  else if (due <= 0)
                    _TaskRow(
                        icon: Icons.stars_rounded,
                        label: p.isMinor ? s.quests : s.dashClear,
                        value: s.dashQuest,
                        onTap: () => controller.setTab(3)),
                ])));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        IconButton(
            tooltip: s.avatarEdit,
            onPressed: controller.switchingHousehold
                ? null
                : () => editAvatar(context, controller),
            icon: Stack(children: [
              MoodPortrait(
                  id: p.avatarId,
                  mood: AvatarMood.fromWellbeing(p.wellbeing),
                  size: 56,
                  active: controller.selectedTab == 0),
              Positioned(
                right: 0,
                top: 0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.primary,
                    border: Border.all(color: colors.surface, width: 1.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Icon(Icons.edit_rounded,
                        size: 13, color: colors.onPrimary),
                  ),
                ),
              ),
            ])),
        Expanded(
            flex: 3,
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.welcome(p.name),
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w900)),
              Text('${s.age} ${p.age} · ${translate(context, p.occupation)}',
                  style: theme.textTheme.bodySmall)
            ])),
        const SizedBox(width: 8),
        Flexible(
            flex: 2,
            child: Align(
                alignment: Alignment.centerRight,
                child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 170),
                    child: InkWell(
                        onTap: () => _showLevel(context, p),
                        child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('${s.dashLevel} ${p.level}  ›',
                                      style: theme.textTheme.labelLarge),
                                  LinearProgressIndicator(
                                      value: (p.xp % 500) / 500,
                                      borderRadius: BorderRadius.circular(10),
                                      minHeight: 6,
                                      color: const Color(0xff9864d3)),
                                  Text('${p.xp % 500}/500 XP',
                                      style: theme.textTheme.labelSmall),
                                ])))))),
      ]),
      ...alerts,
      const SizedBox(height: 10),
      LayoutBuilder(
          builder: (context, c) => c.maxWidth >= 800
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 6, child: finance),
                  const SizedBox(width: 22),
                  Expanded(flex: 5, child: summary)
                ])
              : Column(
                  children: [finance, const SizedBox(height: 8), summary])),
    ]);
  }

  void _showLevel(BuildContext context, PlayerState p) {
    showDialog<void>(
      context: context,
      builder: (_) => LevelDialog(player: p),
    );
  }
}

class LevelDialog extends StatelessWidget {
  const LevelDialog({super.key, required this.player});
  final PlayerState player;

  @override
  Widget build(BuildContext context) {
    final p = player;
    final s = appStrings(context);
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    final months = 12 - p.education.birthdayMonths;
    final progress = p.xp % 500;
    final rank = switch (p.playerRank) {
      3 => s.ringgitStrategist,
      2 => s.budgetBuilder,
      _ => s.ringgitRookie
    };
    final high = p.highScoreStreak > 0;
    final count = high ? p.highScoreStreak : p.lowScoreStreak;

    Widget row(IconData icon, String title, String caption,
        {Widget? trailing, Color? accent}) {
      final color = accent ?? c.primary;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(children: [
          CircleAvatar(
              radius: 20,
              backgroundColor: color.withValues(alpha: .12),
              child: Icon(icon, size: 21, color: color)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold)),
                Text(caption,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: c.onSurfaceVariant)),
              ])),
          if (trailing != null) trailing,
        ]),
      );
    }

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      constraints: const BoxConstraints(maxWidth: 440),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 12, 20),
            decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [Color(0xff382962), Color(0xff65429c)],
                    end: Alignment.bottomRight)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Icon(Icons.workspace_premium_rounded,
                    color: Color(0xffffd880), size: 34),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(s.level('${p.level}', rank),
                        style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800, color: Colors.white))),
                const CloseButton(color: Colors.white),
              ]),
              const SizedBox(height: 16),
              Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: LinearProgressIndicator(
                      value: progress / 500,
                      color: const Color(0xffffd880),
                      backgroundColor: Colors.white24,
                      borderRadius: BorderRadius.circular(8),
                      minHeight: 9)),
              const SizedBox(height: 8),
              SizedBox(
                  width: double.infinity,
                  child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: 10,
                      runSpacing: 4,
                      children: [
                        Text('$progress/500 XP',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                        Text(s.levelNext('${500 - progress}', '${p.level + 1}'),
                            style: const TextStyle(color: Colors.white)),
                      ])),
            ])),
        Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 8),
            child: Column(children: [
              row(Icons.cake_outlined, '${s.age} ${p.age}',
                  '$months ${translate(context, months == 1 ? 'month until birthday' : 'months until birthday')}',
                  accent: c.tertiary),
              const Divider(height: 1),
              row(Icons.home_work_outlined, '${s.levelTier} · ${p.tier.name}',
                  s.glossaryTierGame,
                  trailing: const GlossaryInfoButton(GlossaryTerm.tier)),
              if (count > 0) ...[
                const Divider(height: 1),
                row(
                    high ? Icons.trending_up : Icons.trending_down,
                    '${s.budgetScore} · ${p.healthScore}/100',
                    high ? s.levelStrong : s.levelLow,
                    accent: high ? c.primary : c.error,
                    trailing: Chip(label: Text('$count×'))),
              ],
            ])),
      ])),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow(
      {required this.icon,
      required this.label,
      required this.value,
      required this.onTap,
      this.urgent = false});
  final IconData icon;
  final String label, value;
  final VoidCallback onTap;
  final bool urgent;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
        onTap: onTap,
        child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(children: [
              Icon(icon,
                  color: urgent
                      ? theme.colorScheme.error
                      : theme.colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(label, style: theme.textTheme.labelLarge),
                    Text(value, style: theme.textTheme.bodyMedium)
                  ])),
              const Icon(Icons.chevron_right_rounded)
            ])));
  }
}

class _BalanceScene extends StatelessWidget {
  final VoidCallback onPayslip;
  const _BalanceScene(
      {required this.onPayslip,
      required this.player,
      required this.active,
      required this.net,
      required this.onTap});
  final PlayerState player;
  final bool active;
  final double net;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final wide = MediaQuery.sizeOf(context).width >= 832;
    final details = Padding(
        padding: EdgeInsets.only(left: wide ? 22 : 14, top: 14, bottom: 14),
        child: DefaultTextStyle(
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(player.savingsBalance > 0 ? s.bankCash : s.bANKBALANCE,
                      style: const TextStyle(
                          letterSpacing: 1.2,
                          fontSize: 12,
                          color: Color(0xffc6f7e6))),
                  const SizedBox(height: 3),
                  FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(ringgit(player.bankBalance),
                          style: const TextStyle(
                              fontSize: 34, fontWeight: FontWeight.w900))),
                  const SizedBox(height: 4),
                  TutorialPointer(
                      active: TutorialTargets.pointsTo(
                          context, TutorialTarget.payslip),
                      child: Tooltip(
                          message: s.paySlip,
                          child: InkWell(
                              key: const ValueKey('home-payslip'),
                              onTap: () async {
                                onPayslip();
                                await showPayslip(context, player);
                                if (context.mounted) {
                                  TutorialTargets.report(
                                      context, TutorialTarget.payslip);
                                }
                              },
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 7),
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                  Icons.receipt_long_rounded,
                                                  size: 16,
                                                  color: Color(0xffc6f7e6)),
                                              const SizedBox(width: 4),
                                              Flexible(
                                                  child: Text(
                                                      player.isMinor ||
                                                              (player.education
                                                                      .fullTimeStudent &&
                                                                  player.partTimeJob ==
                                                                      null)
                                                          ? s.allowance
                                                          : s.paySlip,
                                                      style: const TextStyle(
                                                          color: Color(
                                                              0xffc6f7e6)))),
                                            ]),
                                        const SizedBox(height: 2),
                                        Text(ringgit(player.takeHome),
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w900)),
                                      ]))))),
                  SizedBox(height: wide ? 22 : 14),
                  DecoratedBox(
                      decoration: BoxDecoration(
                          color: const Color(0x50002128),
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 6),
                          child: Row(mainAxisSize: MainAxisSize.min, children: [
                            Icon(
                                player.lacksShelter
                                    ? Icons.location_on_outlined
                                    : Icons.home_rounded,
                                size: 16,
                                color: const Color(0xffffe399)),
                            const SizedBox(width: 5),
                            Flexible(
                                child: Text(residenceLabel(context, player),
                                    style: const TextStyle(fontSize: 12))),
                          ]))),
                ])));
    return Material(
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        color: const Color(0xff073e39),
        child: DefaultTextStyle(
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ResidenceScene(
                      player: player,
                      active: active,
                      child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                              key: const ValueKey('monthly-plan'),
                              onTap: onTap,
                              child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                      minHeight: wide ? 194 : 154),
                                  child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: FractionallySizedBox(
                                          widthFactor: .50,
                                          child: details)))))),
                  InkWell(
                      onTap: onTap,
                      child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: wide ? 22 : 14, vertical: 12),
                          child: Row(children: [
                            Expanded(flex: 5, child: Text(s.dashNet)),
                            const SizedBox(width: 8),
                            Expanded(
                                flex: 4,
                                child: Text(ringgit(net),
                                    textAlign: TextAlign.end,
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900,
                                        color: net < 0
                                            ? const Color(0xffffc3ba)
                                            : const Color(0xffadffd3)))),
                            const SizedBox(width: 5),
                            const Icon(Icons.arrow_outward_rounded,
                                size: 17, color: Colors.white)
                          ])))
                ])));
  }
}

class MonthlyPlan extends StatelessWidget {
  const MonthlyPlan({super.key, required this.controller});
  final GameController controller;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final p = controller.player!;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(s.dashNetHelp),
      TextButton.icon(
          onPressed: () {
            controller.recordQuestAction('read_payslip');
            showPayslip(context, p);
          },
          icon: const Icon(Icons.receipt_long_outlined),
          label: Text(s.paySlip)),
      const SizedBox(height: 12),
      for (final (label, amount) in [
        (p.savingsBalance > 0 ? s.bankCash : s.bANKBALANCE, p.bankBalance),
        if (p.savingsBalance > 0) (s.bankSave, p.savingsBalance),
        (p.isMinor ? s.allowance : s.payIncome, p.takeHome),
        if (p.savingsBalance > 0) (s.bankInterest, p.savingsInterest),
        if (p.education.refundDue > 0)
          (
            translate(context, 'Employer reimbursement due this month'),
            p.education.refundDue
          ),
        if (controller.engine.assetPaymentsFor(p) > 0)
          (s.assetPayments, -controller.engine.assetPaymentsFor(p)),
        if (p.education.payable(p.age) > 0)
          (
            translate(context, 'Monthly tuition you pay'),
            -p.education.payable(p.age)
          ),
        if (p.loanPaymentDue + p.education.repayment > 0)
          (s.loanRepayments, -p.loanPaymentDue - p.education.repayment),
        if (p.premiums > 0) (s.coverBills, -p.premiums),
        if (p.dueEffect.cost > 0) (s.townPrior, -p.dueEffect.cost),
        (s.spentThisMonth, -p.purchaseTotal),
        if (!p.isMinor) (s.dashDue, -controller.utilityBillOutstanding),
        (s.dashNet, controller.engine.projectedShoppingNet(p)),
      ])
        Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              Expanded(child: Text(label)),
              Flexible(
                  child: Text(ringgit(amount),
                      style: const TextStyle(fontWeight: FontWeight.w800)))
            ])),
      const Divider(),
      if (p.shopEffect != noChange) ...[
        Text(s.townBenefits),
        MeterChanges(p.shopEffect),
        const SizedBox(height: 8),
      ],
      Text(s.dashScoreHelp),
    ]);
  }
}
