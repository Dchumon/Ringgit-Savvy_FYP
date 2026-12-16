import 'dart:math';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

class _Roll implements Random {
  _Roll(this.age, this.roll);
  final int age, roll;
  @override
  int nextInt(int max) => max == 28
      ? age - 18
      : max == 100
          ? roll
          : 0;
  @override
  double nextDouble() => 0.5;
  @override
  bool nextBool() => true;
}

void main() {
  test('random profiles preserve study progress, prior borrowing and optional history', () {
    final engine = GameEngine(random: Random(42));
    final ages = <int>{};
    var olderWorker = false, secondYear = false, masters = false;
    for (var draw = 0; draw < 1500; draw++) {
      final player = engine.randomStartingPlayer(ShopScreenState.catalog);
      final plan = player.education;
      ages.add(player.age);
      olderWorker |= player.age >= 38 && !plan.studying && plan.credential == null;
      if (!plan.studying) continue;
      expect(plan.field != null,plan.path.hasField);
      if (plan.path == LifePath.degree) {
        expect(plan.canPursueDegree, isTrue);
        expect(player.age, greaterThanOrEqualTo(19));
        expect(plan.monthsStudied, lessThanOrEqualTo((player.age - 19) * 12));
      }
      if(plan.path == LifePath.aLevels) {
        expect(plan.privateInstitution,isTrue);
        expect(plan.ptptn,isFalse);
      }
      secondYear |= player.age == 20 && plan.path == LifePath.degree && plan.monthsStudied ~/ 12 == 1;
      masters |= player.age == 26 && plan.path == LifePath.masters && plan.monthsStudied < 12;
      expect(plan.monthsStudied, lessThan(plan.duration));
      if (plan.path == LifePath.masters) expect(plan.credential, LifePath.degree);
      final priorDraws = List.generate(plan.monthsStudied, (month) =>
          plan.copyWith(monthsStudied: month).borrowing(player.age)).fold<double>(0, (a,b) => a+b);
      expect(plan.debt, closeTo(priorDraws, .005));
      if (plan.fullTimeStudent) expect(player.monthlyIncome, 900 + (player.partTimeJob?.monthlyPay ?? 0));
      expect(PlayerState.fromJson(player.toJson()).education.monthsStudied, plan.monthsStudied);
    }
    expect(ages, Set.of(List.generate(28, (i) => 18 + i)));
    expect(olderWorker && secondYear && masters, isTrue);
  });
  test('displayed age odds match all 100 outcomes at each starting age', () {
    for (var age = 18; age <= 45; age++) {
      final odds = GameEngine.careerOdds(age);
      final levels = [
        for (var roll = 0; roll < 100; roll++)
          GameEngine(random: _Roll(age, roll)).randomHousehold().level
      ];
      expect(levels.where((l) => l == CareerLevel.entry).length, odds.entry);
      expect(levels.where((l) => l == CareerLevel.experienced).length,
          odds.experienced);
      expect(
          levels.where((l) => l == CareerLevel.advanced).length, odds.advanced);
    }
  });

  test('shifts supplement salary and persist alongside study allowance', () {
    final engine = GameEngine(random: Random(19));
    final adult = engine.createPlayer('Alex', 19, HouseholdTier.B40);
    final minor = adult.copyWith(age: 17);
    expect(engine.setPartTime(minor, PartTimeJob.cafe), same(minor));
    final worker = engine.setPartTime(adult, PartTimeJob.event);
    expect(worker.monthlyIncome, adult.monthlyIncome + 600);
    expect(worker.workloadStress, 4);
    expect(
        engine
            .setPartTime(PlayerState.fromJson(worker.toJson()), null)
            .monthlyIncome,
        adult.monthlyIncome);
    final combined = engine.startAdultStudy(adult, LifePath.diploma,
        privateInstitution: false,
        requestEpf: false,
        employer: EmployerAid.none,
        requestLoan: false);
    expect(combined.workloadStress, 2);
    expect(engine.setPartTime(combined, PartTimeJob.cafe), same(combined));
    expect(
        engine.startAdultStudy(worker, LifePath.diploma,
            privateInstitution: false,
            requestEpf: false,
            employer: EmployerAid.none,
            requestLoan: false),
        same(worker));
    expect(adult.workloadStress, 0);
    final event = engine.rollEvent(adult);
    final baseline = engine.endMonth(
        adult.copyWith(monthlyIncome: worker.monthlyIncome),
        resolvedEvent: event);
    final extra = engine.endMonth(worker, resolvedEvent: event);
    expect(extra.player.wellbeing.stress, baseline.player.wellbeing.stress + 4);
    expect(engine.endMonth(worker).player.monthsInRole, 1);
    final student = adult.copyWith(
        education: const Education(path: LifePath.degree), monthlyIncome: 900);
    final hired = engine.setPartTime(student, PartTimeJob.retail);
    final loaded = PlayerState.fromJson(engine.endMonth(hired).player.toJson());
    expect(loaded.workloadStress, 2);
    expect(loaded.partTimeJob, PartTimeJob.retail);
    expect(loaded.monthlyIncome, 1550);
    expect(engine.setPartTime(loaded, PartTimeJob.cafe).monthlyIncome, 1500);
    expect(engine.setPartTime(loaded, null).monthlyIncome, 900);
  });
}
