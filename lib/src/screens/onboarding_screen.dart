import 'career_picker.dart';
import 'shop_screen.dart';
import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../avatars.dart';
import '../widgets/part_time_picker.dart';
import '../widgets/avatar_picker.dart';
import '../game_engine.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/household_neighbourhood.dart';
import '../widgets/household_review.dart';
import 'settings_screen.dart';
import 'tutorial_screen.dart';
import '../widgets/tutorial_pointer.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

enum _SetupStep { household, avatar, tier, schoolOrCareer, review }

class _OnboardingScreenState extends State<OnboardingScreen> {
  final nameController = TextEditingController();
  _SetupStep _step = _SetupStep.household;
  double _direction = 1;
  int age = 25;
  String avatarId = 'malay_male';
  bool privateSchool = false;
  HouseholdTier tier = HouseholdTier.B40;
  CareerPath? careerPath;
  CareerLevel careerLevel = CareerLevel.entry;
  bool playTutorial = false;
  int _previousAge = 25;
  bool get _reviewNeedsChoice =>
      _step == _SetupStep.avatar &&
      !randomise &&
      (needsCareer || (_previousAge < 18) != (age < 18) && age != 18);
  VoidCallback? _undoEdit;
  bool get _editingReview => _undoEdit != null;

  void _edit(_SetupStep step) {
    final snapshot = (
      avatarId: avatarId,
      age: age,
      tier: tier,
      privateSchool: privateSchool,
      careerLevel: careerLevel,
      careerPath: careerPath,
      partTime: partTime
    );
    _previousAge = age;
    setState(() {
      _undoEdit = () {
        avatarId = snapshot.avatarId;
        age = snapshot.age;
        tier = snapshot.tier;
        privateSchool = snapshot.privateSchool;
        careerLevel = snapshot.careerLevel;
        careerPath = snapshot.careerPath;
        partTime = snapshot.partTime;
      };
      _direction = -1;
      _step = step;
    });
  }

