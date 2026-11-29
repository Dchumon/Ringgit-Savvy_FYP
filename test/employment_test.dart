import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';

class _EmploymentEngine extends GameEngine {
  _EmploymentEngine(int roll) : super(random: _ApplicationRandom(roll));

  @override
  double incomeForRole(CareerPath career, CareerLevel level) => 3000;

  @override
  LifeEvent rollEvent(PlayerState player) =>
      const LifeEvent('Quiet month', '', 0, 'sparkles');
}

class _ApplicationRandom implements Random {
  _ApplicationRandom(this.roll);

  final int roll;

  @override
  int nextInt(int max) => max == 100 ? roll : 0;

  @override
  double nextDouble() => 0;

  @override
  bool nextBool() => false;
}

void main() {
  test('unexpected expenses still cost money after job loss', () {
    final engine = GameEngine(random: Random(42));
    final player =
        engine.createPlayer('Worker', 30, HouseholdTier.B40).copyWith(
      monthlyIncome: 0,
      employment: const Employment(seekingWork: true),
      purchaseSpending: const {},
      assets: const [],
    );
    final costs = <String, double>{};
    for (var i = 0; i < 100; i++) {
      final outcome = engine.endMonth(player);
      final event = outcome.result.event;
      costs[event.title] = event.cost;
      expect(outcome.player.bankBalance, player.bankBalance - event.cost);
    }
    expect(costs, hasLength(6));
    expect(costs['Festive season'], 150);
    expect(costs['Quiet month'], 0);
    expect(costs.entries.where((event) => event.value == 0).map((e) => e.key),
        ['Quiet month']);
  });

  test(
      'three poor months warn, a recovery clears the warning, and four dismiss',
      () {
    final engine = _EmploymentEngine(50);
    var player = engine.createPlayer('Worker', 30, HouseholdTier.B40);
    for (var i = 1; i <= 3; i++) {
      final result = engine.endMonth(player);
      expect(result.result.employmentNotice,
          i == 3 ? EmploymentNotice.warning : null);
      player = result.player;
    }
    final saved = PlayerState.fromJson(player.toJson());
    expect(saved.employment.warned, isTrue);
    expect(saved.employment.recentMonths, hasLength(3));

    const essentials = {'Groceries': 130.0, 'Healthcare': 85.0};
    final recovery =
        engine.endMonth(saved.copyWith(purchaseSpending: essentials));
    expect(recovery.player.employment.warned, isFalse);
    expect(recovery.player.employment.poorMonthStreak, 0);

    final before = saved.copyWith(
      purchaseSpending: {...essentials, 'Transport': 3000},
      education: const Education(
          path: LifePath.degree,
          workStudy: true,
          employer: EmployerAid.reimbursement,
          applications: ['reimbursement']),
    );
    final fired = engine.endMonth(before);
    expect(fired.result.score, greaterThan(35));
    expect(fired.result.employmentNotice, EmploymentNotice.dismissed);
    expect(fired.player.monthlyIncome, 0);
    expect(fired.player.progressFor(before.careerPath).totalEarnings, 12000);
    expect(fired.player.education.paused, isTrue);
    expect(fired.player.education.employer, EmployerAid.none);
    expect(fired.player.education.refundDue, greaterThan(0));
  });

  test(
      'saved rejection limits applications and better spending improves the chance',
      () {
    final engine = _EmploymentEngine(58);
    var player = engine.createPlayer('Worker', 28, HouseholdTier.B40);
    for (var i = 0; i < 4; i++) {
      player = engine.endMonth(player).player;
    }
    final startChance = player.employment.hiringChance;
    final rejected = engine.applyForJob(player, CareerPath.technical);
    expect(rejected.hired, isFalse);
    final restored = PlayerState.fromJson(rejected.player.toJson());
    expect(engine.applyForJob(restored, CareerPath.service).hired, isNull);

    const essentials = {'Groceries': 130.0, 'Healthcare': 85.0};
    final optional = engine
        .endMonth(restored
            .copyWith(purchaseSpending: {...essentials, 'Transport': 100}))
        .player;
    final improved =
        engine.endMonth(restored.copyWith(purchaseSpending: essentials)).player;
    expect(improved.employment.hiringChance, greaterThan(startChance));
    expect(improved.employment.hiringChance,
        greaterThan(optional.employment.hiringChance));
    expect(improved.monthlyIncome, 0);
    expect(improved.progressFor(player.careerPath).totalEarnings, 12000);

    for (var i = 0; i < 2; i++) {
      player =
          engine.endMonth(player.copyWith(purchaseSpending: essentials)).player;
    }
    final accepted = engine.applyForJob(player, CareerPath.technical);
    expect(accepted.hired, isTrue);
    expect(accepted.player.employment.seekingWork, isFalse);
    expect(accepted.player.monthlyIncome, 3000);
    expect(accepted.player.careerPath, CareerPath.technical);
  });

  test('full-time students never build up a dismissal streak', () {
    final engine = _EmploymentEngine(50);
    var student = engine
        .createPlayer('Student', 18, HouseholdTier.B40)
        .copyWith(
            monthlyIncome: 900,
            education: const Education(path: LifePath.degree));
    for (var i = 0; i < 4; i++) {
      final result = engine.endMonth(student);
      expect(result.result.employmentNotice, isNull);
      student = result.player;
    }
    expect(student.employment.poorMonthStreak, 0);
    expect(student.employment.recentMonths, isEmpty);
  });
}
