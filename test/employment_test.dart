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
  test('all extreme scores recover together without spending money', () {
    final engine = GameEngine();
    final before = engine.createPlayer('Household', 25, HouseholdTier.B40).copyWith(
      bankBalance: 0,
      wellbeing: const HouseholdWellbeing(health: 0, stress: 100, joy: 0),
    );
    final event = engine.rollEvent(before);
    expect(event.choices, hasLength(2));
    for (var i = 0; i < event.choices.length; i++) {
      final outcome = engine.endMonth(before, resolvedEvent: event.resolve(i));
      expect(outcome.result.event.cost, 0);
      expect(outcome.player.wellbeing.health, greaterThan(0));
      expect(outcome.player.wellbeing.stress, lessThan(100));
      expect(outcome.player.wellbeing.joy, greaterThan(0));
    }
  });
  test('random setup assigns exactly 80 B40, 18 M40 and 2 T20 rolls', () {
    final counts = <HouseholdTier, int>{};
    for (var roll = 0; roll < 100; roll++) {
      final setup =
          GameEngine(random: _ApplicationRandom(roll)).randomHousehold();
      counts.update(setup.tier, (count) => count + 1, ifAbsent: () => 1);
    }
    expect(counts,
        {HouseholdTier.B40: 80, HouseholdTier.M40: 18, HouseholdTier.T20: 2});
  });

  test('wellbeing survives saves and legacy saves get starting values', () {
    final engine = GameEngine(random: _ApplicationRandom(0));
    final player = engine.createPlayer('Student', 16, HouseholdTier.B40);
    final event = engine.rollEvent(player);
    final fast =
        engine.endMonth(player, resolvedEvent: event.resolve(0)).player;
    final cheap =
        engine.endMonth(player, resolvedEvent: event.resolve(1)).player;
    expect(cheap.wellbeing.stress, fast.wellbeing.stress + 5);
    expect(cheap.wellbeing.health, greaterThan(player.wellbeing.health));
    expect(cheap.wellbeing.joy, greaterThan(player.wellbeing.joy));
    expect(PlayerState.fromJson(cheap.toJson()).wellbeing.toJson(),
        cheap.wellbeing.toJson());
    final legacy = PlayerState.fromJson(cheap.toJson()..remove('wellbeing'));
    expect(legacy.wellbeing.toJson(), const HouseholdWellbeing().toJson());
    expect(legacy.healthScore, cheap.healthScore);
  });
  test('the chosen scenario cost is applied once and recorded in history', () {
    final engine = GameEngine(random: _ApplicationRandom(0));
    final player = engine.createPlayer('Student', 16, HouseholdTier.B40);
    final event = engine.rollEvent(player);
    final resolved = event.resolve(1);
    final outcome = engine.endMonth(player, resolvedEvent: resolved);
    final history = SpendingMonth.fromResult(player, outcome.result);

    expect(event.title, 'School project');
    expect(resolved.cost, lessThan(event.cost));
    expect(outcome.result.event, same(resolved));
    expect(outcome.result.balanceChange,
        closeTo(player.monthlyIncome - resolved.cost, 0.01));
    expect(history.expenses['Life event'], resolved.cost);
  });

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
      education: const Education(
          path: LifePath.degree,
          workStudy: true,
          employer: EmployerAid.reimbursement,
          applications: ['reimbursement']),
    );
    final fired = engine.endMonth(before);
    expect(fired.result.score, lessThan(35));
    expect(fired.result.employmentNotice, EmploymentNotice.dismissed);
    expect(fired.player.wellbeing.stress, greaterThanOrEqualTo((before.wellbeing.stress + 8).clamp(0, 100)));
    expect(fired.player.monthlyIncome, 0);
    expect(fired.player.progressFor(before.careerPath).totalEarnings, 12000);
    expect(fired.player.education.paused, isTrue);
    expect(fired.player.education.employer, EmployerAid.none);
    expect(fired.player.education.refundDue, greaterThan(0));
  });

  test('saving cash while skipping essentials still increases Stress', () {
    final engine = _EmploymentEngine(50);
    final player = engine.createPlayer('Worker', 30, HouseholdTier.B40)
        .copyWith(staysWithFamily: true, walkableCommute: true);
    final outcome = engine.endMonth(player);
    expect(outcome.result.score, lessThan(35));
    expect(outcome.result.balanceChange, greaterThan(0));
    expect(outcome.player.wellbeing.stress, greaterThanOrEqualTo(player.wellbeing.stress + 2));
  });
  test('break-even and deficit months clear a warning with a passing score', () {
    final engine = _EmploymentEngine(50);
    final warned = engine.createPlayer('Worker', 30, HouseholdTier.B40).copyWith(
          employment: const Employment(poorMonthStreak: 3),
          monthlyIncome: 3000,
        );
    for (final monthlyNet in [0.0, -500.0]) {
      final outcome = engine.endMonth(warned.copyWith(purchaseSpending: {
        'Groceries': 130,
        'Healthcare': 85,
        'Transport': warned.takeHome - 215 - monthlyNet,
      }));
      expect(outcome.result.balanceChange, monthlyNet);
      expect(outcome.result.score, greaterThanOrEqualTo(35));
      expect(outcome.result.employmentNotice, isNull);
      expect(outcome.player.monthlyIncome, warned.monthlyIncome);
      expect(outcome.player.employment.poorMonthStreak, 0);
    }
  });

  test('loading a saved warning drops past months with a passing score', () {
    const old = Employment(poorMonthStreak: 3, recentMonths: [
      HiringMonth(30, controlledSpending: false),
      HiringMonth(35, controlledSpending: false),
      HiringMonth(20, controlledSpending: true),
    ]);
    final restored = Employment.fromJson(old.toJson());
    expect(restored.poorMonthStreak, 1);
    expect(restored.warned, isFalse);
    expect(restored.hiringChance, old.hiringChance);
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
    final rejected =
        engine.applyForJob(player, CareerPath.technical, correctAnswers: 1);
    expect(rejected.hired, isFalse);
    final restored = PlayerState.fromJson(rejected.player.toJson());
    expect(
        engine
            .applyForJob(restored, CareerPath.service, correctAnswers: 2)
            .hired,
        isNull);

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
    final accepted =
        engine.applyForJob(player, CareerPath.technical, correctAnswers: 2);
    expect(accepted.hired, isTrue);
    expect(accepted.player.employment.seekingWork, isFalse);
    expect(accepted.player.monthlyIncome, 3000);
    expect(accepted.player.careerPath, CareerPath.technical);
  });

  test(
      'interview adds 40 points and records rejection for the next three months',
      () {
    final engine = _EmploymentEngine(85);
    final player =
        engine.createPlayer('Worker', 28, HouseholdTier.B40).copyWith(
              monthsInRole: 3,
              employment: const Employment(
                  recentMonths: [HiringMonth(0, controlledSpending: true)]),
            );
    expect(player.employment.hiringChance, 45);
    expect(player.employment.chanceWithCorrectAnswers(1), 65);
    expect(player.employment.chanceWithCorrectAnswers(2), 85);
    final rejected =
        engine.applyForJob(player, CareerPath.technical, correctAnswers: 2);
    expect(rejected.hired, isFalse);
    expect(rejected.player.monthlyIncome, player.monthlyIncome);
    expect(rejected.player.monthsInRole, player.monthsInRole);
    expect(rejected.player.careerPath, player.careerPath);
    expect(rejected.player.employment.seekingWork, isFalse);

    final passingEngine = _EmploymentEngine(0);
    var restored = PlayerState.fromJson(rejected.player.toJson());
    for (var i = 0; i < Employment.rejectionMonths; i++) {
      restored = engine.endMonth(restored).player;
      expect(
          passingEngine
              .applyForJob(restored, CareerPath.technical, correctAnswers: 2)
              .hired,
          isNull);
      expect(
          passingEngine
              .applyForJob(restored, CareerPath.business, correctAnswers: 2)
              .hired,
          isTrue);
    }
    restored = engine.endMonth(restored).player;
    expect(restored.employment.reapplyMonths, isEmpty);
    expect(
        passingEngine
            .applyForJob(restored, CareerPath.technical, correctAnswers: 2)
            .hired,
        isTrue);
    expect(
        passingEngine
            .applyForJob(player, CareerPath.technical, correctAnswers: 0)
            .hired,
        isFalse);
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
