import '../localization.dart';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models.dart';
import 'common.dart';

class SpendingPie extends StatelessWidget {
  const SpendingPie({super.key, required this.spending});
  final Map<String, double> spending;

  @override
  Widget build(BuildContext context) {
    final entries = spending.entries
        .where((entry) => entry.value.isFinite && entry.value > 0)
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final total = entries.fold(0.0, (sum, entry) => sum + entry.value);
    Color colorFor(String label) {
      for (final type in ProductType.values) {
        if (type.label == label) return type.categoryColor;
      }
      return Theme.of(context).colorScheme.primary;
    }

    return Card(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AppText('Spending by category',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const AppText(
              'Current month’s purchases. Month-end costs are shown in history.'),
          const SizedBox(height: 16),
          if (entries.isEmpty)
            const AppText(
                'No spending yet. Make a purchase to see your category breakdown.')
          else ...[
            Center(
              child: Semantics(
                label:
                    translate(context, appStrings(context).spendingPieChartTotalSeeCategoryAmounts(translate(context, (ringgit(total)).toString()))),
                image: true,
                child: SizedBox.square(
                  dimension: 210,
                  child: CustomPaint(
                    painter: _PiePainter(
                      values: entries.map((e) => e.value / total).toList(),
                      colors: entries.map((e) => colorFor(e.key)).toList(),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            for (final entry in entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(children: [
                  Container(width: 12, height: 12, color: colorFor(entry.key)),
                  const SizedBox(width: 10),
                  Expanded(
                      child: AppText(
                          appStrings(context).message(translate(context, (entry.key).toString()), translate(context, ((entry.value / total * 100).toStringAsFixed(1)).toString())))),
                  const SizedBox(width: 8),
                  AppText(ringgit(entry.value)),
                ]),
              ),
          ],
        ]),
      ),
    );
  }
}

class _PiePainter extends CustomPainter {
  _PiePainter({required this.values, required this.colors});
  final List<double> values;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    var start = -math.pi / 2;
    for (var i = 0; i < values.length; i++) {
      final sweep = values[i] * math.pi * 2;
      canvas.drawArc(rect, start, sweep, true, Paint()..color = colors[i]);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _PiePainter oldDelegate) => true;
}
