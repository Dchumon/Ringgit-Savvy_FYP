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
import 'settings_screen.dart';
import 'tutorial_screen.dart';
import '../widgets/tutorial_pointer.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

enum _SetupStep { household, avatar, age, tier, schoolOrCareer, review }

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
          _SetupStep.age,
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
      _direction = direction.toDouble();
      _step = steps[steps.indexOf(_step) + direction];
      animateRoll = randomise && _step == _SetupStep.review && !revealed;
      if (animateRoll) revealed = true;
    });
  }

  List<OwnedAsset> _startingAssets = const [];

  void _rollSetup() {
    final roll = widget.controller.engine.randomStartingPlayer(ShopScreenState.catalog);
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
    final next = FilledButton.icon(
      key: const ValueKey('setup-next'),
      onPressed: canContinue ? (atReview ? _start : () => _move(1)) : null,
      iconAlignment: IconAlignment.end,
      icon: Icon(atReview
          ? (playTutorial
              ? Icons.play_arrow_rounded
              : Icons.rocket_launch_rounded)
          : Icons.arrow_forward_rounded),
      label: Text(atReview
          ? (playTutorial ? strings.startPracticeMonth : strings.startHousehold)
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
              constraints: const BoxConstraints(maxWidth: 700),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Card(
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
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),
                          LanguageButton(
                              onSelected: widget.controller.setLanguage),
                        ]),
                      ),
                      LinearProgressIndicator(
                          value: (index + 1) / steps.length),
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
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: _stepContent(context),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(12),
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
          AppText('Build a home.\nBuild resilience.',
              style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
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
            selected: avatarId,
            onChanged: busy ? null : (id) => setState(() => avatarId = id),
          ),
        ],
      _SetupStep.age => _ageFields(),
      _SetupStep.tier => _tierFields(context),
      _SetupStep.schoolOrCareer =>
        age < 18 ? _schoolFields(context) : _careerFields(context),
      _SetupStep.review => _review(context),
    };
  }

  List<Widget> _review(BuildContext context) {
    final strings = appStrings(context);

    final name = nameController.text.trim();
    final age = _setupAge;
    return [
      Text(strings.setupReview,
          style: Theme.of(context).textTheme.headlineSmall),
      const SizedBox(height: 12),
      TweenAnimationBuilder<double>(
        key: ValueKey(_rollNumber),
        tween: Tween(
            begin: animateRoll && !MediaQuery.disableAnimationsOf(context)
                ? 0.0
                : 1.0,
            end: 1.0),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 850),
        builder: (context, progress, _) {
          final rolling = progress < 0.72;
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HouseholdNeighbourhood(tier: _setupTier, footer: ListTile(
                  leading: AvatarPortrait(id: avatarId, size: 56),
                  title: Text(name.isEmpty ? 'Keluarga Saya' : name),
                  subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_reviewValue(strings.age, '$age'), Text(strings.startGroup)]),
                  trailing: Chip(label: Text(rolling && randomise
                    ? HouseholdTier.values[(progress * 12).floor() % 3].label : _setupTier.label)),
                )),
                const SizedBox(height: 8),
                Opacity(
                    key: const ValueKey('household-review-details'),
                    opacity: ((progress - 0.72) / 0.28).clamp(0.0, 1.0),
                    child: Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (_randomSetup case final profile?) ..._profileDetails(context, profile) else if (age < 18) ...[
                            _reviewValue(
                                strings.setupSchool,
                                translate(
                                    context,
                                    _setupSchool
                                        ? 'Private institution'
                                        : 'Public institution')),
                            _reviewValue(
                                strings.monthlyAllowance, _allowancePreview()),
                          ] else if (age == 18)
                            AppText('Your next step at 18')
                          else if (setupJob case final job?) ...[
                            _reviewValue(strings.setupOccupation,
                                translate(context, job.label)),
                            Text(partTimeTerms(context, job)),
                          ] else ...[
                            _reviewValue(
                                strings.setupOccupation,
                                translate(
                                    context,
                                    _setupCareer
                                        .occupationForLevel(_setupLevel))),
                            _reviewValue(
                                translate(context, 'Starting career level'),
                                translate(context, _setupLevel.label)),
                            CareerPayPreview(
                                path: _setupCareer, level: _setupLevel),
                          ],
                        ])))),
              ]);
        },
      ),
      if (randomise) ...[
        ListTile(
          leading: const Icon(Icons.home_work_outlined),
          title: Text(strings.yourAssets),
          subtitle: Text([..._startingAssets.map((asset) => translate(context, asset.name)), strings.fullyPaid].join(' · ')),
        ),
        _tierOdds(context),
        const SizedBox(height: 8),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            onPressed: busy ? null : _rerollHousehold,
            icon: const Icon(Icons.casino_outlined),
            label: Text(strings.rerollHousehold),
          ),
        ),
      ],
      if (randomise) _careerChances(context, age),
      const Divider(),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const AppText('Play tutorial'),
        subtitle: Text(strings.tutorialOffer),
        value: playTutorial,
        onChanged:
            busy ? null : (value) => setState(() => playTutorial = value),
      ),
    ];
  }

  List<Widget> _profileDetails(BuildContext context, PlayerState player) {
    final plan = player.education;
    final ms = appStrings(context).localeName == 'ms';
    final title = plan.studying
        ? '${translate(context, Education.programmeName(plan.path))} · ${ms ? "Tahun" : "Year"} ${1 + plan.monthsStudied ~/ 12}'
        : translate(context, player.occupation);
    return [
      _sectionHeading(plan.studying ? Icons.school_outlined : Icons.work_outline, title),
      if (plan.studying) _reviewValue(translate(context, 'Study months completed'), '${plan.monthsStudied} / ${plan.duration}'),
      if (plan.workStudy) _reviewValue(appStrings(context).setupOccupation, translate(context, player.occupation)),
      if (plan.credential case final qualification?) _reviewValue(translate(context, 'Highest qualification'), translate(context, Education.programmeName(qualification))),
      if (player.activeShifts case final job?) _reviewValue(translate(context, job.label), ringgit(job.monthlyPay)),
      const Divider(),
            Wrap(spacing: 8, runSpacing: 6, children: [
        Chip(avatar: const Icon(Icons.payments_outlined, size: 18), label: Text('${translate(context, "Monthly income")} · ${ringgit(player.monthlyIncome)}')),
        Chip(avatar: const Icon(Icons.savings_outlined, size: 18), label: Text('${ms ? "Simpanan" : "Savings"} · ${ringgit(player.bankBalance)}')),
      ]),
      if (plan.scholarship) _reviewValue(translate(context, 'Scholarship'), ringgit(plan.award(player.age))),
      if (plan.studying) _reviewValue(ms ? 'Yuran bulan ini' : 'Tuition due this month', ringgit(plan.payable(player.age))),
      if (plan.ptptn) _reviewValue(translate(context, 'PTPTN balance'), ringgit(plan.debt)),
      if (player.workloadStress > 0) _reviewValue(ms ? 'Beban kerja bulanan' : 'Monthly workload', '+${player.workloadStress} ${translate(context, "Stress")}'),
    ];
  }

  Widget _reviewValue(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text.rich(TextSpan(children: [
          TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          TextSpan(text: value),
        ])),
      );

  String _allowancePreview() {
    final allowance = GameEngine.allowanceRange(_setupAge, _setupTier);
    return '${ringgit(allowance.min)}–${ringgit(allowance.max)}';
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
        Row(children: [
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
        ]),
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
            ButtonSegment(value:false,icon:const Icon(Icons.work_outline),label:Text(appStrings(context).fullTimeMode)),
            ButtonSegment(value:true,icon:const Icon(Icons.schedule),label:Text(appStrings(context).partTimeMode)),
          ],
          selected:{partTime != null},
          onSelectionChanged:(choice)=>setState(()=> partTime = choice.single ? PartTimeJob.values.first : null),
        ),
        const SizedBox(height:12),
        if (partTime != null) ...[
          for(final job in PartTimeJob.values)
            Card(child: ListTile(
              selected:partTime == job,
              leading:Icon(partTime == job ? Icons.radio_button_checked : Icons.radio_button_off),
              title:AppText(job.label),subtitle:Text(partTimeTerms(context,job)),
              onTap:()=>setState(()=>partTime=job),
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
              startingProfile: _randomSetup, partTimeJob: setupJob,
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
        startingProfile: _randomSetup, partTimeJob: setupJob,
        avatarId: setupAvatar,
        setupAge,
        setupTier,
        privateSchool: setupSchool,
        chooseAt18: setupAge == 18,
        careerLevel: setupLevel,
        careerPath: setupCareer,
      );
    } finally {
      if (mounted) setState(() => starting = false);
    }
  }

  Widget _setupMode(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText('Household setup', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            ChoiceChip(
              avatar: const Icon(Icons.casino_rounded, size: 18),
              label: const AppText('Randomise household'),
              selected: randomise,
              onSelected: busy ? null : (_) => _selectMode(true),
            ),
            ChoiceChip(
              avatar: const Icon(Icons.tune_rounded, size: 18),
              label: const AppText('Customise your life'),
              selected: !randomise,
              onSelected: busy ? null : (_) => _selectMode(false),
            ),
          ],
        ),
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
        subtitle: Text(strings.careerChancesDescription('$age')),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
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
                    Text(chance.toString() + '%',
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
        ],
      ),
    );
  }

  Widget _tierOdds(BuildContext context) {
    final strings = appStrings(context);
    final tiers = [
      ('B40',80,Colors.teal,strings.lowerIncomeStart),
      ('M40',18,Colors.blue,strings.middleIncomeStart),
      ('T20',2,Colors.deepPurple,strings.higherIncomeStart),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(strings.rollChance, style: Theme.of(context).textTheme.titleSmall),
      const SizedBox(height: 8),
      ClipRRect(borderRadius: BorderRadius.circular(6),
        child: Row(children: [for (final t in tiers) Expanded(flex:t.$2, child: Container(height:8,color:t.$3))])),
      const SizedBox(height: 8),
      Wrap(spacing:16,runSpacing:6,children:[
        for(final t in tiers) Text.rich(TextSpan(children:[
          TextSpan(text:'● ',style:TextStyle(color:t.$3)),
          TextSpan(text:t.$1 + ' · ' + t.$2.toString() + '% ',style:const TextStyle(fontWeight:FontWeight.bold)),
          TextSpan(text:t.$4),
        ])),
      ]),
      const SizedBox(height: 4),
      Text(strings.rerollSameOdds,style:Theme.of(context).textTheme.bodySmall),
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
                : incomeSourceText(context, data?.surveyYear),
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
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
                const SizedBox(height: 8),
                CareerPayPreview(path: path, level: level),
                if (nextLevel != null) ...[
                  Text(appStrings(context).nextCareer,
                      style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 2),
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Icon(Icons.trending_up_rounded, color: accent, size: 16),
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
