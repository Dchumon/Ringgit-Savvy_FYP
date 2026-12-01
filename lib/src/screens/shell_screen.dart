import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../color_theme.dart';
import '../widgets/common.dart';
import '../widgets/household_wellbeing.dart';
import 'assets_screen.dart';
import 'education_screen.dart';
import 'budget_screen.dart';
import 'help_screen.dart';
import 'home_screen.dart';
import 'history_screen.dart';
import 'quests_screen.dart';
import 'shop_screen.dart';
import 'shopping_plan.dart';

class ShellScreen extends StatelessWidget {
  const ShellScreen({
    super.key,
    required this.controller,
    this.tutorialGuide,
    this.onTutorialExit,
    this.onTutorialFinished,
    this.canEndPracticeMonth = false,
    this.onAssetOpened,
  });
  final GameController controller;
  final Widget? tutorialGuide;
  final VoidCallback? onTutorialExit;
  final VoidCallback? onTutorialFinished;
  final bool canEndPracticeMonth;
  final VoidCallback? onAssetOpened;

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    if (player.education.needsChoice) {
      return EducationChoiceScreen(controller: controller);
    }
    final pages = [
      HomeScreen(controller: controller, onEndMonth: () => _endMonth(context)),
      BudgetScreen(controller: controller),
      ShopScreen(key: ValueKey(player.month), controller: controller),
      QuestsScreen(controller: controller),
      AssetsScreen(controller: controller, onAssetOpened: onAssetOpened),
    ];
    final gamePages =
        IndexedStack(index: controller.selectedTab, children: pages);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        titleSpacing: 18,
        title: Row(children: [
          Flexible(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Image.asset(
                  'assets/images/ringgit_savvy_logo.png',
                  width: 100,
                  height: 42,
                  fit: BoxFit.contain,
                  alignment: Alignment.centerLeft,
                  semanticLabel: translate(context, 'Ringgit Savvy'),
                ),
                AppText(
                    appStrings(context).month(
                        translate(context, (player.month).toString()),
                        translate(context, (player.tier.label).toString())),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelSmall),
              ])),
        ]),
        actions: [
          if (onTutorialExit != null)
            TextButton(
              onPressed: onTutorialExit,
              child: const AppText('Exit tutorial'),
            )
          else ...[
            LanguageButton(onSelected: controller.setLanguage),
            IconButton(
              tooltip: translate(context, 'Reset progress'),
              onPressed: () => _resetProgress(context),
              icon: const Icon(Icons.restart_alt_rounded),
            ),
            PopupMenuButton<String>(
              tooltip: translate(context, 'Color theme'),
              icon: const Icon(Icons.palette_outlined),
              onSelected: (value) {
                if (value == 'brightness') {
                  controller.setTheme(!player.themeDark);
                } else {
                  controller.setColorTheme(AppColorTheme.fromJson(value));
                }
              },
              itemBuilder: (context) => [
                for (final theme in AppColorTheme.values)
                  CheckedPopupMenuItem<String>(
                    value: theme.name,
                    checked: player.colorTheme == theme,
                    child: Row(children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: theme.swatch,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Theme.of(context).colorScheme.outline),
                        ),
                      ),
                      const SizedBox(width: 12),
                      AppText(theme.label),
                    ]),
                  ),
                const PopupMenuDivider(),
                CheckedPopupMenuItem<String>(
                  value: 'brightness',
                  checked: player.themeDark,
                  child: const AppText('Dark mode'),
                ),
              ],
            ),
            IconButton(
              tooltip: translate(context, 'Spending history'),
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => HistoryScreen(controller: controller),
              )),
              icon: const Icon(Icons.history_rounded),
            ),
            PopupMenuButton<String>(
              tooltip: translate(context, 'Account'),
              icon: const Icon(Icons.account_circle_outlined),
              onSelected: (value) {
                if (value == 'leave') controller.leaveSession();
              },
              itemBuilder: (context) => [
                PopupMenuItem<String>(
                  enabled: false,
                  child: AppText(controller.guestMode
                      ? 'Playing as guest'
                      : controller.repository.currentUser?.email ?? 'Account'),
                ),
                PopupMenuItem<String>(
                  value: 'leave',
                  child: AppText(
                      controller.guestMode ? 'Exit guest game' : 'Log out'),
                ),
              ],
            ),
            IconButton(
                tooltip: translate(context, 'How to play'),
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => HelpScreen(controller: controller))),
                icon: const Icon(Icons.help_outline_rounded)),
          ],
          const SizedBox(width: 8),
        ],
      ),
      body: tutorialGuide == null
          ? gamePages
          : Column(children: [tutorialGuide!, Expanded(child: gamePages)]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.selectedTab,
        onDestinationSelected: controller.setTab,
        destinations: [
          NavigationDestination(
              icon: Icon(Icons.space_dashboard_outlined),
              selectedIcon: Icon(Icons.space_dashboard_rounded),
              label: translate(context, 'Home')),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_rounded),
              label: translate(context, 'Spending')),
          NavigationDestination(
              icon: Icon(Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront_rounded),
              label: translate(context, 'Shop')),
          NavigationDestination(
              icon: Icon(Icons.flag_outlined),
              selectedIcon: Icon(Icons.flag_rounded),
              label: translate(context, 'Quests')),
          NavigationDestination(
              icon: Icon(Icons.key_outlined),
              selectedIcon: Icon(Icons.key_rounded),
              label: translate(context, 'Assets')),
        ],
      ),
    );
  }

  Future<void> _resetProgress(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.restart_alt_rounded),
        title: const AppText('Reset progress?'),
        content: AppText(controller.guestMode
            ? 'Return to household setup and start again. Your current household progress will be lost.'
            : 'Return to household setup. Starting a new household will replace your saved game. Your account and past spending history will be kept.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const AppText('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const AppText('Reset progress'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      await controller.restart();
    }
  }

  Future<int?> _chooseScenario(BuildContext context, LifeEvent event) =>
      showDialog<int>(
        context: context,
        barrierDismissible: false,
        builder: (context) => PopScope(
          canPop: false,
          child: AlertDialog(
            icon: const Icon(Icons.casino_rounded),
            title: AppText(event.title),
            scrollable: true,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppText(event.description),
                const SizedBox(height: 16),
                for (final (index, choice) in event.choices.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: OutlinedButton(
                      key: ValueKey('scenario-choice-$index'),
                      onPressed: () => Navigator.of(context).pop(index),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            AppText(choice.label, textAlign: TextAlign.center),
                            Text(ringgit(choice.cost)),
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 10,
                              children: [
                                for (final (label, delta) in [
                                  ('Health', choice.wellbeing.health),
                                  ('Stress', choice.wellbeing.stress),
                                  ('Joy', choice.wellbeing.joy),
                                ])
                                  if (delta != 0)
                                    Text('${translate(context, label)} ${signedPoints(delta)}'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );

  Future<void> _endMonth(BuildContext context) async {
    if (onTutorialFinished != null && !canEndPracticeMonth) {
      showMessage(
          context, 'Follow the tutorial steps before ending the month.');
      return;
    }
    if (controller.utilityBillOutstanding > 0) {
      showMessage(
          context, 'Pay your utility receipt on Home before ending the month.');
      return;
    }
    final player = controller.player!;
    final previousTier = player.tier;
    final event = controller.engine.rollEvent(player);
    LifeEvent resolvedEvent = event;
    if (event.choices.isNotEmpty) {
      final choice = await _chooseScenario(context, event);
      if (choice == null ||
          !context.mounted ||
          !identical(controller.player, player)) {
        return;
      }
      resolvedEvent = event.resolve(choice);
    }
    final result = await controller.endMonth(resolvedEvent: resolvedEvent);
    if (!context.mounted) return;
    final wellbeing = controller.player!.wellbeing;
    final shoppingGoal = controller.engine.shoppingSavingsGoal(player);
    final featuredIds = ShoppingSituation.forMonth(player).itemIds;
    final featuredSpending = player.purchases
        .where((purchase) => featuredIds.contains(purchase.itemId))
        .fold<double>(0, (total, purchase) => total + purchase.total);
    final acknowledged = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: onTutorialFinished == null,
        child: AlertDialog(
          icon: Icon(
              result.positive
                  ? Icons.celebration_rounded
                  : Icons.monitor_heart_outlined,
              size: 44),
          title: AppText(
              result.positive ? 'Month complete!' : 'A difficult month'),
          scrollable: true,
          content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ResultRow('Budget Score', '${result.score}/100'),
                _ResultRow('Quests fulfilled', '${result.questsCompleted}'),
                _ResultRow('XP gained', '+${result.xpGained} XP'),
                if (result.wellbeingXpAdjustment != 0)
                  _ResultRow('Wellbeing XP adjustment', '${signedPoints(result.wellbeingXpAdjustment)} XP'),
                _ResultRow('Net for the month', ringgit(result.balanceChange)),
                const SizedBox(height: 12),
                HouseholdWellbeingPanel(
                    wellbeing: wellbeing, previous: player.wellbeing),
                if (result.unfinishedQuests.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  AppText(
                    'Unfinished quests',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  for (final title in result.unfinishedQuests)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text('• ${translate(context, title)}'),
                    ),
                ],
                for (final label in ['Tuition', 'PTPTN repayment'])
                  if (result.actualExpenses.containsKey(label))
                    _ResultRow(label, ringgit(result.actualExpenses[label]!)),
                if (result.loanPayments > 0)
                  _ResultRow('Loan repayments', ringgit(result.loanPayments)),
                if (player.earlyDebtSettlements > 0)
                  _ResultRow(earlyDebtSettlementsLabel, ringgit(player.earlyDebtSettlements)),
                if (result.unmetEssentials.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  AppText(appStrings(context)
                      .monthlyEssentialTargetsStillToCover(translate(
                          context,
                          (result.unmetEssentials
                                  .map((label) => translate(context, label))
                                  .join(', '))
                              .toString()))),
                ],
                if (player.purchaseTotal > 0 || player.monthlyIncome > 0) ...[
                  const SizedBox(height: 10),
                  Text(appStrings(context)
                      .shopRecapSpent(ringgit(player.purchaseTotal - player.earlyDebtSettlements))),
                  if (featuredSpending > 0)
                    Text(appStrings(context)
                        .shopRecapChoice(ringgit(featuredSpending))),
                  if (result.balanceChange < -.005)
                    Text(appStrings(context)
                        .shopRecapUsedSavings(ringgit(-result.balanceChange)))
                  else if (shoppingGoal > 0)
                    Text(result.balanceChange + 1e-8 >= shoppingGoal
                        ? appStrings(context)
                            .shopRecapGoalMet(ringgit(shoppingGoal))
                        : appStrings(context).shopRecapGoalMissed(
                            ringgit(shoppingGoal - result.balanceChange))),
                ],
                const Divider(height: 26),
                AppText(appStrings(context).message2(
                    translate(context, (result.event.title).toString()),
                    translate(context, (result.event.description).toString()),
                    translate(
                        context, (ringgit(result.event.cost)).toString()))),
                if (result.tierMessage != null) ...[
                  const SizedBox(height: 10),
                  AppText(
                      tierChangeText(context, previousTier, controller.player!),
                      style: const TextStyle(fontWeight: FontWeight.w800))
                ],
                if (result.careerPromotion) ...[
                  const SizedBox(height: 10),
                  const AppText('Career promotion'),
                  AppText(controller.player!.occupation),
                  _ResultRow('New monthly salary',
                      ringgit(controller.player!.monthlyIncome)),
                ],
                if (result.employmentNotice != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    result.employmentNotice == EmploymentNotice.warning
                        ? appStrings(context).jobWarningDetails
                        : appStrings(context).jobDismissalDetails,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ],
              ]),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: AppText(
                onTutorialFinished == null ? 'Continue' : 'Finish tutorial',
              ),
            )
          ],
        ),
      ),
    );
    if (!context.mounted) return;
    if (onTutorialFinished != null && acknowledged == true) {
      onTutorialFinished!();
      return;
    }
    if (onTutorialFinished != null) return;
    if (controller.player!.bankBalance >= 0) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.warning_amber_rounded, size: 48),
        title: const AppText('Game over: bankrupt'),
        content: const AppText(
            'Your bank balance fell below RM 0. On your next run, prioritize essentials, track spending against income, and leave room for instalments and emergencies.'),
        actions: [
          FilledButton(
              onPressed: () {
                Navigator.pop(context);
                controller.restart();
              },
              child: const AppText('Start again'))
        ],
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow(this.label, this.value);
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Expanded(child: AppText(label)),
          AppText(value, style: const TextStyle(fontWeight: FontWeight.w900))
        ]),
      );
}
