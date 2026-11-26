import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/cpi_pricing.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'home_fixture.dart';

List<Map<String, dynamic>> observations(String month, double index) => [
      for (final code in cpiDivisions)
        {
          'date': month,
          'division': code,
          'index': index
        },
    ];

void main() {
  test('annual inflation uses the same month last year and handles missing data', () {
    final data = CpiData.fromRows([
      ...observations('2025-09-01', 100),
      ...observations(cpiBaseMonth, 104),
      {
        'date': '2026-10-01',
        'division': '01',
        'index': 90
      },
      {
        'date': '2025-10-01',
        'division': '01',
        'index': 100
      },
    ]);
    expect(data.annualInflation(cpiBaseMonth, '01'), closeTo(4, .0001));
    expect(data.annualInflation('2026-10-01', '01'), closeTo(-10, .0001));
    expect(data.annualInflation('2026-10-01', '03'), isNull);
  });

  final engine = GameEngine();
  PlayerState player() => engine.createPlayer('Test', 30, HouseholdTier.B40).copyWith(assets: const [testHome]);

  test('bundled base is complete and initially preserves all prices', () {
    final data = CpiData.fromJson(File('assets/data/cpi_2d.json').readAsStringSync());
    expect(data.latestCompleteMonth, cpiBaseMonth);
    final p = data.snapshot(player());
    for (final code in cpiDivisions) {
      expect(p.cpiPrice(100, code), 100);
    }
  });

  test('each division uses its own ratio, allowing deflation', () {
    final rows = [
      ...observations(cpiBaseMonth, 100),
      ...observations('2026-10-01', 105),
    ];
    rows.firstWhere((r) => r['date'] == '2026-10-01' && r['division'] == '03')['index'] = 90;
    final p = CpiData.fromRows(rows).snapshot(player());
    expect(p.cpiPrice(130, '01'), 136.5);
    expect(p.cpiPrice(100, '03'), 90);
    expect(p.cpiPrice(95000, null), 95000);
    expect(engine.essentialTargetsFor(p)[ProductType.groceries], 136.5);
    expect(engine.essentialTargetsFor(p)[ProductType.healthcare], 89.25);
    expect(p.utilityTotal, 157.5);
  });

  test('incomplete and invalid months cannot replace a complete snapshot', () {
    final data = CpiData.fromRows([
      ...observations(cpiBaseMonth, 100),
      ...observations('2026-10-01', 105)..removeLast(),
      {
        'date': '2026-11-01',
        'division': '01',
        'index': 0
      },
      {
        'date': '2026-11-01',
        'division': '03',
        'index': null
      },
    ]);
    expect(data.latestCompleteMonth, cpiBaseMonth);
    expect(
        () => CpiData.fromRows([
              ...observations(cpiBaseMonth, 100),
              {
                'date': cpiBaseMonth,
                'division': '01',
                'index': 100
              },
            ]),
        throwsFormatException);
  });

  test('saved pricing and rounded receipt survive reload and future data', () {
    final base = CpiData.fromRows(observations(cpiBaseMonth, 100));
    final later = base.withRows(observations('2026-10-01', 101.234));
    final frozen = base.snapshot(player());
    expect(frozen.utilityTotal, 150);
    final next = later.snapshot(frozen.copyWith(month: 2));
    expect(next.utilityTotal, 151.85);
    final saved = PlayerState.fromJson(next.toJson());
    expect(saved.cpiMonth, '2026-10-01');
    expect(saved.utilityLines, next.utilityLines);
    expect(base.snapshot(saved).cpiMonth, '2026-10-01');
    expect(frozen.utilityTotal, 150);
  });

  test('legacy saves default to base prices', () {
    final json = player().toJson()
      ..remove('cpiMonth')
      ..remove('cpiFactors');
    final legacy = PlayerState.fromJson(json);
    expect(legacy.utilityTotal, 150);
    expect(legacy.cpiPrice(29, '08'), 29);
  });

  test('new quotations scale while existing contracts stay fixed', () {
    final p = player().copyWith(cpiFactors: const {
      '07': 1.1
    });
    const item = ShopItem(id: 'car', name: 'Car', type: ProductType.car, price: 10000, monthlyPayment: 100, description: '', icon: '', cpiDivision: '07');
    final quote = priceItem(item, p);
    expect(quote.price, 11000);
    expect(quote.monthlyPayment, 110);
    const asset = OwnedAsset(id: 'owned', name: 'Car', type: ProductType.car, purchasePrice: 10000, resaleValue: 7500, remainingBalance: 1000, monthlyPayment: 100, paymentPlan: PaymentPlan.instalment, icon: '');
    final outcome = engine.endMonth(p.copyWith(assets: const [
      asset
    ]));
    expect(outcome.player.assets.single.monthlyPayment, 100);
    expect(outcome.player.assets.single.remainingBalance, 900);
  });
}
