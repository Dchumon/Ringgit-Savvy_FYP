import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

class _Roll implements Random {
  _Roll(this.age, this.roll);
  final int age, roll;
  @override
  int nextInt(int max) => max == 12
      ? age - 19
      : max == 100
          ? roll
          : 0;
  @override
  double nextDouble() => 0.5;
  @override
  bool nextBool() => true;
}

void main() {
  test('displayed age odds match all 100 outcomes at each starting age', () {
    for (var age = 19; age <= 30; age++) {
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

  test('shift wages replace salary and persist alongside study allowance', () {
    final engine = GameEngine(random: Random(19));
    final adult = engine.createPlayer('Alex', 19, HouseholdTier.B40);
    final minor = adult.copyWith(age: 17);
    expect(engine.setPartTime(minor, PartTimeJob.cafe), same(minor));
    final worker = engine.setPartTime(adult, PartTimeJob.event);
    expect(worker.monthlyIncome, 600);
    expect(engine.endMonth(worker).player.monthsInRole, 0);
    final student = adult.copyWith(
        education: const Education(path: LifePath.degree), monthlyIncome: 900);
    final hired = engine.setPartTime(student, PartTimeJob.retail);
    final loaded = PlayerState.fromJson(engine.endMonth(hired).player.toJson());
    expect(loaded.partTimeJob, PartTimeJob.retail);
    expect(loaded.monthlyIncome, 1550);
    expect(engine.setPartTime(loaded, PartTimeJob.cafe).monthlyIncome, 1500);
    expect(engine.setPartTime(loaded, null).monthlyIncome, 900);
  });
}
