import 'package:flutter/material.dart';

import '../localization.dart';
import '../avatar_mood.dart';
import 'mood_portrait.dart';
import '../models.dart';
import '../glossary.dart';
import '../screens/glossary_screen.dart';

String signedPoints(int value) => value > 0 ? '+$value' : '$value';

class HouseholdWellbeingPanel extends StatelessWidget {
  const HouseholdWellbeingPanel({
    super.key,
    required this.wellbeing,
    this.previous,
    this.avatarId,
  });

  final HouseholdWellbeing wellbeing;
  final String? avatarId;
  final HouseholdWellbeing? previous;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final mood = AvatarMood.fromWellbeing(wellbeing);
    final scores = [
      (
        label: 'Health',
        value: wellbeing.health,
        previous: previous?.health,
        status: switch (wellbeing.health) {
          0 => 'Health needs recovery at month end.',
          <= 20 => 'Low health reduces quest bonus XP.',
          100 => 'Excellent health · +8 XP at month end',
          >= 80 => 'Good health · +8 XP at month end',
          _ => null,
        },
        tip: strings.wellbeingHealthTip,
        rules: [
          (min: 0, max: 0, effect: strings.wellbeingLowXpAndRecovery),
          (min: 1, max: 20, effect: strings.wellbeingLowXpEffect),
          (min: 80, max: 99, effect: strings.wellbeingHealthXpEffect),
          (min: 100, max: 100, effect: strings.wellbeingHealthMax),
        ],
        icon: Icons.favorite_rounded,
        color: dark ? const Color(0xFF6DD9AE) : const Color(0xFF087D59),
      ),
      (
        label: 'Stress',
        value: wellbeing.stress,
        previous: previous?.stress,
        status: switch (wellbeing.stress) {
          0 => 'Fully relaxed · +2 health and +3 joy',
          <= 20 => 'Low stress · +2 health',
          100 => 'A recovery choice is available at month end.',
          >= 80 => 'High stress · −3 health and −3 joy',
          _ => null,
        },
        tip: strings.wellbeingStressTip,
        rules: [
          (min: 0, max: 0, effect: strings.wellbeingStressMin),
          (min: 1, max: 20, effect: strings.wellbeingStressLow),
          (min: 80, max: 99, effect: strings.wellbeingStressHigh),
          (min: 100, max: 100, effect: strings.wellbeingMaxStressRecovery),
        ],
        icon: Icons.bolt_rounded,
        color: dark ? const Color(0xFFFFBD86) : const Color(0xFF9D4A13),
      ),
      (
        label: 'Joy',
        value: wellbeing.joy,
        previous: previous?.joy,
        status: switch (wellbeing.joy) {
          0 => 'Joy needs recovery at month end.',
          <= 20 => 'Low joy reduces quest bonus XP.',
          100 => 'Thriving · +6 XP and −3 stress',
          >= 80 => 'High joy · −3 stress',
          _ => null,
        },
        tip: strings.wellbeingJoyTip,
        rules: [
          (min: 0, max: 0, effect: strings.wellbeingLowXpAndRecovery),
          (min: 1, max: 20, effect: strings.wellbeingLowXpEffect),
          (min: 80, max: 99, effect: strings.wellbeingJoyHigh),
          (min: 100, max: 100, effect: strings.wellbeingJoyMax),
        ],
        icon: Icons.wb_sunny_rounded,
        color: dark ? const Color(0xFFE0B2FF) : const Color(0xFF7942AD),
      ),
    ];

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(
                  child: AppText('Household Wellbeing',
                      style: theme.textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.w800))),
              const GlossaryInfoButton(GlossaryTerm.wellbeing)
            ]),
            if (avatarId case final id?)
              Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(children: [
                    MoodPortrait(id: id, mood: mood, size: 78),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          Text(mood.label(strings),
                              style: theme.textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          Text(mood.tip(strings),
                              style: theme.textTheme.bodyMedium),
                        ])),
                  ])),
            const SizedBox(height: 4),
            const AppText('Lower stress is better.'),
            const SizedBox(height: 12),
            for (final score in scores)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: score.color.withValues(alpha: .10),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(score.icon, color: score.color, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                spacing: 8,
                                children: [
                                  AppText(score.label,
                                      style: theme.textTheme.labelLarge),
                                  Wrap(
                                      spacing: 6,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text('${score.value}/100',
                                            style: theme.textTheme.labelLarge),
                                        if (score.previous case final previous?)
                                          _ScoreChange(score.value - previous,
                                              lowerIsBetter:
                                                  score.label == 'Stress'),
                                      ]),
                                ],
                              ),
                              const SizedBox(height: 6),
                              LinearProgressIndicator(
                                value: score.value / 100,
                                color: score.color,
                                backgroundColor:
                                    score.color.withValues(alpha: .16),
                                minHeight: 6,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              if (score.status != null) ...[
                                const SizedBox(height: 5),
                                AppText(score.status!,
                                    style: theme.textTheme.bodySmall),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            if (previous == null)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.only(bottom: 8),
                expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                title: Text(strings.wellbeingScoreGuide),
                children: [
                  LayoutBuilder(builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 840 ? 3 : 1;
                    final width =
                        (constraints.maxWidth - (columns - 1) * 12) / columns;
                    return Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      children: [
                        for (final score in scores)
                          SizedBox(
                            width: width,
                            child: _WellbeingGuideCard(
                              label: score.label,
                              value: score.value,
                              icon: score.icon,
                              color: score.color,
                              tip: score.tip,
                              rules: score.rules,
                            ),
                          ),
                      ],
                    );
                  }),
                  const SizedBox(height: 12),
                  Text(strings.wellbeingTiming,
                      style: theme.textTheme.bodySmall),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ScoreChange extends StatelessWidget {
  const _ScoreChange(this.delta, {required this.lowerIsBetter});
  final int delta;
  final bool lowerIsBetter;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final good = lowerIsBetter ? delta < 0 : delta > 0;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = delta == 0
        ? colors.onSurfaceVariant
        : good
            ? (dark ? const Color(0xff8ae5be) : const Color(0xff145e44))
            : (dark ? const Color(0xffffc295) : const Color(0xff873f18));
    return DecoratedBox(
      decoration: BoxDecoration(
          color: Color.alphaBlend(ink.withValues(alpha: .12), colors.surface),
          borderRadius: BorderRadius.circular(12)),
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(signedPoints(delta),
              style: TextStyle(color: ink, fontWeight: FontWeight.bold))),
    );
  }
}

