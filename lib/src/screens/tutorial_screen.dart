import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../services/repository.dart';
import '../widgets/tutorial_pointer.dart';
import 'shell_screen.dart';

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({
    super.key,
    required this.age,
    this.avatarId = 'malay_male',
    this.partTimeJob,
    required this.tier,
    required this.career,
    required this.careerLevel,
    this.privateSchool = false,
  });

  final int age;
  final PartTimeJob? partTimeJob;
  final String avatarId;
  final HouseholdTier tier;
  final CareerPath career;
  final CareerLevel careerLevel;
  final bool privateSchool;

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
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

class _TutorialScreenState extends State<TutorialScreen> {
  late final GameController _practice;
  _TutorialStep _step = _TutorialStep.home;
  int _purchasedQuantity = 0;
  bool _openedAsset = false;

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
    _practice.player = _practice.engine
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
    if (widget.partTimeJob != null) {
      _practice.player = _practice.engine.setPartTime(_practice.player!, widget.partTimeJob);
    }
  }

  @override
  void dispose() {
    _practice.dispose();
    super.dispose();
  }

  int get _groceryQuantity => _practice.player!.purchases
      .where((line) => line.type == ProductType.groceries && line.canRemove)
      .fold(0, (quantity, line) => quantity + line.quantity);

  bool get _stepDone => switch (_step) {
        _TutorialStep.shop => _groceryQuantity > 0,
        _TutorialStep.spending => _groceryQuantity < _purchasedQuantity,
        _TutorialStep.assets =>
          _openedAsset || _practice.player!.assets.isEmpty,
        _ => true,
      };

  void _advance() {
    final next = _TutorialStep.values[_step.index + 1];
    if (next == _TutorialStep.spending) _purchasedQuantity = _groceryQuantity;
    setState(() => _step = next);
    _practice.setTab(next.tab);
  }

  String get _instruction => switch (_step) {
        _TutorialStep.home =>
          'Find your bank balance and monthly income or allowance.',
        _TutorialStep.shop =>
          'Enter Seri Pagi, add groceries to your basket, then review and pay with practice money.',
        _TutorialStep.spending =>
          'In Spending, open your purchase list, remove one grocery unit and check the refund.',
        _TutorialStep.quests =>
          'Read a quest marked Checked at month-end. The results will name any unfinished quests.',
        _TutorialStep.assets => widget.age < 18
            ? 'Open the sample household car to see what it is worth.'
            : 'Open the sample car to see its monthly instalment and resale value.',
        _TutorialStep.endMonth =>
          'Scroll down on Home to end the month. Review your net savings and unfinished quests.',
      };

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _practice,
        builder: (context, _) {
          final onStepTab = _practice.selectedTab == _step.tab;
          final theme = Theme.of(context);
          final done = _stepDone;
          return TutorialTargets(
            target: onStepTab &&
                    (!done ||
                        _step == _TutorialStep.home ||
                        _step == _TutorialStep.quests ||
                        _step == _TutorialStep.endMonth)
                ? _step.target
                : null,
            child: ShellScreen(
              controller: _practice,
              tutorialTab: onStepTab ? null : _step.tab,
              onTutorialExit: () => Navigator.pop(context, false),
              onTutorialFinished: () => Navigator.pop(context, true),
              canEndPracticeMonth: _step == _TutorialStep.endMonth,
              onAssetOpened: () {
                if (_step == _TutorialStep.assets && !_openedAsset) {
                  setState(() => _openedAsset = true);
                }
              },
              tutorialGuide: Material(
                color: theme.colorScheme.secondaryContainer,
                child: SizedBox(
                  width: double.infinity,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${translate(context, 'Practice month')} · '
                          '${_step.index + 1}/${_TutorialStep.values.length}',
                          style: theme.textTheme.labelLarge,
                        ),
                        AppText(_instruction),
                        if (!onStepTab)
                          TextButton(
                            onPressed: () => _practice.setTab(_step.tab),
                            child: AppText(_step.label),
                          )
                        else if (_step != _TutorialStep.endMonth)
                          TutorialPointer(
                            active: done,
                            child: TextButton(
                              onPressed: done ? _advance : null,
                              child: const AppText('Next tutorial step'),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
}
