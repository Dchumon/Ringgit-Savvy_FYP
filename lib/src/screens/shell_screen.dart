import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../models.dart';
import '../widgets/achievement_board.dart';
import '../widgets/career_reaction.dart';
import '../widgets/common.dart';
import '../widgets/month_recap.dart';
import '../widgets/shopping_impact.dart';
import '../widgets/household_wellbeing.dart';
import '../widgets/tutorial_pointer.dart';
import 'assets_screen.dart';
import 'education_screen.dart';
import 'budget_screen.dart';
import 'help_screen.dart';
import 'home_screen.dart';
import 'history_screen.dart';
import 'quests_screen.dart';
import 'settings_screen.dart';
import 'shop_screen.dart';
import 'shopping_plan.dart';

enum _PromotionAction { accept, decline, continueMonth }

class ShellScreen extends StatefulWidget {
  const ShellScreen({
    super.key,
    required this.controller,
    this.tutorialGuide,
    this.tutorialTab,
    this.onTutorialExit,
    this.practiceEvent,
    this.onPracticeMonthEnded,
  });
  final GameController controller;
  final Widget? tutorialGuide;
  final int? tutorialTab;
  final VoidCallback? onTutorialExit;
  final LifeEvent? practiceEvent;
  final Future<void> Function(PlayerState, MonthResult)? onPracticeMonthEnded;

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  var _shopKey = GlobalKey<ShopScreenState>();
  int? _basketMonth;
  bool _endingMonth = false;
  int? _lastTab;

  GameController get controller => widget.controller;
  Widget? get tutorialGuide => widget.tutorialGuide;
  int? get tutorialTab => widget.tutorialTab;
  VoidCallback? get onTutorialExit => widget.onTutorialExit;

