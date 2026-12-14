import 'package:flutter/material.dart';
import '../app.dart';
import '../glossary.dart';
import '../localization.dart';
import '../models.dart';
import '../screens/glossary_screen.dart';
import 'avatar_picker.dart';
import 'common.dart';
import 'household_neighbourhood.dart';
import 'tutorial_pointer.dart';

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
              player: p,
              net: controller.engine.projectedShoppingNet(p),
              onTap: onBalance)),
      const SizedBox(height: 4),
      shortcuts,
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
                  Row(children: [
                    Expanded(
                        child: Text(s.budgetScore,
                            style: theme.textTheme.titleMedium)),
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
            tooltip: s.dashEdit,
            onPressed: controller.switchingHousehold
                ? null
                : () => editAvatar(context, controller),
            icon: AvatarPortrait(id: p.avatarId, size: 52)),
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
    final s = appStrings(context);
    final months = 12 - p.education.birthdayMonths;
    showDialog<void>(
        context: context,
        builder: (dialog) => AlertDialog(
                scrollable: true,
                title: Text(s.level(
                    '${p.level}',
                    switch (p.playerRank) {
                      3 => s.ringgitStrategist,
                      2 => s.budgetBuilder,
                      _ => s.ringgitRookie
                    })),
                content: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          '$months ${translate(context, months == 1 ? 'month until birthday' : 'months until birthday')}'),
                      Row(children: [
                        Expanded(child: Text(p.tier.name)),
                        const GlossaryInfoButton(GlossaryTerm.tier)
                      ]),
                      Text(s.dashPromotion),
                    ]),
                actions: [
                  TextButton(
                      onPressed: () => Navigator.pop(dialog),
                      child: Text(s.closeCareerPopup))
                ]));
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
  const _BalanceScene(
      {required this.player, required this.net, required this.onTap});
  final PlayerState player;
  final double net;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final id = player.currentHome?.id ?? '';
    final art = const [
      'rental_room',
      'studio_apartment',
      'affordable_apartment',
      'semi_detached_house',
      'kampung_home',
      'flat_home',
      'terrace_home',
      'condo_rent',
      'bungalow'
    ].firstWhere((name) => id.startsWith(name), orElse: () => '');
    final scale = MediaQuery.textScalerOf(context).scale(14);
    return Semantics(
        button: true,
        child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(children: [
              Positioned.fill(
                  child: ColoredBox(
                      color: const Color(0xff9edac4),
                      child: Align(
                          alignment: Alignment.centerRight,
                          child: FractionallySizedBox(
                              widthFactor: .60,
                              heightFactor: 1,
                              child: art.isEmpty
                                  ? FittedBox(
                                      fit: BoxFit.cover,
                                      child: CustomPaint(
                                          size: const Size(600, 200),
                                          painter: NeighbourhoodScene(
                                              Theme.of(context).brightness ==
                                                  Brightness.dark,
                                              player.tier)))
                                  : Image.asset('assets/images/shop/$art.png',
                                      fit: BoxFit.cover,
                                      cacheWidth: 720,
                                      excludeFromSemantics: true))))),
              Positioned.fill(
                  child: DecoratedBox(
                      decoration: BoxDecoration(
                          gradient: LinearGradient(colors: const [
                Color(0xff084d42),
                Color(0xff0b604e),
                Color(0x000b604e)
              ], stops: [
                0,
                .42,
                scale > 18 ? 1 : .86
              ])))),
              Padding(
                  padding: EdgeInsets.all(
                      MediaQuery.sizeOf(context).width >= 832 ? 24 : 14),
                  child: DefaultTextStyle(
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              Expanded(
                                  child: Text(s.bANKBALANCE,
                                      style:
                                          const TextStyle(letterSpacing: 1.3))),
                              const CircleAvatar(
                                  radius: 15,
                                  backgroundColor: Color(0xff084d42),
                                  child: Icon(Icons.arrow_outward_rounded,
                                      color: Colors.white, size: 18))
                            ]),
                            FractionallySizedBox(
                                widthFactor: .65,
                                child: FittedBox(
                                    alignment: Alignment.centerLeft,
                                    fit: BoxFit.scaleDown,
                                    child: Text(ringgit(player.bankBalance),
                                        style: const TextStyle(
                                            fontSize: 34,
                                            fontWeight: FontWeight.w900)))),
                            const SizedBox(height: 6),
                            Text(
                                '${player.isMinor || player.education.fullTimeStudent && player.partTimeJob == null ? s.allowance : s.income}  ${ringgit(player.monthlyIncome)}'),
                            SizedBox(
                                height: MediaQuery.sizeOf(context).width >= 832
                                    ? 46
                                    : 12),
                            DecoratedBox(
                                decoration: BoxDecoration(
                                    color: const Color(0xe0064137),
                                    borderRadius: BorderRadius.circular(14)),
                                child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 10),
                                    child: Row(children: [
                                      Expanded(child: Text(s.dashNet)),
                                      const SizedBox(width: 8),
                                      Flexible(
                                          child: Text(ringgit(net),
                                              style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w900,
                                                  color: net < 0
                                                      ? const Color(0xffffc3ba)
                                                      : const Color(
                                                          0xffadffd3))))
                                    ]))),
                          ]))),
              Positioned.fill(
                  child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                          key: const ValueKey('monthly-plan'), onTap: onTap))),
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
      const SizedBox(height: 12),
      for (final (label, amount) in [
        (s.bANKBALANCE, p.bankBalance),
        (p.isMinor ? s.allowance : s.income, p.monthlyIncome),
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
      Text(s.dashScoreHelp),
    ]);
  }
}
