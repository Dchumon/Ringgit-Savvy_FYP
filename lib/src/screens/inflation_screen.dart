import '../localization.dart';
import 'package:flutter/material.dart';

import '../cpi_pricing.dart';
import '../widgets/common.dart';

class InflationScreen extends StatelessWidget {
  const InflationScreen({super.key, required this.data});
  final CpiData? data;

  @override
  Widget build(BuildContext context) {
    final month = data?.latestCompleteMonth;
    return Scaffold(
      appBar: AppBar(title: const AppText('Inflation by category')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          const SectionTitle('Category inflation rates',
              subtitle: 'Malaysia · DOSM Consumer Price Index (CPI)'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: AppText(month == null
                ? 'CPI data is unavailable. Please try again after restarting the app.'
                : appStrings(context).latestLoadedCompleteMonthRatesComparePrices(translate(context, (month.substring(0, 7)).toString()))),
          ),
          if (month != null) ...[
            for (final code in cpiDivisions)
              Card(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: ListTile(
                  title: AppText(cpiDivisionLabels[code]!),
                  subtitle: AppText(data!.annualInflation(month, code) == null
                      ? 'Year-earlier comparison unavailable'
                      : appStrings(context).yearOnYearCPI(translate(context, (data!.months[month]![code]!.toStringAsFixed(1)).toString()))),
                  trailing: AppText(_rate(data!.annualInflation(month, code)),
                      style: Theme.of(context).textTheme.titleMedium),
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

  String _rate(double? value) => value == null
      ? 'N/A'
      : '${value > 0 ? '+' : ''}${value.toStringAsFixed(1)}%';
}