  Future<void> _editName() async {
    final s = appStrings(context);
    var draft = nameController.text;
    final result = await showDialog<String>(
        context: context,
        builder: (dialog) => AlertDialog(
              title: Text(s.householdName),
              content: TextFormField(
                  initialValue: draft,
                  autofocus: true,
                  onChanged: (value) => draft = value,
                  onFieldSubmitted: (value) => Navigator.pop(dialog, value)),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(dialog),
                    child: Text(s.cancel)),
                FilledButton(
                    onPressed: () => Navigator.pop(dialog, draft),
                    child: Text(s.avatarSave)),
              ],
            ));
    if (mounted && result != null) setState(() => nameController.text = result);
  }

  bool starting = false;
  bool randomise = false;
  PlayerState? _randomSetup;

  PartTimeJob? partTime;
  bool revealed = false;
  bool animateRoll = false;
  int _rollNumber = 0;
  PartTimeJob? get setupJob => !randomise && age > 18 ? partTime : null;
  bool get needsCareer =>
      !randomise && age > 18 && setupJob == null && careerPath == null;
  bool get busy => starting || widget.controller.switchingHousehold;

  List<_SetupStep> get _steps => [
        _SetupStep.household,
        _SetupStep.avatar,
        if (!randomise) ...[
          _SetupStep.tier,
          if (age != 18) _SetupStep.schoolOrCareer,
        ],
        _SetupStep.review,
      ];

  int get _setupAge => _randomSetup?.age ?? age;
  HouseholdTier get _setupTier => _randomSetup?.tier ?? tier;
  CareerPath get _setupCareer =>
      _randomSetup?.careerPath ?? careerPath ?? CareerPath.service;
  CareerLevel get _setupLevel =>
      _randomSetup?.careerLevel ??
      (setupJob == null ? careerLevel : CareerLevel.entry);
  bool get _setupSchool => !randomise && _setupAge < 18 && privateSchool;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  void _move(int direction) {
    FocusScope.of(context).unfocus();
    final steps = _steps;
    setState(() {
      if (_editingReview) {
        if (direction < 0) {
          _undoEdit!();
        } else if (_reviewNeedsChoice) {
          _step = _SetupStep.schoolOrCareer;
          _direction = 1;
          return;
        }
        _undoEdit = null;
        _step = _SetupStep.review;
        _direction = 1;
        animateRoll = false;
        return;
      }
      _direction = direction.toDouble();
      _step = steps[steps.indexOf(_step) + direction];
      animateRoll = randomise && _step == _SetupStep.review && !revealed;
      if (animateRoll) revealed = true;
    });
  }

  List<OwnedAsset> _startingAssets = const [];

  void _rollSetup() {
    final roll =
        widget.controller.engine.randomStartingPlayer(ShopScreenState.catalog);
    _randomSetup = roll;
    _startingAssets = roll.assets;
  }

  void _selectMode(bool random) {
    if (randomise == random) return;
    setState(() {
      randomise = random;
      revealed = false;
      if (random) {
        _rollSetup();
      } else {
        _randomSetup = null;
        _startingAssets = const [];
      }
      if (random) avatarId = GameAvatar.randomId();
    });
  }

  void _rerollHousehold() {
    if (busy || !randomise) return;
    setState(() {
      _rollSetup();
      _rollNumber++;
      animateRoll = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final steps = _steps;
    final index = steps.indexOf(_step);
    final atReview = _step == _SetupStep.review;
    final canContinue =
        !busy && !(_step == _SetupStep.schoolOrCareer && needsCareer);
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    final compact = MediaQuery.sizeOf(context).width < 560;
    final theme = Theme.of(context);
    final next = FilledButton.icon(
      style: FilledButton.styleFrom(
          minimumSize: const Size(92, 48),
          padding: EdgeInsets.symmetric(
              horizontal: compact ? 15 : 24, vertical: 12)),
      key: const ValueKey('setup-next'),
      onPressed: canContinue ? (atReview ? _start : () => _move(1)) : null,
      iconAlignment: IconAlignment.end,
      icon: Icon(atReview
          ? (playTutorial
              ? Icons.play_arrow_rounded
              : Icons.rocket_launch_rounded)
          : Icons.arrow_forward_rounded),
      label: Text(starting
          ? strings.reviewBegin
          : _editingReview && !_reviewNeedsChoice
              ? strings.setupReview
              : atReview
                  ? (playTutorial
                      ? strings.startPracticeMonth
                      : strings.startHousehold)
                  : strings.setupNext),
    );
    return PopScope(
      canPop: index == 0 && !busy,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && index > 0 && !busy) _move(-1);
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                  maxWidth: atReview && (randomise || age > 18) ? 960 : 748),
              child: Padding(
                padding: EdgeInsets.all(compact ? 0 : 16),
                child: Card(
                  margin: EdgeInsets.zero,
                  color: theme.colorScheme.surface,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(compact ? 0 : 24),
                      side: compact
                          ? BorderSide.none
                          : BorderSide(
                              color: theme.colorScheme.outlineVariant)),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 6, 8, 6),
                        child: Row(children: [
                          Expanded(
                            child: Text(
                              strings.setupStepProgress(
                                  '${index + 1}', '${steps.length}'),
                              style: theme.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: theme.colorScheme.primary),
                            ),
                          ),
                          LanguageButton(
                              onSelected: widget.controller.setLanguage),
                        ]),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: compact ? 16 : 24),
                        child: Row(children: [
                          for (var i = 0; i < steps.length; i++) ...[
                            if (i > 0) const SizedBox(width: 5),
                            Expanded(
                                child: AnimatedContainer(
                                    duration: reducedMotion
                                        ? Duration.zero
                                        : const Duration(milliseconds: 180),
                                    height: 5,
                                    decoration: BoxDecoration(
                                        color: i <= index
                                            ? theme.colorScheme.primary
                                            : theme.colorScheme
                                                .surfaceContainerHighest,
                                        borderRadius:
                                            BorderRadius.circular(10)))),
                          ],
                        ]),
                      ),
                      Expanded(
                        child: ClipRect(
                          child: AnimatedSwitcher(
                            duration: reducedMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 300),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (child, animation) {
                              final isCurrent = child.key == ValueKey(_step);
                              return IgnorePointer(
                                ignoring: !isCurrent,
                                child: ExcludeSemantics(
                                  excluding: !isCurrent,
                                  child: SlideTransition(
                                    position: Tween(
                                      begin: Offset(
                                          isCurrent ? _direction : -_direction,
                                          0),
                                      end: Offset.zero,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                ),
                              );
                            },
                            layoutBuilder: (current, outgoing) => Stack(
                              fit: StackFit.expand,
                              children: [
                                ...outgoing,
                                if (current != null) current
                              ],
                            ),
                            child: SingleChildScrollView(
                              key: ValueKey(_step),
                              primary: false,
                              padding: EdgeInsets.fromLTRB(
                                  compact ? 16 : 26, 16, compact ? 16 : 26, 18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: _stepContent(context),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Divider(height: 1),
                      if (atReview)
                        SwitchListTile(
                          dense: true,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: compact ? 16 : 24),
                          title: Text(strings.playTutorial,
                              style: theme.textTheme.titleSmall),
                          subtitle:
                              compact || MediaQuery.sizeOf(context).height < 640
                                  ? null
                                  : Text(strings.tutorialOffer),
                          value: playTutorial,
                          onChanged: busy
                              ? null
                              : (value) => setState(() => playTutorial = value),
                        ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(compact ? 10 : 20,
                            atReview ? 0 : 8, compact ? 12 : 20, 8),
                        child: Wrap(
                          alignment: WrapAlignment.spaceBetween,
                          runAlignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 12,
                          runSpacing: 4,
                          children: [
                            if (index > 0)
                              TextButton.icon(
                                key: const ValueKey('setup-back'),
                                onPressed: busy ? null : () => _move(-1),
                                icon: const Icon(Icons.arrow_back_rounded),
                                label: Text(strings.setupBack),
                              )
                            else
                              TextButton(
                                onPressed: busy
                                    ? null
                                    : widget.controller.leaveSession,
                                child: AppText(widget.controller.guestMode
                                    ? 'Back to sign in'
                                    : 'Log out'),
                              ),
                            TutorialPointer(
                                active: atReview && playTutorial, child: next),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _stepContent(BuildContext context) {
    final strings = appStrings(context);
    return switch (_step) {
      _SetupStep.household => [
          if (widget.controller.canUseHouseholdProfiles)
            HouseholdSwitchTile(controller: widget.controller, enabled: !busy),
          Text(strings.reviewNew,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 18),
          TextField(
            controller: nameController,
            enabled: !busy,
            decoration: InputDecoration(
              labelText: strings.householdName,
              prefixIcon: const Icon(Icons.groups_rounded),
            ),
          ),
          const SizedBox(height: 20),
          _setupMode(context),
          const SizedBox(height: 20),
          HouseholdNeighbourhood(
            description: randomise
                ? strings.setupRandomDescription
                : strings.setupCustomDescription,
          ),
        ],
      _SetupStep.avatar => [
          AvatarPicker(
            title: randomise ? strings.avatarPick : strings.setupCharacter,
            selected: avatarId,
            onChanged: busy ? null : (id) => setState(() => avatarId = id),
          ),
          if (!randomise) ...[const SizedBox(height: 18), ..._ageFields()],
        ],
      _SetupStep.tier => _tierFields(context),
      _SetupStep.schoolOrCareer =>
        age < 18 ? _schoolFields(context) : _careerFields(context),
      _SetupStep.review => _review(context),
    };
  }

  List<Widget> _review(BuildContext context) {
    final name = nameController.text.trim();
    final prices = widget.controller.cpiData;
    final roll = _randomSetup;
    final engine = widget.controller.engine;
    final basis = roll ??
        engine.startingHousehold(
            name, _setupAge, _setupTier, _setupCareer, _setupLevel);
    return [
      HouseholdReview(
        key: ValueKey(_rollNumber),
        name: name.isEmpty ? 'Keluarga Saya' : name,
        avatarId: avatarId,
        engine: engine,
        rolled: roll != null,
        profile: prices?.snapshot(basis) ?? basis,
        hasPrices: prices != null,
        privateSchool: _setupSchool,
        job: setupJob,
        animateRoll: animateRoll,
        onReroll: busy ? null : _rerollHousehold,
        onEditAvatar: busy ? null : () => _edit(_SetupStep.avatar),
        onEditName: busy ? null : _editName,
        onEditTier: busy || randomise ? null : () => _edit(_SetupStep.tier),
        onEditWork: busy || randomise || age == 18
            ? null
            : () => _edit(_SetupStep.schoolOrCareer),
      ),
      if (randomise) _careerChances(context, _setupAge),
    ];
  }

  List<Widget> _ageFields() => [
        Row(children: [
          AppText('Age',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const Spacer(),
          AppText('$age',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w900)),
        ]),
        Slider(
            value: age.toDouble(),
            min: 12,
            max: 80,
            divisions: 68,
            label: '$age',
            onChanged: (value) => setState(() => age = value.round())),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: Theme.of(context)
                  .colorScheme
                  .secondaryContainer
                  .withValues(alpha: .55),
              borderRadius: BorderRadius.circular(14)),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Icon(Icons.info_outline_rounded, size: 20),
            const SizedBox(width: 10),
            Expanded(
                child: AppText(age < 18
                    ? 'Under 18: you receive a parental allowance and age-appropriate expenses and quests.'
                    : '18+: you independently manage household income, bills, assets and debt.')),
          ]),
        ),
      ];
  List<Widget> _tierFields(BuildContext context) => [
        _sectionHeading(
            Icons.tune_rounded, appStrings(context).chooseAHouseholdClass),
        const SizedBox(height: 6),
        Text(appStrings(context).setupTierHint,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant)),
        const SizedBox(height: 14),
        IntrinsicHeight(
            child:
                Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final option in HouseholdTier.values) ...[
            if (option.index > 0) const SizedBox(width: 10),
            Expanded(
                child: _TierOption(
              tier: option,
              selected: tier == option,
              onTap: () => setState(() {
                tier = option;
              }),
            )),
          ],
        ])),
        const SizedBox(height: 16),
        if (age != 18) _incomeHighlight(),
        if (age == 18)
          const ListTile(
            leading: Icon(Icons.school_outlined),
            title: AppText('Your next step at 18'),
          ),
      ];
  List<Widget> _schoolFields(BuildContext context) => [
        SwitchListTile(
          title: const AppText('Private school'),
          subtitle: AppText(const Education().stage(age)),
          value: privateSchool,
          onChanged: (value) => setState(() => privateSchool = value),
        ),
        Text(
            '${translate(context, privateSchool ? 'Private institution' : 'Public institution')} · ${translate(context, 'Annual tuition covered by family')} · ${ringgit(Education(privateInstitution: privateSchool).monthlyFee(age) * 12)}'),
      ];
  List<Widget> _careerFields(BuildContext context) => [
        _sectionHeading(Icons.work_outline_rounded,
            translate(context, 'Choose an occupation')),
        const SizedBox(height: 6),
        Text(appStrings(context).workTypeLabel),
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(
                value: false,
                icon: const Icon(Icons.work_outline),
                label: Text(appStrings(context).fullTimeMode)),
            ButtonSegment(
                value: true,
                icon: const Icon(Icons.schedule),
                label: Text(appStrings(context).partTimeMode)),
          ],
          selected: {partTime != null},
          onSelectionChanged: (choice) => setState(
              () => partTime = choice.single ? PartTimeJob.values.first : null),
        ),
        const SizedBox(height: 12),
        if (partTime != null) ...[
          for (final job in PartTimeJob.values)
            Card(
                child: ListTile(
              selected: partTime == job,
              leading: Icon(partTime == job
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off),
              title: AppText(job.label),
              subtitle: Text(partTimeTerms(context, job)),
              onTap: () => setState(() => partTime = job),
            )),
        ] else ...[
          DropdownButtonFormField<CareerLevel>(
            initialValue: careerLevel,
            isExpanded: true,
            decoration: InputDecoration(
                labelText: translate(context, 'Starting career level')),
            items: [
              for (final level in CareerLevel.values)
                DropdownMenuItem(
                    value: level,
                    child: AppText(level.label,
                        maxLines: 1, overflow: TextOverflow.ellipsis)),
            ],
            onChanged: (level) => setState(() {
              careerLevel = level!;
              careerPath = null;
            }),
          ),
          const SizedBox(height: 12),
          const AppText('Fixed monthly salary offer'),
          const SizedBox(height: 6),
          for (final path in CareerPath.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CareerOption(
                path: path,
                tier: tier,
                level: careerLevel,
                selected: careerPath == path,
                onTap: () => _pickCareer(path),
              ),
            ),
        ],
        if (needsCareer) Text(appStrings(context).chooseOccupationToContinue),
      ];

  Future<void> _start() async {
    if (busy || needsCareer) return;
    final setupName = nameController.text;
    final setupAge = _setupAge;
    final setupTier = _setupTier;
    final setupCareer = _setupCareer;
    final setupLevel = _setupLevel;
    final setupSchool = _setupSchool;
    final setupAvatar = avatarId;
    setState(() => starting = true);
    try {
      if (playTutorial) {
        await Navigator.of(context).push<void>(
          MaterialPageRoute(
            builder: (_) => TutorialScreen(
              startingProfile: _randomSetup,
              partTimeJob: setupJob,
              avatarId: setupAvatar,
              age: setupAge,
              tier: setupTier,
              career: setupCareer,
              careerLevel: setupLevel,
              privateSchool: setupSchool,
            ),
          ),
        );
        if (!mounted) return;
      }
      await widget.controller.createPlayer(
        setupName,
        startingAssets: _startingAssets,
        startingProfile: _randomSetup,
        partTimeJob: setupJob,
        avatarId: setupAvatar,
        setupAge,
        setupTier,
        privateSchool: setupSchool,
        chooseAt18: setupAge == 18,
        careerLevel: setupLevel,
        careerPath: setupCareer,
      );
    } catch (error, stack) {
      debugPrint('Household setup failed: $error\n$stack');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(appStrings(context).reviewFailed)),
        );
      }
    } finally {
      if (mounted) setState(() => starting = false);
    }
  }

  Widget _setupMode(BuildContext context) {
    final theme = Theme.of(context);
    final strings = appStrings(context);
    final accent = theme.colorScheme.primary;
    Widget mode(bool random) {
      final active = random == randomise;
      return Semantics(
        selected: active,
        child: OutlinedButton(
          key: ValueKey(random ? 'setup-random' : 'setup-custom'),
          style: OutlinedButton.styleFrom(
            backgroundColor: active
                ? accent.withValues(alpha: .12)
                : theme.colorScheme.surface,
            foregroundColor: active ? accent : theme.colorScheme.onSurface,
            side: BorderSide(
                width: active ? 2 : 1,
                color: active ? accent : theme.colorScheme.outlineVariant),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          ),
          onPressed: busy ? null : () => _selectMode(random),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Stack(alignment: Alignment.center, children: [
              Center(
                  child: Icon(
                      random ? Icons.casino_rounded : Icons.tune_rounded,
                      size: 30,
                      color: accent)),
              if (active)
                const Positioned(
                    right: 4,
                    child: Icon(Icons.check_circle_rounded, size: 19)),
            ]),
            const SizedBox(height: 6),
            Text(random ? strings.setupRandomise : strings.setupCustomise,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800)),
            if (random) ...[
              const SizedBox(height: 6),
              DecoratedBox(
                  decoration: BoxDecoration(
                      color: accent, borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 3),
                      child: Text(strings.setupBadge,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelMedium
                              ?.copyWith(color: theme.colorScheme.onPrimary)))),
            ]
          ]),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
            builder: (context, box) => box.maxWidth <
                    MediaQuery.textScalerOf(context).scale(250)
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                        mode(true),
                        const SizedBox(height: 10),
                        mode(false)
                      ])
                : IntrinsicHeight(
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                        Expanded(child: mode(true)),
                        const SizedBox(width: 12),
                        Expanded(child: mode(false)),
                      ]))),
        if (randomise)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: _tierOdds(context),
          ),
      ],
    );
  }

  Widget _careerChances(BuildContext context, int age) {
    final strings = appStrings(context);
    final colors = Theme.of(context).colorScheme;
    final odds = GameEngine.careerOdds(age);
    return Card(
      margin: const EdgeInsets.only(top: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        leading: Icon(Icons.work_outline, color: colors.primary),
        title: Text(strings.startingCareerChances),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(strings.careerChancesDescription('$age')),
          for (final (level, chance) in [
            (CareerLevel.entry, odds.entry),
            (CareerLevel.experienced, odds.experienced),
            (CareerLevel.advanced, odds.advanced),
          ])
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                children: [
                  Row(children: [
                    Expanded(child: AppText(level.label)),
                    const SizedBox(width: 12),
                    Text('$chance%',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 6),
                  ExcludeSemantics(
                    child: LinearProgressIndicator(
                      value: chance / 100,
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
            ),
          const Divider(height: 28),
          _tierOdds(context),
        ],
      ),
    );
  }

  Widget _tierOdds(BuildContext context) {
    final strings = appStrings(context);
    final tiers = [
      ('B40', 80, Colors.teal, strings.lowerIncomeStart),
      ('M40', 18, Colors.blue, strings.middleIncomeStart),
      ('T20', 2, Colors.deepPurple, strings.higherIncomeStart),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(strings.rollChance, style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: 8),
      ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Row(children: [
            for (final t in tiers)
              Expanded(flex: t.$2, child: Container(height: 8, color: t.$3))
          ])),
      const SizedBox(height: 8),
      Wrap(spacing: 16, runSpacing: 6, children: [
        for (final t in tiers)
          Text.rich(TextSpan(children: [
            TextSpan(text: '● ', style: TextStyle(color: t.$3)),
            TextSpan(
                text: '${t.$1} · ${t.$2}% ',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            TextSpan(text: t.$4),
          ])),
      ]),
      const SizedBox(height: 4),
      Text(strings.rerollSameOdds,
          style: Theme.of(context).textTheme.bodySmall),
    ]);
  }

  Future<void> _pickCareer(CareerPath initial) async {
    final choice =
        await showCareerPicker(context, level: careerLevel, selected: initial);
    if (choice != null && mounted) setState(() => careerPath = choice);
  }

  Widget _sectionHeading(IconData icon, String title) => Row(children: [
        Icon(icon, color: _tierColor(_setupTier), size: 22),
        const SizedBox(width: 9),
        Expanded(
            child: Text(title,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800))),
      ]);

  Widget _incomeHighlight() {
    final theme = Theme.of(context);
    final data = widget.controller.engine.incomeData;
    final accent = _readableAccent(context, tier);
    final allowance = GameEngine.allowanceRange(age, tier);
    final amount = age < 18
        ? '${ringgit(allowance.min)}–${ringgit(allowance.max)}'
        : data == null
            ? tier.label
            : ringgit(data.averageFor(tier));
    return AnimatedContainer(
      duration: _motionDuration(context),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: .25)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: accent.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(Icons.account_balance_wallet_rounded, color: accent),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                    age < 18
                        ? appStrings(context).monthlyAllowance
                        : data == null
                            ? appStrings(context).householdClass
                            : translate(
                                context, 'Average household income benchmark'),
                    style: theme.textTheme.labelLarge
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                ...[
                  const SizedBox(height: 4),
                  AnimatedSwitcher(
                    duration: _motionDuration(context),
                    child: Text(amount,
                        key: ValueKey(amount),
                        style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w900, color: accent)),
                  ),
                ],
              ])),
        ]),
        const SizedBox(height: 12),
        AppText(
            age < 18
                ? appStrings(context)
                    .yourMonthlyAllowanceIsRandomizedBetweenRM150
                : '${incomeSourceText(context, data?.surveyYear)} ${appStrings(context).setupPayNote}',
            style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant, height: 1.5)),
      ]),
    );
  }
}

