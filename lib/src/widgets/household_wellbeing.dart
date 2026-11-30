import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';

String signedPoints(int value) => value > 0 ? '+$value' : '$value';

class HouseholdWellbeingPanel extends StatelessWidget {
  const HouseholdWellbeingPanel({
    super.key,
    required this.wellbeing,
    this.previous,
  });

  final HouseholdWellbeing wellbeing;
  final HouseholdWellbeing? previous;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final scores = [
      (
        label: 'Health',
        value: wellbeing.health,
        previous: previous?.health,
        icon: Icons.favorite_rounded,
        color: dark ? const Color(0xFF6DD9AE) : const Color(0xFF087D59),
      ),
      (
        label: 'Stress',
        value: wellbeing.stress,
        previous: previous?.stress,
        icon: Icons.bolt_rounded,
        color: dark ? const Color(0xFFFFBD86) : const Color(0xFF9D4A13),
      ),
      (
        label: 'Joy',
        value: wellbeing.joy,
        previous: previous?.joy,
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
            AppText('Household Wellbeing',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w800)),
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
                                  Text(
                                    score.previous == null
                                        ? '${score.value}/100'
                                        : '${score.value}/100 (${signedPoints(score.value - score.previous!)})',
                                    style: theme.textTheme.labelLarge,
                                  ),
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
