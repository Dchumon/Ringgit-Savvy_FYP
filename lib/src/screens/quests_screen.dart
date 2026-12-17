import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../shopping_lessons.dart';
import '../widgets/achievement_board.dart';
import '../widgets/common.dart';
import '../widgets/tutorial_pointer.dart';
import 'quest_challenge.dart';
import 'airport_screen.dart';
import 'shop_screen.dart';
import 'shopping_lesson_dialog.dart';

class QuestsScreen extends StatelessWidget {
  const QuestsScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final guiding = TutorialTargets.pointsTo(context, TutorialTarget.quest);
    return DefaultTabController(
        key: ValueKey(guiding),
        length: 2,
        child: Column(children: [
          Center(
              child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: TabBar(
                      labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                      tabs: [
                        Tab(text: s.monthlyGoals),
                        Tab(text: s.badgeCollection)
                      ]))),
          Expanded(
              child: TabBarView(children: [
            _MonthlyBoard(controller: controller),
            AchievementBoard(controller: controller)
          ]))
        ]));
  }
}

class _MonthlyBoard extends StatelessWidget {
  const _MonthlyBoard({required this.controller});
  final GameController controller;
  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final lessonId = ShoppingLesson.forPlayer(player).id;
    final quests = controller.engine.currentQuests(player);
    final guideQuestIndex = TutorialTargets.pointsTo(
            context, TutorialTarget.quest)
        ? quests.indexWhere((quest) => quest.id == lessonId && !quest.complete)
        : -1;
    final strings = appStrings(context);
    final done = quests.where((quest) => quest.complete).length;
    final routineNet = controller.engine.projectedShoppingNet(player) - player.savingsInterest +
        player.earlyDebtSettlements;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final targets = controller.engine.essentialTargetsFor(player);
    (double, double)? coverage(Quest q) {
      final type = q.essentialCategory;
      if (type == null || (targets[type] ?? 0) <= 0) return null;
      return (controller.engine.essentialCredit(player, type), targets[type]!);
    }