class _WellbeingGuideCard extends StatelessWidget {
  const _WellbeingGuideCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.tip,
    required this.rules,
  });

  final String label, tip;
  final int value;
  final IconData icon;
  final Color color;
  final List<({int min, int max, String effect})> rules;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final strings = appStrings(context);
    return Card(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: color),
                const SizedBox(width: 8),
                Expanded(
                    child: AppText(label, style: theme.textTheme.titleSmall)),
                Text('$value/100', style: theme.textTheme.labelLarge),
              ],
            ),
            const SizedBox(height: 6),
            Text(tip, style: theme.textTheme.bodySmall),
            const SizedBox(height: 8),
            for (final rule in rules)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: value >= rule.min && value <= rule.max
                      ? color.withValues(alpha: .16)
                      : null,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 56,
                      child: Text(
                        rule.min == rule.max
                            ? '${rule.min}'
                            : '${rule.min}–${rule.max}',
                        style: theme.textTheme.labelMedium,
                      ),
                    ),
                    Expanded(
                        child: Text(rule.effect,
                            style: theme.textTheme.bodySmall)),
                    if (value >= rule.min && value <= rule.max)
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Icon(Icons.check_circle_outline_rounded,
                            size: 16,
                            color: color,
                            semanticLabel: strings.wellbeingAppliesNow),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
