import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

void main() {
  final engine = GameEngine(random: Random(721));
  const quiet = LifeEvent('Quiet', '', 0, 'sun');
  final worker = engine
      .createPlayer('A', 30, HouseholdTier.M40)
      .copyWith(monthlyIncome: 5000);
  test(
      'per-job contributions and combined progressive estimate reconcile to the sen',
      () {
    final two = engine.setPartTime(worker, PartTimeJob.cafe);
    final slip = two.payslip;
    expect(slip.salary, 5000);
    expect(slip.shifts, 600);
    expect(slip.epf, 616);
    expect(slip.employerEpf, 728);
    expect(slip.socso, 27.5);
    expect(slip.eis, 11);
    expect(slip.annualChargeable, 53850);
    expect(slip.tax, 160.29);
    expect(slip.takeHome, 4785.21);
    expect(engine.setPartTime(two, null).takeHome, worker.takeHome);
    expect(engine.shoppingSavingsGoal(two), closeTo(4785.21 * .15, .001));
    expect(engine.projectedShoppingNet(two), 4785.21);
    final closed = engine.endMonth(two, resolvedEvent: quiet);
    expect(closed.player.bankBalance, closeTo(two.bankBalance + 4785.21, .001));
    expect(closed.result.balanceChange, 4785.21);
    expect(SpendingMonth.fromResult(two, closed.result).income, 4785.21);
    expect(closed.player.progressFor(two.careerPath).totalEarnings, 5000);
    final restored = PlayerState.fromJson(closed.player.toJson());
    expect(restored.retirementSavings, 1176);
    expect(restored.education.epfBalance, 168);
    expect(restored.takeHome, 4785.21);
    expect(
        PlayerState.fromJson(worker.toJson()..remove('retirementSavings'))
            .retirementSavings,
        0);
  });
  test('student allowance and school allowance stay untaxed, shifts are wages',
      () {
    final student = worker.copyWith(
        education: const Education(path: LifePath.degree), monthlyIncome: 900);
    expect(student.takeHome, 900);
    final combined = engine.setPartTime(student, PartTimeJob.cafe);
    expect(combined.payslip.allowance, 900);
    expect(combined.payslip.wages, 600);
    expect(combined.takeHome, 1430.15);
    expect(engine.setPartTime(worker, PartTimeJob.cafe, primary: true).takeHome,
        530.15);
    expect(worker.copyWith(age: 16, monthlyIncome: 440).takeHome, 440);
    expect(worker.copyWith(monthlyIncome: 0).payslip.deductions, 0);
  });
  test('progressive bands, individual rebate and insured wage ceiling', () {
    expect(Payslip.annualTax(0), 0);
    expect(Payslip.annualTax(20000), 0);
    expect(Payslip.annualTax(35000), 200);
    expect(Payslip.annualTax(35001), 600.06);
    expect(Payslip.annualTax(50000), 1500);
    expect(Payslip.annualTax(100000), 9400);
    expect(Payslip.annualTax(2000000), 528400);
    final high = Payslip.estimate(age: 36, gross: 16000);
    expect(high.socso, 29.75);
    expect(high.eis, 11.90);
    expect(Payslip.estimate(age: 35, gross: 5001).epf, 561);
    expect(Payslip.estimate(age: 60, gross: 5000).epf, 0);
  });
  for (final tier in HouseholdTier.values) {
    test(
        'a $tier household can meet its savings target for 12 months on net pay',
        () {
      var p = engine.createPlayer('A', 32, tier,
          careerLevel: CareerLevel.values[tier.index]);
      for (var i = 0; i < 12; i++) {
        final costs = engine.essentialTargetsFor(p);
        final spent = costs.values.fold<double>(0, (a, b) => a + b);
        final next = engine.endMonth(
            p.copyWith(bankBalance: p.bankBalance - spent, purchaseSpending: {
              for (final e in costs.entries) e.key.label: e.value
            }),
            resolvedEvent: quiet);
        expect(next.result.score, greaterThanOrEqualTo(80));
        expect(next.result.balanceChange,
            greaterThanOrEqualTo(engine.shoppingSavingsGoal(p)));
        expect(next.player.bankBalance,
            closeTo(p.bankBalance + p.takeHome - spent, .001));
        p = PlayerState.fromJson(next.player.toJson());
      }
    });
  }
}
