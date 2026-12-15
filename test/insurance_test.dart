import 'dart:convert';
import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

void main() {
  final engine = GameEngine(random: Random(26));
  final adult = engine.createPlayer('A', 30, HouseholdTier.M40).copyWith(
      bankBalance: 5000,
      monthlyIncome: 3000,
      quests: const [],
      assets: const []);
  const car = OwnedAsset(
      id: 'car1',
      name: 'Car',
      type: ProductType.car,
      purchasePrice: 20000,
      resaleValue: 16000,
      remainingBalance: 0,
      monthlyPayment: 0,
      paymentPlan: PaymentPlan.full,
      icon: 'car');
  final both =
      adult.copyWith(assets: const [car]).withCover(Cover.values.toSet());
  const quiet = LifeEvent('Quiet', '', 0, 'sun');
  const clinic =
      LifeEvent('Clinic visit', '', 200, 'medical', risk: Cover.medical);
  PlayerState reload(PlayerState p) =>
      PlayerState.fromJson(jsonDecode(jsonEncode(p.toJson())));
  LifeEvent roll(PlayerState p, Cover risk) {
    for (int i = 0; i < 200; i++) {
      final event = engine.rollEvent(p);
      if (event.risk == risk) return event;
    }
    fail('Risk missing: $risk');
  }

  test('cover is optional, requires adult status and a car for vehicle cover',
      () {
    expect(adult.premiums, 0);
    expect(adult.withCover(Cover.values.toSet()).premiums, 30);
    expect(both.copyWith(age: 17).premiums, 0);
    expect(reload(both).premiums, 55);
    expect(
        PlayerState.fromJson(both.toJson()..remove('insurance')).premiums, 0);
    expect(
        PlayerState.fromJson(both.toJson()..['insurance'] = ['unknown'])
            .premiums,
        0);
    expect(both.withCover({}).premiums, 0);
    expect(adult.settleEvent(clinic).cost, 200);
  });
  test('quiet month charges once and renews, cancellation restores forecast',
      () {
    expect(
        engine.projectedShoppingNet(both), closeTo(both.takeHome - 55, .001));
    final first = engine.endMonth(both, resolvedEvent: quiet);
    expect(first.player.bankBalance, closeTo(5000 + both.takeHome - 55, .001));
    final second = engine.endMonth(reload(first.player), resolvedEvent: quiet);
    expect(second.result.actualExpenses['Insurance premiums'], 55);
    expect(second.player.bankBalance,
        closeTo(5000 + 2 * (both.takeHome - 55), .001));
    final off = second.player.withCover({});
    expect(engine.projectedShoppingNet(off), off.takeHome);
    expect(
        engine
            .endMonth(off, resolvedEvent: quiet)
            .result
            .actualExpenses
            .containsKey('Insurance premiums'),
        isFalse);
  });
  test(
      'medical reimbursement reduces the actual bill once and reconciles with history',
      () {
    final p = adult.withCover({Cover.medical});
    final preview = p.settleEvent(clinic);
    expect(preview.covered, 160);
    expect(preview.cost, 40);
    expect(roll(p, Cover.medical).title, 'Clinic visit');
    final r = engine.endMonth(p, resolvedEvent: preview);
    final month = SpendingMonth.fromResult(p, r.result);
    expect(month.expenses['Life event'], 40);
    expect(month.expenses['Insurance premiums'], 30);
    expect(month.totalSpent, 70);
    expect(r.result.balanceChange, closeTo(p.takeHome - 70, .001));
    expect(
        r.player.bankBalance, closeTo(p.bankBalance + p.takeHome - 70, .001));
    expect(
        p.settleEvent(const LifeEvent('Other', '', 150, 'medical')).covered, 0);
    expect(Cover.medical.benefit(1700), 500);
    expect(Cover.vehicle.benefit(3000), 750);
    expect(Cover.vehicle.benefit(107.13), 64.28);
  });
  test(
      'breakdown choices use the selected repair, preserve stress and exclude unrelated transport',
      () {
    final event = roll(both, Cover.vehicle);
    expect(event.title, 'Car breakdown');
    for (final (index, cost) in [216.0, 144.0].indexed) {
      final raw = event.resolve(index);
      final out = engine.endMonth(both, resolvedEvent: raw);
      expect(out.result.event.cost, cost);
      expect(out.result.event.wellbeing, raw.wellbeing);
      expect(out.result.event.covered, closeTo(raw.cost - cost, .001));
      expect(
          out.result.balanceChange, closeTo(both.takeHome - 55 - cost, .001));
    }
    const bus = LifeEvent('Transport disruption', '', 90, 'car');
    expect(both.settleEvent(bus).cost, 90);
    expect(
        both.withCover({Cover.medical}).settleEvent(event.resolve(0)).covered,
        0);
  });
  test('adult students can encounter the same insured events', () {
    final student =
        both.copyWith(education: const Education(path: LifePath.degree));
    for (final risk in Cover.values) {
      expect(roll(student, risk).risk, risk);
    }
  });
}