Color _tierColor(HouseholdTier tier) => switch (tier) {
      HouseholdTier.B40 => const Color(0xFF0D7665),
      HouseholdTier.M40 => const Color(0xFF215DA8),
      HouseholdTier.T20 => const Color(0xFF7441A8),
    };

Color _readableAccent(BuildContext context, HouseholdTier tier) =>
    Theme.of(context).brightness == Brightness.dark
        ? Color.lerp(_tierColor(tier), Colors.white, .50)!
        : _tierColor(tier);

Duration _motionDuration(BuildContext context) =>
    MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 180);

class _TierOption extends StatelessWidget {
  const _TierOption(
      {required this.tier, required this.selected, required this.onTap});
  final HouseholdTier tier;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : _readableAccent(context, tier);
    return _ChoiceSurface(
      key: ValueKey('tier-${tier.name}'),
      tier: tier,
      selected: selected,
      solid: true,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(
              switch (tier) {
                HouseholdTier.B40 => Icons.savings_outlined,
                HouseholdTier.M40 => Icons.insights_rounded,
                HouseholdTier.T20 => Icons.auto_awesome_rounded,
              },
              color: foreground,
              size: 25),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
                child: FittedBox(
                    alignment: Alignment.centerLeft,
                    fit: BoxFit.scaleDown,
                    child: Text(tier.label,
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: foreground)))),
            if (selected) ...[
              const SizedBox(width: 4),
              const Icon(Icons.check_circle_rounded,
                  color: Colors.white, size: 17),
            ],
          ]),
          const SizedBox(height: 5),
          Text(
              switch (tier) {
                HouseholdTier.B40 => appStrings(context).setupLower,
                HouseholdTier.M40 => appStrings(context).setupMiddle,
                HouseholdTier.T20 => appStrings(context).setupHigher,
              },
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: foreground)),
        ]),
      ),
    );
  }
}

