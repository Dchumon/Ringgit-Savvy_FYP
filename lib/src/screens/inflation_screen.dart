import 'package:flutter/material.dart';

import '../cpi_pricing.dart';
import '../localization.dart';
import '../widgets/common.dart';

class InflationScreen extends StatelessWidget {
  const InflationScreen({super.key, required this.data});
  final CpiData? data;

  @override
  Widget build(BuildContext context) {
    final month = data?.latestCompleteMonth;
    final strings = appStrings(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const AppText('Inflation by category')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const SectionTitle('Category inflation rates',
              subtitle: 'Malaysia · DOSM Consumer Price Index (CPI)'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: month == null
                ? const AppText(
                    'CPI data is unavailable. Please try again after restarting the app.')
                : Text(strings.cpiDataMonth(month.substring(0, 7))),
          ),
          if (month != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Text(strings.cpiReadingGuide),
            ),
            for (final code in cpiDivisions)
              Card(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: ListTile(
                  title: AppText(cpiDivisionLabels[code]!),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 4),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        _CpiBadge(
                          label: strings.cpiIndexPoints(
                            data!.months[month]![code]!.toStringAsFixed(1),
                          ),
                          background: dark
                              ? const Color(0xFF172554)
                              : const Color(0xFFDBEAFE),
                          foreground: dark
                              ? const Color(0xFFBFDBFE)
                              : const Color(0xFF1E40AF),
                        ),
                        _comparison(
                            context, data!.annualInflation(month, code)),
                      ],
                    ),
                  ),
                ),
              ),
            const Padding(
              padding: EdgeInsets.all(20),
              child: AppText(
                  'Source: DOSM monthly CPI data loaded by the app, with bundled offline fallback. Coverage shows the 11 divisions used by game pricing. Game prices use CPI changes from September 2026; annual inflation is not applied again each game month.'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _comparison(BuildContext context, double? value) {
    final strings = appStrings(context);
    final colors = Theme.of(context).colorScheme;
    final dark = colors.brightness == Brightness.dark;
    if (value == null) {
      return _CpiBadge(
        label: strings.yearEarlierComparisonUnavailable,
        background: colors.surfaceContainerHighest,
        foreground: colors.onSurfaceVariant,
      );
    }

    final rounded = double.parse(value.toStringAsFixed(1));
    final rate = rounded == 0
        ? '0.0%'
        : '${rounded > 0 ? '+' : ''}${rounded.toStringAsFixed(1)}%';
    final (background, foreground, icon) = switch (rounded) {
      > 0 => (
          dark ? const Color(0xFF431407) : const Color(0xFFFFEDD5),
          dark ? const Color(0xFFFED7AA) : const Color(0xFF9A3412),
          Icons.trending_up,
        ),
      < 0 => (
          dark ? const Color(0xFF042F2E) : const Color(0xFFCCFBF1),
          dark ? const Color(0xFF99F6E4) : const Color(0xFF115E59),
          Icons.trending_down,
        ),
      _ => (
          colors.surfaceContainerHighest,
          colors.onSurfaceVariant,
          Icons.trending_flat,
        ),
    };
    return _CpiBadge(
      label: strings.cpiYearOnYearChange(rate),
      background: background,
      foreground: foreground,
      icon: icon,
    );
  }
}

class _CpiBadge extends StatelessWidget {
  const _CpiBadge({
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
  });

  final String label;
  final Color background;
  final Color foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: 5),
            ],
            Flexible(
              child: Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: foreground,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