    return ListView(
      key: const PageStorageKey('monthly-goals'),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1060),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (player.isMinor)
                  Padding(padding: const EdgeInsets.only(bottom: 12),
                    child: Text(strings.youthRules)),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colors.primary, colors.tertiary],
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.flag_rounded,
                            color: colors.onPrimary, size: 30),
                        const SizedBox(height: 10),
                        Text(
                          strings.quests2(translate(context,
                              player.isMinor ? 'Youth' : player.tier.name)),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                            strings.recapQuestCount(
                                '$done', '${quests.length}'),
                            style: theme.textTheme.titleSmall
                                ?.copyWith(color: colors.onPrimary)),
                        const SizedBox(height: 12),
                        LinearProgressIndicator(
                          value: quests.isEmpty ? 0 : done / quests.length,
                          minHeight: 7,
                          borderRadius: BorderRadius.circular(8),
                          color: colors.onPrimary,
                          backgroundColor:
                              colors.onPrimary.withValues(alpha: .28),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(strings.questTiming,
                        style: theme.textTheme.bodySmall)),
                LayoutBuilder(builder: (context, constraints) {
                  const gap = 12.0;
                  final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
                  final columns = constraints.maxWidth >= 720 * textScale ? 2 : 1;
                  final width =
                      (constraints.maxWidth - gap * (columns - 1)) / columns;
                  return Wrap(
                    spacing: gap,
                    runSpacing: gap,
                    children: [
                      for (final (index, quest) in quests.indexed)
                        SizedBox(
                          width: width,
                          child: _QuestCard(
                            quest: quest,
                            coverage: coverage(quest),
                            isLesson: quest.id == lessonId,
                            guide: index == guideQuestIndex,
                            budgetHint: QuestBudgetHint(
                              controller: controller,
                              player: player,
                              quest: quest,
                              routineNet: quest.id == 'emergency'
                                  ? routineNet - player.earlyDebtSettlements
                                  : routineNet,
                            ),
                            onChallenge: () {
                              if (quest.id == 'compare_flights') {
                                openAirport(context, controller);
                              } else {
                                showQuestChallenge(context, controller, quest);
                              }
                            },
                            onLesson: () async {
                              await showShoppingLesson(context, controller,
                                  ShopScreen.catalogForAge(player.age));
                              if (context.mounted &&
                                  controller.player!.quests.any(
                                      (q) => q.id == lessonId && q.complete)) {
                                TutorialTargets.report(
                                    context, TutorialTarget.quest);
                              }
                            },
                          ),
                        ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _QuestCard extends StatelessWidget {
  const _QuestCard({
    required this.quest,
    required this.coverage,
    required this.isLesson,
    required this.guide,
    required this.budgetHint,
    required this.onLesson,
    required this.onChallenge,
  });

  final Quest quest;
  final (double, double)? coverage;
  final bool isLesson;
  final bool guide;
  final Widget budgetHint;
  final VoidCallback onLesson, onChallenge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final strings = appStrings(context);
    final (icon, tint, ink, accent) = switch ((
      quest.complete,
      quest.checkedAtMonthEnd,
      isLesson || quest.practiceChallenge
    )) {
      (true, _, _) => (
          Icons.check_rounded,
          colors.primaryContainer,
          colors.onPrimaryContainer,
          colors.primary
        ),
      _ when quest.id == 'compare_flights' || quest.id == 'travel_budget' => (
          Icons.flight_takeoff_rounded,
          colors.tertiaryContainer,
          colors.onTertiaryContainer,
          colors.tertiary
        ),
      _ when const {'read_payslip', 'compare_menus', 'cover_quiz'}.contains(quest.id) => (
          switch (quest.id) {
            'read_payslip' => Icons.receipt_long_rounded,
            'compare_menus' => Icons.restaurant_rounded,
            _ => Icons.shield_outlined,
          },
          colors.tertiaryContainer,
          colors.onTertiaryContainer,
          colors.tertiary
        ),
      _ when quest.id == 'calm_month' && !quest.complete => (
          Icons.spa_rounded,
          colors.tertiaryContainer,
          colors.onTertiaryContainer,
          colors.tertiary
        ),
      _
          when !quest.complete &&
              const {'interview', 'study_check', 'funding'}
                  .contains(quest.id) =>
        (
          quest.id == 'interview' ? Icons.work_rounded : Icons.school_rounded,
          colors.tertiaryContainer,
          colors.onTertiaryContainer,
          colors.tertiary
        ),
      (_, true, _) => (
          Icons.account_balance_wallet_outlined,
          colors.secondaryContainer,
          colors.onSecondaryContainer,
          colors.secondary
        ),
      (_, _, true) => (
          Icons.lightbulb_outline_rounded,
          colors.tertiaryContainer,
          colors.onTertiaryContainer,
          colors.tertiary
        ),
      _ => (
          Icons.shopping_bag_outlined,
          colors.primaryContainer,
          colors.onPrimaryContainer,
          colors.primary
        ),
    };
    final (amount, target) =
        coverage ?? (quest.progress.toDouble(), quest.target.toDouble());
    final status = quest.complete
        ? isLesson
            ? strings.lessonComplete
            : quest.paidOnCompletion
                ? strings.questPaid
                : strings.questDue
        : quest.checkedAtMonthEnd
            ? translate(context, 'Checked at month-end')
            : coverage == null
                ? '${quest.progress} / ${quest.target}'
                : '${ringgit(amount)} / ${ringgit(target)}';
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: tint,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 12,
                runSpacing: 6,
                children: [
                  Icon(icon, color: ink, size: 26),
                  Chip(
                    visualDensity: VisualDensity.compact,
                    backgroundColor: colors.surface,
                    avatar: Icon(Icons.bolt_rounded, size: 17, color: accent),
                    label: Text('+${quest.rewardXp} XP',
                        style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(quest.title,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                AppText(quest.description, style: theme.textTheme.bodyMedium),
                if (quest.checkedAtMonthEnd && !quest.complete) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                          padding: const EdgeInsets.all(12), child: budgetHint),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                if (!quest.checkedAtMonthEnd) ...[
                  LinearProgressIndicator(
                    value:
                        quest.complete ? 1 : (amount / target).clamp(0.0, 1.0),
                    minHeight: 8,
                    color: accent,
                    borderRadius: BorderRadius.circular(8),
                    semanticsLabel: translate(context, quest.title),
                  ),
                  const SizedBox(height: 8),
                ],
                Row(children: [
                  Icon(
                      quest.complete
                          ? Icons.check_circle_outline
                          : quest.checkedAtMonthEnd
                              ? Icons.calendar_today_outlined
                              : Icons.flag_outlined,
                      size: 16,
                      color: accent),
                  const SizedBox(width: 6),
                  Expanded(
                      child: Text(status,
                          style: theme.textTheme.labelLarge
                              ?.copyWith(color: accent))),
                ]),
                if (quest.id == 'compare_flights' && !quest.complete)
                  FilledButton.tonalIcon(
                      onPressed: onChallenge,
                      icon: const Icon(Icons.flight_takeoff_rounded),
                      label: Text(strings.airOpen)),
                if (quest.practiceChallenge && !quest.complete)
                  FilledButton.tonalIcon(
                      onPressed: onChallenge,
                      icon: const Icon(Icons.psychology_alt_rounded),
                      label: Text(strings.questPractice)),
                if (isLesson && !quest.complete) ...[
                  const SizedBox(height: 12),
                  TutorialPointer(
                      active: guide,
                      child: FilledButton.tonalIcon(
                        onPressed: onLesson,
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(strings.lessonOpen),
                      )),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QuestBudgetHint extends StatelessWidget {
  const QuestBudgetHint(
      {super.key,
      required this.controller,
      required this.player,
      required this.quest,
      required this.routineNet});
  final GameController controller;
  final PlayerState player;
  final Quest quest;
  final double routineNet;

  @override
  Widget build(BuildContext context) {
    final rule =
        controller.engine.questRequirements(player, quest.id, routineNet);
    final strings = appStrings(context);
    if (quest.id == 'minor_budget') {
      return Text(
          '${strings.questAgeHint} · ${ringgit(player.monthlyIncome * .7)}');
    }
    if (quest.id == 'minor_save') {
      return Text(
          '${strings.questCostNote} · ${ringgit(routineNet)} / ${ringgit(player.monthlyIncome * .2)}');
    }
    if (rule == null) return const SizedBox.shrink();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final entry in rule.gaps.entries)
        Text(strings.shopNeedRemaining(
            translate(context, entry.key.label), ringgit(entry.value))),
      if (rule.shortfall > 0)
        Text(strings.netShortfall(ringgit(rule.shortfall))),
      if (rule.needsIncome)
        const AppText('Monthly income is needed for this savings goal.'),
      if (quest.id == 'calm_month')
        Text('${strings.wellbeingStress} · ${player.wellbeing.stress}')
      else if (!rule.needsIncome && rule.shortfall == 0 && rule.gaps.isEmpty)
        const AppText('On track before surprise expenses'),
    ]);
  }
}
