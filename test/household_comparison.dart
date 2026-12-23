import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'home_fixture.dart';

// Supplementary check, run explicitly outside the original automated suite.
void main() {
  test('Table 4.2 - Equal spending and different essential coverage', () {
    print('Single adult B40 | Opening RM2000 | Gross income RM4000');
    for (final a in [true, false]) {
      final engine = GameEngine(random: Random(1));
      final start =
          engine.createPlayer('Check', 30, HouseholdTier.B40).copyWith(
        householdSize: 1,
        monthlyIncome: 4000,
        bankBalance: 2000,
        assets: const [testHome],
        quests: const [],
      );
      final spending = <String, double>{
        'Groceries': a ? 130 : 215,
        'Healthcare': a ? 85 : 0,
        'Utilities': 150,
      };
      final total = spending.values.reduce((x, y) => x + y);
      final p = start.copyWith(
          bankBalance: start.bankBalance - total, purchaseSpending: spending);
      final outcome = engine.endMonth(p,
          resolvedEvent: const LifeEvent(
              'Quiet month', 'No surprise expenses.', 0, 'sparkles'));
      final gap = engine.essentialGapsFor(p)[ProductType.healthcare]!;
      final r = outcome.result;
      final closing = outcome.player.bankBalance;
      print('Household ${a ? "A" : "B"} | Take-home pay RM${start.takeHome}');
      print(spending.entries
          .map((e) => '${e.key} RM${e.value.toStringAsFixed(2)}')
          .join(' | '));
      print(
          'Spent RM${p.purchaseTotal.toStringAsFixed(2)} | Closing balance RM${closing.toStringAsFixed(2)}');
      print(
          'Healthcare gap RM${gap.toStringAsFixed(2)} | Budget Score ${r.score}/100 | Successful: ${r.positive}');
      expect(start.takeHome, 3516.51);
      expect(p.purchaseTotal, 365);
      expect(closing, 5151.51);
      expect(gap, a ? 0 : 85);
      expect(r.score, a ? 85 : 43);
      expect(r.positive, a);
    }
  });
}
