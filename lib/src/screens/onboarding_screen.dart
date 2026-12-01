import 'career_picker.dart';
import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../avatars.dart';
import '../widgets/avatar_picker.dart';
import '../game_engine.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'settings_screen.dart';
import 'tutorial_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.controller});
  final GameController controller;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final nameController = TextEditingController();
  int age = 25;
  String avatarId = 'malay_male';
  bool privateSchool = false;
  HouseholdTier tier = HouseholdTier.B40;
  CareerPath? careerPath;
  CareerLevel careerLevel = CareerLevel.entry;
  bool playTutorial = false;
  bool starting = false;
  bool randomise = false;
  ({HouseholdTier tier, int age, CareerPath career})? _randomSetup;

  bool get needsCareer => !randomise && age > 18 && careerPath == null;
  bool get busy => starting || widget.controller.switchingHousehold;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(
                        MediaQuery.sizeOf(context).width < 480 ? 18 : 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                            alignment: Alignment.centerRight,
                            child: LanguageButton(
                                onSelected: widget.controller.setLanguage)),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: busy
                                ? null
                                : widget.controller.leaveSession,
                            child: AppText(widget.controller.guestMode
                                ? 'Back to sign in'
                                : 'Log out'),
                          ),
                        ),
                        if (widget.controller.canUseHouseholdProfiles)
                          HouseholdSwitchTile(controller: widget.controller, enabled: !busy),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer,
                              borderRadius: BorderRadius.circular(99)),
                          child: const AppText('MALAYSIAN MONEY SIM',
                              style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.3)),
                        ),
                        const SizedBox(height: 15),
                        AppText('Build a home.\nBuild resilience.',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w900, height: .98)),
                        const SizedBox(height: 12),
                        AppText(
                            'Manage a household month by month. Your choices shape your bank balance, home and future.',
                            style: Theme.of(context).textTheme.bodyLarge),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const AppText('Play tutorial'),
                          subtitle: const AppText(
                            'Try a practice month before starting your household.',
                          ),
                          value: playTutorial,
                          onChanged: starting
                              ? null
                              : (value) => setState(() => playTutorial = value),
                        ),
                        if (playTutorial)
                          AppText(
                            randomise
                                ? 'Your practice month uses the same household setup as your game.'
                                : 'Choose an age and household tier. Age changes your expenses and quests. The tier sets your starting finances, and a career sets your salary.',
                          ),
                        const SizedBox(height: 28),
                        AvatarPicker(selected: avatarId, onChanged: busy ? null : (id) => setState(() => avatarId = id)),
                        const SizedBox(height: 20),
                        TextField(
                            controller: nameController,
                            decoration: InputDecoration(
                                labelText: translate(context, 'Household name'),
                                prefixIcon: Icon(Icons.groups_rounded))),
                        const SizedBox(height: 20),
                        _setupMode(context),
                        if (!randomise) ...[
                          const SizedBox(height: 15),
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
                              onChanged: (value) =>
                                  setState(() => age = value.round())),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .secondaryContainer
                                    .withValues(alpha: .55),
                                borderRadius: BorderRadius.circular(14)),
                            child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(Icons.info_outline_rounded,
                                      size: 20),
                                  const SizedBox(width: 10),
                                  Expanded(
                                      child: AppText(age < 18
                                          ? 'Under 18: you receive a parental allowance and age-appropriate expenses and quests.'
                                          : '18+: you independently manage household income, bills, assets and debt.')),
                                ]),
                          ),
                          const SizedBox(height: 22),
                          _sectionHeading(Icons.tune_rounded,
                              appStrings(context).chooseAHouseholdClass),
                          const SizedBox(height: 6),
                          Text(appStrings(context).setupTierHint,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant)),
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
                          if (age < 18) ...[
                            SwitchListTile(
                              title: const AppText('Private school'),
                              subtitle: AppText(const Education().stage(age)),
                              value: privateSchool,
                              onChanged: (value) =>
                                  setState(() => privateSchool = value),
                            ),
                            Text(
                                '${translate(context, privateSchool ? 'Private institution' : 'Public institution')} · ${translate(context, 'Annual tuition covered by family')} · ${ringgit(Education(privateInstitution: privateSchool).monthlyFee(age) * 12)}'),
                          ],
                          if (age > 18) ...[
                            const SizedBox(height: 28),
                            _sectionHeading(Icons.work_outline_rounded,
                                translate(context, 'Choose an occupation')),
                            const SizedBox(height: 6),
                            Text(appStrings(context).chooseOccupationHint,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant)),
                            const SizedBox(height: 14),
                            DropdownButtonFormField<CareerLevel>(
                              initialValue: careerLevel,
                              isExpanded: true,
                              decoration: InputDecoration(
                                  labelText: translate(
                                      context, 'Starting career level')),
                              items: [
                                for (final level in CareerLevel.values)
                                  DropdownMenuItem(
                                      value: level,
                                      child: AppText(level.label,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis)),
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
                            const SizedBox(height: 2),
                            Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.info_outline_rounded,
                                      size: 17,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant),
                                  const SizedBox(width: 8),
                                  Expanded(
                                      child: AppText(
                                          'Salary is based on your occupation. Your household class sets your starting household scenario.',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onSurfaceVariant,
                                                  height: 1.5))),
                                ]),
                          ],
                        ],
                        const SizedBox(height: 26),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor:
                                  randomise ? null : _tierColor(tier),
                              foregroundColor: randomise ? null : Colors.white,
                            ),
                            onPressed: busy || needsCareer ? null : _start,
                            icon: Icon(randomise
                                ? Icons.casino_rounded
                                : Icons.rocket_launch_rounded),
                            label: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                child: AppText(playTutorial
                                    ? 'Start practice month'
                                    : 'Start household')),
                          ),
                        ),
                        if (needsCareer)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Center(
                                child: Text(
                                    appStrings(context)
                                        .chooseOccupationToContinue,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurfaceVariant))),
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
  Future<void> _start() async {
    if (busy || needsCareer) return;
    final generated = randomise
        ? (_randomSetup ??= widget.controller.engine.randomHousehold())
        : null;
    final setupName = nameController.text;
    final setupAge = generated?.age ?? age;
    final setupTier = generated?.tier ?? tier;
    final setupCareer = generated?.career ?? careerPath ?? CareerPath.service;
    final setupLevel = randomise ? CareerLevel.entry : careerLevel;
    final setupSchool = !randomise && privateSchool;
    setState(() => starting = true);
    try {
      if (playTutorial) {
        final finished = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            builder: (_) => TutorialScreen(
              avatarId: avatarId,
              age: setupAge,
              tier: setupTier,
              career: setupCareer,
              careerLevel: setupLevel,
              privateSchool: setupSchool,
            ),
          ),
        );
        if (!mounted || finished != true) return;
      }
      await widget.controller.createPlayer(
        setupName,
        avatarId: avatarId,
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
              onSelected:
                  starting ? null : (_) => setState(() { randomise = true; avatarId = GameAvatar.randomId(); }),
            ),
            ChoiceChip(
              avatar: const Icon(Icons.tune_rounded, size: 18),
              label: const AppText('Customise your life'),
              selected: !randomise,
              onSelected:
                  starting ? null : (_) => setState(() => randomise = false),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.tertiaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: DefaultTextStyle.merge(
            style: TextStyle(color: theme.colorScheme.onTertiaryContainer),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText('Randomise for the recommended gameplay',
                    style: TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(appStrings(context).setupTierOdds),
                if (randomise) ...[
                  const SizedBox(height: 4),
                  const AppText(
                      'You’ll start at age 19–30 with a random entry-level career.'),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickCareer(CareerPath initial) async {
    final choice =
        await showCareerPicker(context, level: careerLevel, selected: initial);
    if (choice != null && mounted) setState(() => careerPath = choice);
  }

  Widget _sectionHeading(IconData icon, String title) => Row(children: [
        Icon(icon, color: _tierColor(tier), size: 22),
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
    final nextLevel = level == CareerLevel.advanced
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