class _CareerOption extends StatelessWidget {
  const _CareerOption(
      {required this.path,
      required this.level,
      required this.tier,
      required this.selected,
      required this.onTap});
  final CareerPath path;
  final CareerLevel level;
  final HouseholdTier tier;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = _readableAccent(context, tier);
    final nextLevel = level == CareerLevel.values.last
        ? null
        : CareerLevel.values[level.index + 1];
    return _ChoiceSurface(
      key: ValueKey('occupation-${path.name}'),
      tier: tier,
      selected: selected,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AnimatedContainer(
            duration: _motionDuration(context),
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color:
                  selected ? _tierColor(tier) : accent.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
                switch (path) {
                  CareerPath.service => Icons.storefront_rounded,
                  CareerPath.technical => Icons.local_shipping_outlined,
                  CareerPath.business => Icons.support_agent_rounded,
                },
                color: selected ? Colors.white : accent,
                size: 23),
          ),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                AppText(path.occupationForLevel(level),
                    style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: theme.colorScheme.onSurface,
                        height: 1.35)),
                const SizedBox(height: 3),
                CareerPayPreview(path: path, level: level, compact: true),
                if (nextLevel != null) ...[
                  const SizedBox(height: 4),
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(Icons.trending_up_rounded,
                        semanticLabel: appStrings(context).nextCareer,
                        color: accent,
                        size: 16),
                    const SizedBox(width: 5),
                    Expanded(
                        child: AppText(path.occupationForLevel(nextLevel),
                            style: theme.textTheme.bodySmall?.copyWith(
                                color: accent,
                                fontWeight: FontWeight.w600,
                                height: 1.4))),
                  ]),
                ],
              ])),
          const SizedBox(width: 8),
          AnimatedSwitcher(
            duration: _motionDuration(context),
            child: Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                key: ValueKey(selected),
                color: selected ? accent : theme.colorScheme.outline,
                size: 23),
          ),
        ]),
      ),
    );
  }
}