  @override
  void didUpdateWidget(covariant ShellScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != controller) {
      _basketMonth = null;
      _endingMonth = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    // A checkout message from the Shop must not cover Home's fixed action.
    if (_lastTab != null && _lastTab != controller.selectedTab) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) ScaffoldMessenger.of(context).removeCurrentSnackBar();
      });
    }
    _lastTab = controller.selectedTab;
    if (_basketMonth != player.month) {
      _basketMonth = player.month;
      _shopKey = GlobalKey<ShopScreenState>();
    }
    if (player.education.needsChoice) {
      return EducationChoiceScreen(
        controller: controller,
        actions: [
          if (onTutorialExit != null)
            TextButton(
              onPressed: onTutorialExit,
              child: Text(appStrings(context).exitTutorial),
            )
          else
            SettingsButton(controller: controller),
        ],
      );
    }
    final activeQuests = controller.engine.currentQuests(player).where((q) => !q.complete).length;
    final pages = [
      HomeScreen(controller: controller, onEndMonth: () => _endMonth(context)),
      BudgetScreen(controller: controller),
      ShopScreen(key: _shopKey, controller: controller),
      QuestsScreen(controller: controller),
      AssetsScreen(controller: controller),
    ];
    final gamePages =
        IndexedStack(index: controller.selectedTab, children: [
          for (final (index, page) in pages.indexed)
            TickerMode(
                enabled: index == controller.selectedTab,
                child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                        constraints: BoxConstraints(
                            maxWidth: switch (index) {
                              1 => 1080,
                              2 => 1180,
                              4 => 840,
                              _ => double.infinity,
                            }),
                        child: page))),
        ]);
    Widget tabIcon(int index, IconData icon) => TutorialPointer(
          active: tutorialTab == index,
          child: Icon(icon),
        );
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: onTutorialExit == null,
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
          if (onTutorialExit != null && tutorialGuide == null)
            TextButton(
              onPressed: onTutorialExit,
              child: const AppText('Exit tutorial'),
            ),
          if (onTutorialExit == null) ...[
            SettingsButton(controller: controller),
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
          : LayoutBuilder(
              builder: (context, constraints) => constraints.maxHeight < 360 && constraints.maxWidth >= 650
                  ? Row(children: [
                      Expanded(flex: 2, child: SingleChildScrollView(primary: false, child: tutorialGuide!)),
                      Expanded(flex: 3, child: gamePages),
                    ])
                  : Column(children: [
                ConstrainedBox(
                  constraints:
                      BoxConstraints(maxHeight: constraints.maxHeight * .5),
                  child: SingleChildScrollView(
                    primary: false,
                    child: tutorialGuide!,
                  ),
                ),
                Expanded(child: gamePages),
              ]),
            ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: controller.selectedTab,
        onDestinationSelected: controller.setTab,
        destinations: [
          NavigationDestination(
              icon: tabIcon(0, Icons.space_dashboard_outlined),
              selectedIcon: Icon(Icons.space_dashboard_rounded),
              label: translate(context, 'Home')),
          NavigationDestination(
              icon: tabIcon(1, Icons.receipt_long_rounded),
              label: translate(context, 'Spending')),
          NavigationDestination(
              icon: tabIcon(2, Icons.storefront_outlined),
              selectedIcon: Icon(Icons.storefront_rounded),
              label: translate(context, 'Shop')),
          NavigationDestination(
              icon: Badge.count(count: activeQuests, isLabelVisible: activeQuests > 0, child: tabIcon(3, Icons.star_outline_rounded)),
              selectedIcon: Icon(Icons.flag_rounded),
              label: translate(context, 'Quests')),
          NavigationDestination(
              icon: tabIcon(4, Icons.key_outlined),
              selectedIcon: Icon(Icons.key_rounded),
              label: translate(context, 'Assets')),
        ],
      ),
    );
  }

  Future<int?> _chooseScenario(BuildContext context, LifeEvent event,
          {required double projectedNet}) {
    final options = [
      for (final (index, choice) in event.choices.indexed)
        (index, choice, controller.player!.settleEvent(event.resolve(index))),
    ];
    return showDialog<int>(
        context: context,
        barrierDismissible: false,
        builder: (context) => PopScope(
          canPop: widget.practiceEvent != null,
          child: AlertDialog(
            icon: Icon(event.icon == 'laptop' ? Icons.laptop_mac_rounded : Icons.event_rounded),
            title: AppText(event.title),
            scrollable: true,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppText(event.description),
                const SizedBox(height: 8),
                Text(appStrings(context).practiceNetBeforeEvent(ringgit(projectedNet)),
                    style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 16),
                for (final (index, choice, preview) in options)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: OutlinedButton(
                      key: ValueKey('scenario-choice-$index'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () => Navigator.of(context).pop(index),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          children: [
                            AppText(choice.label, textAlign: TextAlign.center,
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                            if (preview.covered > 0) ...[
                              Text(appStrings(context).coverBefore(ringgit(money(preview.cost + preview.covered)), ringgit(preview.covered)),
                                  textAlign: TextAlign.center),
                              Text(appStrings(context).coverChoice(ringgit(preview.cost)),
                                  style: const TextStyle(fontWeight: FontWeight.bold)),
                            ] else
                              Text(ringgit(preview.cost)),
                            Text(
                              appStrings(context).practiceNetAfterChoice(
                                  ringgit(projectedNet - preview.cost)),
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: projectedNet < preview.cost
                                      ? Theme.of(context).colorScheme.error : null),
                            ),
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
                            if (choice.followUp != FollowUp.none)
                              EventReminder(choice.followUp, appStrings(context).townNext),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            actions: widget.practiceEvent == null
                ? null
                : [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(appStrings(context).practiceBackToPlan),
                    ),
                    _exitPracticeButton(context),
                  ],
          ),
        ),
      );
  }

  Widget _exitPracticeButton(BuildContext dialog) => TextButton(
        onPressed: () {
          Navigator.pop(dialog);
          onTutorialExit?.call();
        },
        child: Text(appStrings(dialog).exitTutorial),
      );

  Future<void> _endMonth(BuildContext context) async {
    if (_endingMonth) return;
    if (controller.utilityBillOutstanding > 0) {
      showMessage(
          context, 'Pay your utility receipt on Home before ending the month.');
      return;
    }
    _endingMonth = true;
    try {
      await _confirmAndCloseMonth(context);
    } finally {
      _endingMonth = false;
    }
  }

  Future<bool> _showPromotionOffer(
    BuildContext context,
    PlayerState player,
    TierPromotionOffer offer, {
    required bool beforeMonthEnd,
  }) async {
    final strings = appStrings(context);
    final action = await showDialog<_PromotionAction>(
      context: context,
      builder: (dialog) => AlertDialog(
        icon: const Icon(Icons.trending_up_rounded),
        title: Text(strings.careerOfferHeading),
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (beforeMonthEnd) ...[
              Text(strings.monthEndPendingPromotion),
              const SizedBox(height: 12),
            ],
            AppText(offer.occupation),
            Text(strings.tierPromotionPay(
              ringgit(player.mainIncome), ringgit(offer.salary),
            )),
            Text('${strings.payAfter} · ${ringgit(player.takeHome)} → ${ringgit(player.takeHomeWithOffer(offer))}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, _PromotionAction.continueMonth),
            child: Text(beforeMonthEnd
                ? strings.monthEndContinueAnyway
                : strings.monthEndDecideLater),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialog, _PromotionAction.decline),
            child: Text(strings.declineTierPromotion),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, _PromotionAction.accept),
            child: Text(strings.acceptTierPromotion),
          ),
        ],
      ),
    );
    if (!context.mounted || !identical(controller.player, player)) return false;
    if (action == _PromotionAction.accept) {
      acceptPromotion(context, controller, offer);
    } else if (action == _PromotionAction.decline) {
      controller.respondToPromotion(offer, accept: false);
    }
    return action == _PromotionAction.continueMonth;
  }

  Future<void> _confirmAndCloseMonth(BuildContext context) async {
    final player = controller.player!;
    final shop = _shopKey.currentState;
    final itemCount = shop?.unpaidItemCount ?? 0;
    if (itemCount > 0) {
      final strings = appStrings(context);
      final continueWithoutBasket = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          icon: const Icon(Icons.shopping_cart_outlined),
          title: Text(strings.monthEndBasketTitle),
          content: Text(strings.monthEndBasketDetails(itemCount)),
          actions: [
            if (onTutorialExit != null) _exitPracticeButton(dialog),
            TextButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(strings.monthEndContinueAnyway),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: Text(strings.monthEndReviewBasket),
            ),
          ],
        ),
      );
      if (!context.mounted || !identical(controller.player, player)) return;
      if (continueWithoutBasket == false) {
        controller.setTab(2);
        await WidgetsBinding.instance.endOfFrame;
        if (context.mounted && identical(controller.player, player)) {
          await _shopKey.currentState?.openBasket();
        }
      }
      if (continueWithoutBasket != true) return;
    }

    if (!context.mounted || !identical(controller.player, player)) return;
    final existingOffer = player.availablePromotion;
    if (widget.practiceEvent == null && existingOffer != null) {
      final proceed = await _showPromotionOffer(
        context, player, existingOffer, beforeMonthEnd: true,
      );
      if (!proceed || !context.mounted || !identical(controller.player, player)) {
        return;
      }
    }

    final previousTier = player.tier;
    final event = widget.practiceEvent ?? controller.engine.rollEvent(player);
    LifeEvent resolvedEvent = event;
    if (event.choices.isNotEmpty) {
      final choice = await _chooseScenario(context, event,
          projectedNet: controller.engine.projectedShoppingNet(player));
      if (choice == null ||
          !context.mounted ||
          !identical(controller.player, player)) {
        return;
      }
      resolvedEvent = event.resolve(choice);
    }
    final result = await controller.endMonth(resolvedEvent: resolvedEvent);
    if (!context.mounted) return;
    if (widget.onPracticeMonthEnded case final showPracticeRecap?) {
      await showPracticeRecap(player, result);
      return;
    }
    final nextPlayer = controller.player!;
    final wellbeing = nextPlayer.wellbeing;
    final promotionOffer = nextPlayer.availablePromotion;
    final newOffer = promotionOffer != null && !identical(promotionOffer, existingOffer)
        ? promotionOffer : null;
    final shoppingGoal = controller.engine.shoppingSavingsGoal(player);
    final featuredIds = ShoppingSituation.forMonth(player).itemIds;
    final featuredSpending = player.purchases
        .where((purchase) => featuredIds.contains(purchase.itemId))
        .fold<double>(0, (total, purchase) => total + purchase.total);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          clipBehavior: Clip.antiAlias,
          insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
          contentPadding: EdgeInsets.zero,
          scrollable: true,
          content: SizedBox(width: 480, child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RecapHeader(result: result, avatarId: nextPlayer.avatarId, wellbeing: wellbeing),
              Padding(padding: const EdgeInsets.all(14), child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                RecapTotals(result: result),
                if (result.newMilestones.isNotEmpty) AchievementRecap(result.newMilestones),
                if (result.wellbeingXpAdjustment != 0)
                  _ResultRow('Wellbeing XP adjustment', '${signedPoints(result.wellbeingXpAdjustment)} XP'),
                if (result.unmetEssentials.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  RecapPanel(tint: const Color(0xffa2620c), icon: Icons.shopping_basket_rounded,
                    label: appStrings(context).recapEssentials, child: Column(children: [
                      for (final entry in controller.engine.essentialGapsFor(player).entries)
                        if (entry.value > 0) _ResultRow(entry.key.label, ringgit(entry.value)),
                      Text(appStrings(context).balanceMissing),
                    ])),
                ],
                const SizedBox(height: 10),
                HouseholdWellbeingPanel(
                    wellbeing: wellbeing, previous: player.wellbeing),
                if (result.balanceChange + player.earlyDebtSettlements < -0.005)
                  Text(appStrings(context).balanceShort),
                if (player.workloadStress > 0) WorkloadRecap(player),
                if (player.lacksShelter) const AppText('Unstable housing reduced Health and Joy and increased Stress.'),
                if (player.lacksTransport) const AppText('Unreliable transport increased Stress and reduced Joy.'),
                const SizedBox(height: 10),
                Card(margin: EdgeInsets.zero, child: ExpansionTile(
                  leading: const Icon(Icons.flag_rounded),
                  title: AppText(result.unfinishedQuests.isEmpty ? 'Quests fulfilled' : 'Unfinished quests'),
                  subtitle: Text(appStrings(context).recapQuestCount(
                    '${result.questsCompleted}', '${result.questsCompleted + result.unfinishedQuests.length}')),
                  enabled: result.unfinishedQuests.isNotEmpty,
                  children: [for (final title in result.unfinishedQuests)
                    ListTile(dense: true, leading: const Icon(Icons.radio_button_unchecked, size: 16),
                      title: AppText(title), subtitle: switch (player.quests.where((q) => q.title == title).firstOrNull) {
                        final quest? => QuestBudgetHint(controller: controller, player: player, quest: quest, routineNet: result.balanceChange + player.earlyDebtSettlements),
                        null => null,
                      }),
                  ],
                )),
                const SizedBox(height: 10),
                for (final label in ['Tuition', 'PTPTN repayment', 'Insurance premiums'])
                  if (result.actualExpenses.containsKey(label))
                    _ResultRow(label, ringgit(result.actualExpenses[label]!)),
                if (result.loanPayments > 0)
                  _ResultRow('Loan repayments', ringgit(result.loanPayments)),
                if (player.earlyDebtSettlements > 0)
                  _ResultRow(earlyDebtSettlementsLabel, ringgit(player.earlyDebtSettlements)),
                if (player.payslip.deductions > 0) ...[
                  _ResultRow(appStrings(context).payDeduct, ringgit(-player.payslip.deductions)),
                  _ResultRow(appStrings(context).payIncome, ringgit(player.takeHome)),
                ],
                if (player.diningCharges > 0)
                  _ResultRow(appStrings(context).recapDining, ringgit(player.diningCharges)),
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
                const SizedBox(height: 10),
                RecapPanel(tint: const Color(0xffa24858), icon: Icons.event_note_rounded,
                  label: translate(context, result.event.title), child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start, children: [
                      if (player.dueEffect != FollowUp.none) ...[
                        EventReminder(player.dueEffect, appStrings(context).townPrior, completed: true),
                        const SizedBox(height: 8),
                      ],
                      AppText(result.event.description),
                      if (result.event.covered > 0) ...[
                        _ResultRow(appStrings(context).coverBill, ringgit(result.event.cost + result.event.covered)),
                        _ResultRow(appStrings(context).coverPaid, ringgit(result.event.covered)),
                        _ResultRow(appStrings(context).coverShare, ringgit(result.event.cost)),
                      ] else ...[
                        if (result.event.cost != 0) Text(ringgit(result.event.cost),
                          style: const TextStyle(fontWeight: FontWeight.w900)),
                        if (result.event.risk != null && result.event.cost > 0)
                          Text(appStrings(context).coverUninsured)
                        else if (player.premiums > 0)
                          Text(appStrings(context).coverNone),
                      ],
                      if (result.event.followUp != FollowUp.none)
                        EventReminder(result.event.followUp, appStrings(context).townNext),
                  ])),
                if (player.shopEffect != noChange) ...[
                  const SizedBox(height: 10),
                  Text(appStrings(context).townBenefits),
                  MeterChanges(player.shopEffect),
                ],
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
                      ringgit(controller.player!.mainIncome)),
                ],
                if (result.employmentNotice != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    result.employmentNotice == EmploymentNotice.warning
                        ? '${appStrings(context).jobWarningDetails} ${appStrings(context).balanceWarning}'
                        : appStrings(context).jobDismissalDetails,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ],
              ])),
            ])),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(context),
              child: const AppText('Continue'),
            )
          ],
        );
      },
    );
    if (!context.mounted || !identical(controller.player, nextPlayer)) return;
    if (nextPlayer.bankBalance >= 0) {
      if (newOffer != null) {
        await _showPromotionOffer(context, nextPlayer, newOffer, beforeMonthEnd: false);
      }
      return;
    }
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
          const SizedBox(width: 8),
          Flexible(child: Text(value, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w900)))
        ]),
      );
}
