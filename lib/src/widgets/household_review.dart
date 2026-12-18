import 'package:flutter/material.dart';

import '../game_engine.dart';
import '../localization.dart';
import '../models.dart';
import 'avatar_picker.dart';
import 'common.dart';
import 'household_neighbourhood.dart';
import 'part_time_picker.dart';
import 'residence_scene.dart';

/// A rolled household already has exact income and assets. A custom setup
/// still has a salary or allowance range until the player starts the game.
class HouseholdReview extends StatelessWidget {
  const HouseholdReview(
      {super.key,
      required this.name,
      required this.avatarId,
      required this.engine,
      required this.profile,
      required this.rolled,
      required this.privateSchool,
      required this.job,
      required this.animateRoll,
      required this.onEditAvatar,
      required this.onEditName,
      required this.onEditTier,
      required this.onEditWork,
      required this.onReroll,
      required this.hasPrices});

  final String name, avatarId;
  int get age => profile.age;
  HouseholdTier get tier => profile.tier;
  final PlayerState profile;
  final bool rolled;
  final PartTimeJob? job;
  CareerPath get career => profile.careerPath;
  CareerLevel get level => profile.careerLevel;
  final GameEngine engine;
  final bool privateSchool, animateRoll, hasPrices;
  final VoidCallback? onEditAvatar,
      onReroll,
      onEditName,
      onEditTier,
      onEditWork;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final roll = rolled ? profile : null;
    final motion = animateRoll && !MediaQuery.disableAnimationsOf(context);
    return LayoutBuilder(builder: (context, box) {
      final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
      final wide = box.maxWidth >= 690 * scale;
      final heading = Text(s.setupReview,
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -.45));
      final reroll = OutlinedButton.icon(
          onPressed: onReroll,
          icon: const Icon(Icons.casino_outlined, size: 19),
          label: Text(s.rerollHousehold));
      final work = roll == null ? _custom(context) : _background(context, roll);
      final budget = rolled || age > 18 ? _budget(context, profile) : null;
      final body = budget == null
          ? work
          : wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: budget),
                  const SizedBox(width: 24),
                  Expanded(child: work)
                ])
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [budget, const SizedBox(height: 18), work]);
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (wide && roll != null)
          Row(children: [
            Expanded(child: heading),
            const SizedBox(width: 12),
            reroll
          ])
        else
          heading,
        const SizedBox(height: 12),
        TweenAnimationBuilder<double>(
            tween: Tween(begin: motion ? 0.0 : 1.0, end: 1.0),
            duration:
                motion ? const Duration(milliseconds: 850) : Duration.zero,
            child: body,
            builder: (context, progress, details) {
              final rolling = progress < .72;
              final group = rolling
                  ? HouseholdTier.values[(progress * 12).floor() % 3]
                  : tier;
              return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _banner(context, group, wide),
                    const SizedBox(height: 8),
                    Wrap(spacing: 8, runSpacing: 4, children: [
                      for (final (key, label, action) in [
                        ('name', s.householdName, onEditName),
                        if (!rolled) ...[
                          ('age', s.age, onEditAvatar),
                          ('tier', s.householdClass, onEditTier),
                          if (age != 18)
                            (
                              'work',
                              age < 18 ? s.setupSchool : s.setupOccupation,
                              onEditWork
                            ),
                        ]
                      ])
                        ActionChip(
                          key: ValueKey('review-edit-$key'),
                          avatar: const Icon(Icons.edit_outlined, size: 16),
                          label: Text(label),
                          onPressed: action,
                        )
                    ]),
                    if (!wide && roll != null)
                      Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: reroll),
                    const SizedBox(height: 16),
                    Opacity(
                        key: const ValueKey('household-review-details'),
                        opacity: ((progress - .72) / .28).clamp(0, 1),
                        child: details),
                  ]);
            }),
      ]);
    });
  }

  Widget _banner(BuildContext context, HouseholdTier group, bool wide) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final portrait = Tooltip(
        message: s.reviewEdit,
        child: Stack(clipBehavior: Clip.none, children: [
          Material(
              color: const Color(0xffd5f5e8),
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                  onTap: onEditAvatar,
                  child: AvatarPortrait(id: avatarId, size: wide ? 56 : 52))),
          const Positioned(
              bottom: -1,
              right: -1,
              child: IgnorePointer(
                  child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.edit_rounded,
                          size: 13, color: Color(0xff073e38))))),
        ]));
    final identity = ListTile(
        contentPadding: EdgeInsets.zero,
        minVerticalPadding: 0,
        leading: wide ? SizedBox.square(dimension: 56, child: portrait) : null,
        title: Text(name,
            style: theme.textTheme.titleLarge?.copyWith(
                fontSize: wide ? 24 : 18,
                color: Colors.white,
                fontWeight: FontWeight.w800)),
        subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Wrap(
                spacing: 10,
                runSpacing: 5,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text.rich(TextSpan(text: '${s.age}: $age'),
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w600)),
                  Tooltip(
                      message: s.startGroup,
                      child: DecoratedBox(
                          decoration: BoxDecoration(
                              color: const Color(0xffbff7d7),
                              borderRadius: BorderRadius.circular(8)),
                          child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 3),
                              child: Text(group.label,
                                  style: const TextStyle(
                                      color: Color(0xff0d493f),
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13))))),
                ])));
    final foreground = ConstrainedBox(
        constraints: BoxConstraints(minHeight: wide ? 156 : 146),
        child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
                widthFactor: wide ? .54 : .55,
                child: Padding(
                    padding: EdgeInsets.fromLTRB(wide ? 24 : 14, 12, 6, 12),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (!wide) portrait,
                          identity,
                        ])))));
    return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: rolled
            ? ResidenceScene(
                player: profile,
                active: true,
                showLightingControl: false,
                child: foreground)
            : Stack(children: [
                Positioned.fill(
                    child: ColoredBox(
                        color: const Color(0xffb7e4dd),
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: FractionallySizedBox(
                                widthFactor: .68,
                                heightFactor: 1,
                                child: FittedBox(
                                    fit: BoxFit.cover,
                                    clipBehavior: Clip.hardEdge,
                                    child: CustomPaint(
                                        size: const Size(600, 200),
                                        painter: NeighbourhoodScene(
                                            theme.brightness == Brightness.dark,
                                            tier))))))),
                const Positioned.fill(
                    child: DecoratedBox(
                        decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                  Color(0xff073e38),
                  Color(0xff08594e),
                  Color(0x0008594e)
                ], stops: [
                  0,
                  .475,
                  .69
                ])))),
                foreground
              ]));
  }

  Widget _budget(BuildContext context, PlayerState p) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final targets = engine.essentialTargetsFor(p);
    final tuition = p.education.payable(p.age);
    final benchmark = career.salaryBenchmark(level);
    const spread = CareerPath.salaryOfferSpread;
    double offer(double factor) => (benchmark * factor / 10).round() * 10.0;
    final low = rolled ? p.monthlyIncome : job?.monthlyPay ?? offer(1 - spread);
    final high = rolled ? low : job?.monthlyPay ?? offer(1 + spread);
    final range = low != high;
    final lowProfile = p.copyWith(monthlyIncome: low, partTimeJob: job);
    final upperProfile = p.copyWith(monthlyIncome: high, partTimeJob: job);
    final available = engine.afterEssentialTargets(lowProfile);
    final upper =
        range ? engine.afterEssentialTargets(upperProfile) : available;
    final accent = available < 0 ? scheme.error : scheme.primary;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _heading(context, Icons.account_balance_wallet_rounded, s.reviewMoney),
      _fact(context, range ? s.reviewRange : s.reviewIncome,
          range ? '${ringgit(low)} – ${ringgit(high)}' : ringgit(low),
          strong: true),
      if (range)
        _fact(context, s.payOffer,
            '${ringgit(lowProfile.takeHome)} – ${ringgit(upperProfile.takeHome)}',
            strong: true)
      else if (lowProfile.payslip.deductions > 0) ...[
        _fact(context, s.payDeduct, ringgit(-lowProfile.payslip.deductions)),
        _fact(context, s.payIncome, ringgit(lowProfile.takeHome), strong: true),
      ],
      for (final entry in targets.entries)
        _fact(
            context, translate(context, entry.key.label), ringgit(entry.value)),
      if (p.education.studying) _fact(context, s.reviewFees, ringgit(tuition)),
      if (p.education.repayment > 0)
        _fact(context, translate(context, 'PTPTN repayment'),
            ringgit(p.education.repayment)),
      const SizedBox(height: 6),
      DecoratedBox(
          decoration: BoxDecoration(
              color: accent.withValues(alpha: .09),
              borderRadius: BorderRadius.circular(14)),
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(available < 0 ? s.reviewShort : s.reviewAvailable,
                        style: theme.textTheme.labelLarge
                            ?.copyWith(color: accent)),
                    Text(
                        range
                            ? '${ringgit(available)} – ${ringgit(upper)}'
                            : ringgit(available.abs()),
                        style: (range
                                ? theme.textTheme.titleLarge
                                : theme.textTheme.headlineSmall)
                            ?.copyWith(
                                fontWeight: FontWeight.w900, color: accent)),
                    Text(hasPrices ? s.reviewBefore : s.reviewBase,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: scheme.onSurfaceVariant)),
                  ]))),
      const SizedBox(height: 4),
      if (rolled)
        _fact(context, s.reviewStarting, ringgit(p.bankBalance), strong: true),
    ]);
  }

  Widget _background(BuildContext context, PlayerState p) {
    final s = appStrings(context);
    final plan = p.education;
    final shifts = p.activeShifts;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _heading(
          context,
          plan.studying ? Icons.school_rounded : Icons.work_rounded,
          s.reviewWork),
      if (p.salaried) ...[
        _fact(context, s.setupOccupation, translate(context, p.occupation)),
        _fact(context, s.startingCareerLevel,
            translate(context, p.careerLevel.label)),
      ],
      if (plan.studying) ...[
        _fact(context, s.reviewStudy,
            '${translate(context, Education.programmeName(plan.path))} · ${s.reviewYear} ${1 + plan.monthsStudied ~/ 12}'),
        if (plan.field case final field?)
          _fact(context, s.eduField, translate(context, field.label)),
        _fact(context, s.reviewStudyProgress,
            '${plan.monthsStudied} / ${plan.duration}'),
      ],
      if (plan.credential case final qualification?)
        _fact(context, s.highestQualification,
            translate(context, Education.programmeName(qualification)))
      else if (!plan.studying)
        _fact(context, s.highestQualification, s.reviewNoCredential),
      if (plan.credentialField case final field?)
        _fact(context, s.eduFieldSaved, translate(context, field.label)),
      if (shifts != null) ...[
        _fact(
            context,
            plan.fullTimeStudent ? s.reviewAllowance : s.reviewSalary,
            ringgit(p.monthlyIncome - shifts.monthlyPay)),
        _fact(context, translate(context, shifts.label),
            ringgit(shifts.monthlyPay)),
        Text(s.reviewIncluded, style: Theme.of(context).textTheme.bodySmall),
      ],
      if (plan.scholarship)
        _fact(context, s.reviewSupport, ringgit(plan.award(p.age))),
      if (plan.ptptn) _fact(context, s.reviewPTPTN, ringgit(plan.debt)),
      if (p.workloadStress > 0)
        _fact(context, s.reviewWorkload,
            '+${p.workloadStress} ${s.wellbeingStress}'),
      if (p.assets.isNotEmpty) ...[
        const Divider(height: 24),
        _heading(context, Icons.home_work_rounded, s.yourAssets),
        for (final asset in p.assets)
          Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(9),
                    child: Image.asset(
                        'assets/images/shop/${asset.catalogueId}.png',
                        fit: BoxFit.contain,
                        width: 50,
                        height: 42,
                        cacheWidth: 144,
                        excludeFromSemantics: true,
                        errorBuilder: (_, __, ___) => Icon(
                            asset.type == ProductType.home
                                ? Icons.home_rounded
                                : Icons.directions_car_rounded,
                            size: 36))),
                const SizedBox(width: 10),
                Expanded(
                    flex: 2,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(translate(context, asset.name),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w700)),
                          Text(
                              asset.type == ProductType.home
                                  ? s.reviewHousing
                                  : s.reviewVehicle,
                              style: Theme.of(context).textTheme.bodySmall),
                        ])),
                const SizedBox(width: 6),
                Flexible(
                    fit: FlexFit.tight,
                    child: Text(s.fullyPaid,
                        textAlign: TextAlign.end,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                                color: Theme.of(context).colorScheme.primary))),
              ])),
      ]
    ]);
  }

  Widget _custom(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final allowance = GameEngine.allowanceRange(age, tier);
    final part = job;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _heading(context, age <= 18 ? Icons.school_rounded : Icons.work_rounded,
          s.reviewAgeStart),
      if (age < 18) ...[
        Text.rich(TextSpan(
            text: '${s.setupSchool}: ',
            style: const TextStyle(fontWeight: FontWeight.w700),
            children: [
              TextSpan(
                  text: translate(
                      context,
                      privateSchool
                          ? 'Private institution'
                          : 'Public institution'),
                  style: const TextStyle(fontWeight: FontWeight.w400))
            ])),
        _fact(context, s.monthlyAllowance,
            '${ringgit(allowance.min)} – ${ringgit(allowance.max)}',
            strong: true),
        Text(s.reviewSchool, style: theme.textTheme.bodyMedium),
      ] else if (age == 18) ...[
        AppText('Your next step at 18', style: theme.textTheme.titleMedium),
        Text(s.reviewNext),
      ] else if (part != null) ...[
        _fact(context, s.setupOccupation, translate(context, part.label)),
        Text(partTimeTerms(context, part)),
      ] else ...[
        _fact(context, s.setupOccupation,
            translate(context, career.occupationForLevel(level))),
        _fact(context, s.startingCareerLevel, translate(context, level.label)),
        Text(s.reviewOffer,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      ],
    ]);
  }

  Widget _heading(BuildContext context, IconData icon, String title) {
    final theme = Theme.of(context);
    return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(children: [
          Icon(icon, color: theme.colorScheme.primary, size: 21),
          const SizedBox(width: 9),
          Expanded(
              child: Text(title,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800))),
        ]));
  }

  Widget _fact(BuildContext context, String label, String value,
      {bool strong = false}) {
    final theme = Theme.of(context);
    final key = Text(label,
        style: theme.textTheme.bodyMedium
            ?.copyWith(color: theme.colorScheme.onSurfaceVariant));
    final data = Text(value,
        style: theme.textTheme.bodyMedium
            ?.copyWith(fontWeight: strong ? FontWeight.w800 : FontWeight.w600));
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: LayoutBuilder(builder: (context, box) {
          final unit = MediaQuery.textScalerOf(context).scale(14);
          if (box.maxWidth < unit * 18 ||
              (value.startsWith('RM ') && value.length > 16) ||
              (box.maxWidth < unit * 24 &&
                  (value.length > 16 || label.length > 20))) {
            return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [key, data]);
          }
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: value.startsWith('RM ') ? 6 : 5, child: key),
            const SizedBox(width: 10),
            Expanded(
                flex: value.startsWith('RM ') ? 5 : 6,
                child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: DefaultTextStyle.merge(
                        textAlign: TextAlign.end, child: data))),
          ]);
        }));
  }
}