/// Shared hover, focus and selection feedback, with no continuous animations.
class _ChoiceSurface extends StatefulWidget {
  const _ChoiceSurface(
      {super.key,
      required this.tier,
      required this.selected,
      required this.onTap,
      required this.child,
      this.solid = false});
  final HouseholdTier tier;
  final bool selected;
  final bool solid;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<_ChoiceSurface> createState() => _ChoiceSurfaceState();
}

class _ChoiceSurfaceState extends State<_ChoiceSurface> {
  bool hovered = false;
  bool focused = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final accent = _readableAccent(context, widget.tier);
    final emphasized = hovered || focused || widget.selected;
    final solid = widget.solid && widget.selected;
    return Semantics(
      button: true,
      selected: widget.selected,
      child: AnimatedContainer(
        duration: _motionDuration(context),
        decoration: BoxDecoration(
          color:
              widget.selected ? accent.withValues(alpha: .09) : scheme.surface,
          gradient: solid
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                      _tierColor(widget.tier),
                      Color.lerp(_tierColor(widget.tier), Colors.black, .18)!
                    ])
              : null,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: emphasized ? accent : scheme.outlineVariant, width: 2),
          boxShadow: emphasized
              ? [
                  BoxShadow(
                      color: accent.withValues(alpha: .12),
                      blurRadius: 16,
                      offset: const Offset(0, 5))
                ]
              : [],
        ),
        child: Material(
          color: solid ? _tierColor(widget.tier) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            onHover: (value) => setState(() => hovered = value),
            onFocusChange: (value) => setState(() => focused = value),
            mouseCursor: SystemMouseCursors.click,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
