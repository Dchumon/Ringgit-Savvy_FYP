import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../shopping_lessons.dart';
import '../widgets/common.dart';
import '../widgets/tutorial_pointer.dart';
import 'shop_screen.dart';
import 'shopping_lesson_dialog.dart';

class QuestsScreen extends StatelessWidget {
  const QuestsScreen({super.key, required this.controller});
  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final lessonId = ShoppingLesson.forPlayer(player).id;
    final quests = controller.engine.currentQuests(player);
    final guideQuestIndex =
        TutorialTargets.pointsTo(context, TutorialTarget.quest)
            ? quests.indexWhere(
                (quest) => quest.id == lessonId && !quest.complete)
            : -1;
    final strings = appStrings(context);
    final done = quests.where((quest) => quest.complete).length;
    final routineNet = controller.engine.projectedShoppingNet(player) +
        player.earlyDebtSettlements;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1060),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                const SizedBox(height: 16),
                LayoutBuilder(builder: (context, constraints) {
                  const gap = 12.0;
                  final columns = constraints.maxWidth >= 720 ? 2 : 1;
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
                              isLesson: quest.id == lessonId,
                              guide: index == guideQuestIndex,
                              budgetHint: QuestBudgetHint(
                                controller: controller,
                                player: player,
                                quest: quest,
                                routineNet: routineNet,
                              ),
                              onLesson: () async {
                                await showShoppingLesson(context,controller,ShopScreen.catalogForAge(player.age));
                                if(context.mounted && controller.player!.quests.any((q)=>q.id==lessonId && q.complete)){
                                  TutorialTargets.report(context,TutorialTarget.quest);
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
    required this.isLesson,
    required this.guide,
    required this.budgetHint,
    required this.onLesson,
  });

  final Quest quest;
  final bool isLesson;
  final bool guide;
  final Widget budgetHint;
  final VoidCallback onLesson;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final strings = appStrings(context);
    final (icon, tint, ink, accent) =
        switch ((quest.complete, quest.checkedAtMonthEnd, isLesson)) {
      (true, _, _) => (
          Icons.check_rounded,
          colors.primaryContainer,
          colors.onPrimaryContainer,
          colors.primary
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
    final status = quest.complete
        ? isLesson
            ? strings.lessonComplete
            : translate(context, 'Completed automatically')
        : quest.checkedAtMonthEnd
            ? translate(context, 'Checked at month-end')
            : '${quest.progress} / ${quest.target}';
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
                    value: quest.complete
                        ? 1
                        : (quest.progress / quest.target).clamp(0.0, 1.0),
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
                if (isLesson && !quest.complete) ...[
                  const SizedBox(height: 12),
                  TutorialPointer(active:guide,child:FilledButton.tonalIcon(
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
    if (rule == null) return const SizedBox.shrink();
    final strings = appStrings(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final entry in rule.gaps.entries)
        Text(strings.shopNeedRemaining(
            translate(context, entry.key.label), ringgit(entry.value))),
      if (rule.shortfall > 0)
        Text(strings.netShortfall(ringgit(rule.shortfall))),
      if (rule.needsIncome)
        const AppText('Monthly income is needed for this savings goal.'),
      if (!rule.needsIncome && rule.shortfall == 0 && rule.gaps.isEmpty)
        const AppText('On track before surprise expenses'),
    ]);
  }
}
