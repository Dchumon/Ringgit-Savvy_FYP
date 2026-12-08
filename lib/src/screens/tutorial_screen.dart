import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../services/repository.dart';
import '../widgets/common.dart';
import '../widgets/household_wellbeing.dart';
import '../widgets/month_recap.dart';
import '../widgets/tutorial_guide_card.dart';
import '../widgets/tutorial_pointer.dart';
import 'shell_screen.dart';

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({
    super.key,
    required this.age,
    this.avatarId = 'malay_male',
    this.partTimeJob, this.startingProfile,
    required this.tier,
    required this.career,
    required this.careerLevel,
    this.privateSchool = false,
    this.isReplay = false,
  });

  final int age;
  final PlayerState? startingProfile; final PartTimeJob? partTimeJob;
  final String avatarId;
  final HouseholdTier tier;
  final CareerPath career;
  final CareerLevel careerLevel;
  final bool privateSchool;
  final bool isReplay;

  static Future<void> replay(BuildContext context, PlayerState player) =>
      Navigator.of(context).push<void>(MaterialPageRoute(
        builder: (_) => TutorialScreen(
          avatarId: player.avatarId,
          partTimeJob: player.partTimeJob,
          age: player.age,
          tier: player.tier,
          career: player.careerPath,
          careerLevel: player.careerLevel,
          privateSchool: player.education.privateInstitution,
          isReplay: true,
        ),
      ));

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _PracticeRecap extends StatelessWidget {
  const _PracticeRecap({
    required this.before,
    required this.attempt,
    required this.previous,
  });

  final PlayerState before;
  final _Attempt attempt;
  final _Attempt? previous;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final result = attempt.result;
    final wellbeing = attempt.wellbeing;
    final gaps = result.unmetEssentials;
    final routineNet = result.balanceChange + before.earlyDebtSettlements;
    final nextTry = gaps.isNotEmpty
        ? strings.practiceRetryEssentials
        : routineNet < 0
            ? strings.practiceRetryShortfall
            : strings.practiceRetryChoice;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RecapHeader(result: result),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              RecapTotals(result: result), if (before.workloadStress > 0) WorkloadRecap(before),
              const SizedBox(height: 10),
              RecapPanel(
                tint: const Color(0xff137353),
                icon: Icons.lightbulb_outline_rounded,
                label: strings.practiceWhyResult,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (gaps.isNotEmpty)
                      Text(strings.practiceRecapGaps(gaps
                          .map((label) => translate(context, label))
                          .join(', ')))
                    else if (!before.isMinor)
                      Text(strings.practiceRecapNeedsMet),
                    Text(routineNet < 0
                        ? strings.practiceRecapShortfall
                        : strings.practiceRecapWithinIncome),
                    if (result.questsCompleted > 0)
                      Text(strings.practiceRecapQuests),
                    if (before.lacksShelter) Text(strings.shelterResult),
                    if (before.lacksTransport) Text(strings.commuteResult),
                    const SizedBox(height: 8),
                    Text(nextTry,
                        style: Theme.of(context).textTheme.labelLarge),
                  ],
                ),
              ),
              if (previous case final last?) ...[
                const SizedBox(height: 10),
                RecapPanel(
                  tint: const Color(0xff643e96),
                  icon: Icons.compare_arrows_rounded,
                  label: strings.practiceSinceLastAttempt,
                  child: Wrap(
                    spacing: 14,
                    runSpacing: 4,
                    children: [
                      for (final (label, change) in [
                        (strings.budgetScore, result.score - last.result.score),
                        (
                          strings.health,
                          wellbeing.health - last.wellbeing.health
                        ),
                        (
                          strings.wellbeingStress,
                          wellbeing.stress - last.wellbeing.stress
                        ),
                        (
                          strings.wellbeingJoy,
                          wellbeing.joy - last.wellbeing.joy
                        ),
                      ])
                        Text('$label ${signedPoints(change)}'),
                      Text(
                          '${strings.netForTheMonth} ${ringgit(result.balanceChange - last.result.balanceChange)}'),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 10),
              HouseholdWellbeingPanel(
                wellbeing: wellbeing,
                previous: before.wellbeing,
              ),
              const SizedBox(height: 10),
              RecapPanel(
                tint: const Color(0xffa24858),
                icon: Icons.event_note_rounded,
                label: translate(context, result.event.title),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(result.event.description),
                    Text(ringgit(result.event.cost),
                        style: const TextStyle(fontWeight: FontWeight.w900)),
                    Wrap(
                      spacing: 10,
                      children: [
                        for (final (label, change) in [
                          (strings.health, result.event.wellbeing.health),
                          (
                            strings.wellbeingStress,
                            result.event.wellbeing.stress
                          ),
                          (strings.wellbeingJoy, result.event.wellbeing.joy),
                        ])
                          if (change != 0)
                            Text('$label ${signedPoints(change)}'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              ExpansionTile(
                leading: const Icon(Icons.flag_rounded),
                title: Text(strings.quests),
                subtitle: Text(strings.recapQuestCount(
                    '${result.questsCompleted}',
                    '${result.questsCompleted + result.unfinishedQuests.length}')),
                enabled: result.unfinishedQuests.isNotEmpty,
                children: [
                  for (final title in result.unfinishedQuests)
                    ListTile(dense: true, title: AppText(title)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _TutorialStep {
  home(0, 'Home', TutorialTarget.balance),
  shop(2, 'Shop', TutorialTarget.shop),
  spending(1, 'Spending', TutorialTarget.purchases),
  quests(3, 'Quests', TutorialTarget.quest),
  assets(4, 'Assets', TutorialTarget.asset),
  endMonth(0, 'Home', TutorialTarget.endMonth);

  const _TutorialStep(this.tab, this.label, this.target);
  final int tab;
  final String label;
  final TutorialTarget target;
}

enum _RecapAction { retry, finish }

typedef _Attempt = ({MonthResult result, HouseholdWellbeing wellbeing});

class _TutorialScreenState extends State<TutorialScreen> {
  late final GameController _practice;
  late final PlayerState _startingPlayer;
  late final LifeEvent _event;
  _TutorialStep _step = _TutorialStep.home;
  _Attempt? _previousAttempt;
  int _attempt = 1;

  @override
  void initState() {
    super.initState();
    _practice = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_practice.player != null) return;
    final minor = widget.age < 18;
    final player = _practice.engine
        .createPlayer(
      translate(context, 'Practice household'),
      widget.age,
      widget.tier,
      careerPath: widget.career,
      careerLevel: widget.careerLevel,
    )
        .copyWith(
      avatarId: widget.avatarId,
      education: Education(privateInstitution: widget.privateSchool),
      bankBalance: 2000,
      assets: [
        OwnedAsset(
          id: 'tutorial_car',
          name: 'Used Compact Car',
          type: ProductType.car,
          purchasePrice: 24000,
          resaleValue: 18000,
          remainingBalance: minor ? 0 : 3500,
          monthlyPayment: minor ? 0 : 350,
          paymentPlan: minor ? PaymentPlan.full : PaymentPlan.instalment,
          icon: 'compact_car',
        ),
      ],
    );
    _startingPlayer = widget.startingProfile?.copyWith(avatarId: widget.avatarId) ?? (widget.partTimeJob == null
        ? player
        : _practice.engine.setPartTime(player, widget.partTimeJob, primary: true));
    _event = _practice.engine.practiceMonthEvent(_startingPlayer);
    _practice.player = _startingPlayer;
  }

  @override
  void dispose() {
    _practice.dispose();
    super.dispose();
  }

  void _goToStep(_TutorialStep next) {
    setState(() => _step = next);
    _practice.setTab(next.tab);
  }

  void _exit() => Navigator.of(context).pop();

  String _instruction(BuildContext context, PlayerState player) {
    final strings = appStrings(context);
    return switch (_step) {
      _TutorialStep.home =>
        player.isMinor ? strings.practicePlanTeen : strings.practicePlanAdult,
      _TutorialStep.shop =>
        player.isMinor ? strings.practiceShopTeen : strings.practiceShopAdult,
      _TutorialStep.spending => strings.practiceReviewSpending,
      _TutorialStep.quests => strings.practiceChooseQuest(
          ringgit(_practice.engine.shoppingSavingsGoal(player))),
      _TutorialStep.assets => player.isMinor
          ? strings.practiceAssetsTeen
          : strings.practiceAssetsAdult,
      _TutorialStep.endMonth => strings.practiceReady,
    };
  }

  Future<void> _showRecap(PlayerState before, MonthResult result) async {
    final attempt = (result: result, wellbeing: _practice.player!.wellbeing);
    final action = await showDialog<_RecapAction>(
      context: context,
      barrierDismissible: false,
      builder: (dialog) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        scrollable: true,
        content: SizedBox(
          width: 480,
          child: _PracticeRecap(
            before: before,
            attempt: attempt,
            previous: _previousAttempt,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, _RecapAction.retry),
            child: Text(appStrings(dialog).lessonTryAgain),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialog, _RecapAction.finish),
            child: Text(widget.isReplay
                ? appStrings(dialog).practiceReturnToGame
                : appStrings(dialog).practiceStartMyGame),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (action != _RecapAction.retry) {
      _exit();
      return;
    }
    _practice.player = _startingPlayer;
    _practice.spendingHistory = [];
    _previousAttempt = attempt;
    _attempt++;
    _goToStep(_TutorialStep.home);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _practice,
        builder: (context, _) {
          final onStepTab = _practice.selectedTab == _step.tab;
          final strings = appStrings(context);
          final player = _practice.player!;
          final engine = _practice.engine;
          final gaps = engine
              .essentialGapsFor(player)
              .entries
              .where((entry) => entry.value > 0);
          final title = switch (_step) {
            _TutorialStep.home => strings.practicePlanTitle,
            _TutorialStep.shop => player.isMinor
                ? strings.practiceYouthShopTitle
                : strings.practiceShopTitle,
            _TutorialStep.spending => strings.practiceSpendingTitle,
            _TutorialStep.quests => strings.practiceQuestsTitle,
            _TutorialStep.assets => strings.practiceAssetsTitle,
            _TutorialStep.endMonth => strings.practiceEndTitle,
          };
          final ({String label, String? value, bool isAmount})? feedback =
              switch (_step) {
            _TutorialStep.shop when gaps.isNotEmpty => (
                label: strings.practiceNeedsTitle,
                value: gaps
                    .map((entry) => '${translate(context, entry.key.label)} '
                        '${ringgit(entry.value)}')
                    .join(' · '),
                isAmount: false,
              ),
            _TutorialStep.shop when !player.isMinor => (
                label: strings.practiceNeedsMet,
                value: null,
                isAmount: false,
              ),
            _TutorialStep.home ||
            _TutorialStep.spending ||
            _TutorialStep.endMonth =>
              (
                label: strings.practiceProjectedBalance,
                value: ringgit(engine.projectedShoppingNet(player)),
                isAmount: true,
              ),
            _ => null,
          };
          final steps = _TutorialStep.values;
          final index = _step.index;
          return TutorialTargets(
            target: onStepTab ? _step.target : null,
            child: ShellScreen(
              key: ValueKey(_attempt),
              controller: _practice,
              tutorialTab: onStepTab ? null : _step.tab,
              onTutorialExit: _exit,
              practiceEvent: _event,
              onPracticeMonthEnded: _showRecap,
              tutorialGuide: TutorialGuideCard(
                step: index + 1,
                stepCount: steps.length,
                title: title,
                instruction: _instruction(context, player),
                feedback: feedback,
                onExit: _exit,
                onBack: index == 0 ? null : () => _goToStep(steps[index - 1]),
                onNext: index == steps.length - 1
                    ? null
                    : () => _goToStep(steps[index + 1]),
                tabLabel: onStepTab ? null : translate(context, _step.label),
                onOpenTab: onStepTab ? null : () => _practice.setTab(_step.tab),
              ),
            ),
          );
        },
      );
}
