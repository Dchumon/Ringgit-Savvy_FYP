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
    final guideQuestIndex = TutorialTargets.pointsTo(context, TutorialTarget.quest)
        ? quests.indexWhere((quest) => quest.checkedAtMonthEnd && !quest.complete)
        : -1;
    return ListView(
      padding: const EdgeInsets.only(bottom: 30),
      children: [
        SectionTitle(appStrings(context).quests2(translate(context, (player.isMinor ? 'Youth' : player.tier.name).toString())),
            subtitle:
                'Progress updates as you browse, shop, and finish a month.'),
        ...quests.asMap().entries.map((entry) {
          final quest = entry.value;
          return Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TutorialPointer(active: entry.key == guideQuestIndex, child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: quest.complete
                              ? const Color(0xFF178657)
                              : Theme.of(context).colorScheme.primaryContainer),
                      child: Icon(
                          quest.complete
                              ? Icons.check_rounded
                              : Icons.star_rounded,
                          color: quest.complete ? Colors.white : null),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Row(children: [
                            Expanded(
                                child: AppText(quest.title,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w900))),
                            Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 3),
                                decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondaryContainer,
                                    borderRadius: BorderRadius.circular(99)),
                                child: const AppText('XP quest',
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w900)))
                          ]),
                          const SizedBox(height: 4),
                          AppText(quest.description),
                          QuestBudgetHint(controller: controller, player: player, quest: quest,
                              routineNet: controller.engine.projectedShoppingNet(player) + player.earlyDebtSettlements),
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                              value: quest.progress / quest.target,
                              minHeight: 8,
                              borderRadius: BorderRadius.circular(99)),
                          const SizedBox(height: 5),
                          Row(children: [
                            Expanded(
                                child: AppText(
                                    quest.complete
                                        ? quest.id == lessonId
                                            ? appStrings(context).lessonComplete
                                            : 'Completed automatically'
                                        : quest.checkedAtMonthEnd
                                            ? 'Checked at month-end'
                                            : appStrings(context)
                                                .waitingForMatchingAction(
                                                    quest.progress.toString(),
                                                    quest.target.toString()),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium)),
                            AppText('+${quest.rewardXp} XP',
                                style: TextStyle(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                    fontWeight: FontWeight.w900))
                          ]),
                          if (quest.id == lessonId && !quest.complete)
                            TextButton(
                              onPressed: () => showShoppingLesson(context,
                                  controller, ShopScreen.catalogForAge(player.age)),
                              child: Text(appStrings(context).lessonOpen),
                            ),
                        ])),
                  ]),
                ),
              )),
            );
        }),
      ],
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
    final rule = controller.engine.questRequirements(player, quest.id, routineNet);
    if (rule == null) return const SizedBox.shrink();
    final strings = appStrings(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (final entry in rule.gaps.entries)
        Text(strings.shopNeedRemaining(translate(context, entry.key.label), ringgit(entry.value))),
      if (rule.shortfall > 0) Text(strings.netShortfall(ringgit(rule.shortfall))),
      if (rule.needsIncome) const AppText('Monthly income is needed for this savings goal.'),
      if (!rule.needsIncome && rule.shortfall == 0 && rule.gaps.isEmpty)
        const AppText('On track before surprise expenses'),
    ]);
  }
}
