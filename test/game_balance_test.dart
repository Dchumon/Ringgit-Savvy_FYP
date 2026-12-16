import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';

const quiet = LifeEvent('Quiet month', '', 0, 'sun');

void main() {
  late GameEngine engine;
  late PlayerState adult;
  setUp(() {
    engine = GameEngine(random: Random(47));
    adult = engine.createPlayer('A', 25, HouseholdTier.B40).copyWith(
      staysWithFamily: true,
      walkableCommute: true,
      householdSize: 1,
      monthlyIncome: 2000,
      bankBalance: 5000,
      quests: const [],
    );
  });

  PlayerState cover(PlayerState p) {
    final spending = {
      for (final e in engine.essentialTargetsFor(p).entries)
        e.key.label: e.value
    };
    return p.copyWith(
      purchaseSpending: spending,
      bankBalance:
          p.bankBalance - spending.values.fold<double>(0, (a, b) => a + b),
    );
  }

  test('starter and purchased homes share bills and reserve utilities once',
      () {
    final homes =
        ShopScreenState.catalog.where((e) => e.type == ProductType.home);
    expect(homes.length, greaterThanOrEqualTo(9));
    for (final home in homes) {
      final starter = OwnedAsset.fullyPaid(home);
      final bought =
          OwnedAsset.fromJson({...starter.toJson(), 'id': '${home.id}_1234'});
      final p =
          adult.copyWith(assets: [starter], cpiFactors: const {'04': 1.1});
      expect(p.utilityLines, p.copyWith(assets: [bought]).utilityLines,
          reason: home.id);
      if (home.id == 'kampung_home') expect(p.utilityTotal, 121);
      final expected = 1766.35 - 215 - p.utilityTotal;
      expect(engine.afterEssentialTargets(p), closeTo(expected, .001));
      expect(engine.afterEssentialTargets(cover(p)), closeTo(expected, .001));
      expect(
          engine.endMonth(cover(p), resolvedEvent: quiet).result.balanceChange,
          closeTo(expected, .001));
    }
  });

  test('a missing sen blocks the top band and prevents Stress relief', () {
    const relief = LifeEvent('Good news', '', 0, 'sun',
        wellbeing: (health: 0, stress: -10, joy: 0));
    final p = cover(adult);
    final short = p.copyWith(
        purchaseSpending: {...p.purchaseSpending, 'Healthcare': 84.99});
    final result = engine.endMonth(short, resolvedEvent: relief);
    expect(result.result.score, 79);
    expect(result.result.positive, isFalse);
    expect(result.player.highScoreStreak, 0);
    expect(result.player.wellbeing.stress, 31);
    expect(result.player.employment.recentMonths.first.controlledSpending,
        isFalse);
    final full = engine.endMonth(p, resolvedEvent: relief);
    expect(full.result.score, greaterThanOrEqualTo(80));
    expect(full.result.positive, isTrue);
    expect(full.player.wellbeing.stress, lessThan(30));
  });

  test('break-even is stable to the sen and a deeper shortfall scores lower',
      () {
    final p = cover(adult);
    final even = p.copyWith(
        monthlyIncome: 245.85,
        purchaseSpending: {...p.purchaseSpending, 'Other': .10});
    final result = engine.endMonth(even, resolvedEvent: quiet);
    expect(result.result.balanceChange, 0);
    expect(result.result.score, 70);
    expect(result.player.wellbeing.stress, lessThan(30));
    final shallow =
        engine.endMonth(p.copyWith(monthlyIncome: 195), resolvedEvent: quiet);
    final deep =
        engine.endMonth(p.copyWith(monthlyIncome: 130), resolvedEvent: quiet);
    expect(deep.result.score, lessThan(shallow.result.score));
    expect(deep.player.wellbeing.stress, greaterThan(30));
  });

  test(
      'warning pauses a new offer and recovery unlocks it without losing tenure',
      () {
    final warned = engine.endMonth(
        adult.copyWith(
            monthsInRole: 11, employment: const Employment(poorMonthStreak: 2)),
        resolvedEvent: quiet);
    expect(warned.result.employmentNotice, EmploymentNotice.warning);
    expect(warned.player.availablePromotion, isNull);
    final recovered =
        engine.endMonth(cover(warned.player), resolvedEvent: quiet);
    expect(recovered.player.availablePromotion, isNotNull);
    expect(warned.player.monthsInRole, 12);
    expect(recovered.player.monthsInRole, 0);
    expect(recovered.player.progressFor(adult.careerPath).completedJobs, 2);
    final fired = engine.endMonth(warned.player, resolvedEvent: quiet).player;
    expect(fired.employment.seekingWork, isTrue);
    expect(fired.availablePromotion, isNull);
    expect(fired.wellbeing.stress,
        greaterThanOrEqualTo(warned.player.wellbeing.stress + 8));
    final skipped = engine.endMonth(fired, resolvedEvent: quiet).player;
    final paid = engine.endMonth(cover(fired), resolvedEvent: quiet).player;
    expect(skipped.employment.recentMonths.first.controlledSpending, isFalse);
    expect(paid.employment.recentMonths.first.controlledSpending, isTrue);
  });

  test('new prices and cash on hand constrain next month’s goals', () {
    final home = OwnedAsset.fullyPaid(
        ShopScreenState.catalog.firstWhere((e) => e.id == 'kampung_home'));
    final p = cover(adult.copyWith(monthlyIncome: 400, assets: [home]));
    for (var i = 0; i < 40; i++) {
      final next = engine.endMonth(p, resolvedEvent: quiet, nextPrices: (next) {
        expect(next.month, 2);
        return next.copyWith(cpiFactors: const {'01': 2, '04': 2});
      }).player;
      expect(engine.afterEssentialTargets(next), lessThan(0));
      expect(
          next.quests.where((q) =>
              q.id.startsWith('save') ||
              const {'emergency', 'budget_all', 'calm_month'}.contains(q.id)),
          isEmpty);
      final broke = engine.startQuestMonth(next.copyWith(bankBalance: 1));
      expect(broke.quests.map((q) => q.id).toSet(), hasLength(5));
      expect(
          broke.quests.where((q) => const {
                'pay_bills',
                'groceries',
                'health_ready',
                'give',
                'transit_plan'
              }.contains(q.id)),
          isEmpty);
    }
  });

  test('first-month estimates cover tuition and shifts across random starts',
      () {
    final workloads = <int>{};
    var foundStudent = false;
    var foundShortfall = false;
    for (var i = 0; i < 300; i++) {
      final p = engine.randomStartingPlayer(ShopScreenState.catalog);
      final estimate = engine.afterEssentialTargets(p);
      final closed = engine.endMonth(cover(p), resolvedEvent: quiet);
      expect(closed.result.balanceChange, closeTo(estimate, .001));
      workloads.add(p.workloadStress);
      foundStudent |= p.education.fullTimeStudent;
      if (estimate < 0) {
        foundShortfall = true;
        expect(closed.player.wellbeing.stress, greaterThan(p.wellbeing.stress));
      }
    }
    expect(workloads, {0, 2, 4});
    expect(foundStudent, isTrue);
    expect(foundShortfall, isTrue);
  });

  test('workload adds once after the pressure floor, even with high Joy', () {
    final p = adult.copyWith(
      wellbeing: const HouseholdWellbeing(joy: 90),
      purchaseSpending: const {'Groceries': 130, 'Healthcare': 84.99},
    );
    final studying = engine.startAdultStudy(p.copyWith(education:p.education.copyWith(credential:LifePath.foundation)), LifePath.degree,
        privateInstitution: false,
        requestEpf: false,
        employer: EmployerAid.none,
        requestLoan: false);
    final shifts = engine.setPartTime(p, PartTimeJob.event);
    for (final (player, expected) in [(p, 31), (studying, 33), (shifts, 35)]) {
      final result = engine.endMonth(player, resolvedEvent: quiet);
      expect(result.player.wellbeing.stress, expected);
    }
  });

  for (final tier in HouseholdTier.values) {
    test(
        '36 months in ${tier.name} preserve pay, budget and distinct goals after restore',
        () {
      var p = engine.startQuestMonth(adult.copyWith(tier: tier));
      for (var i = 0; i < 36; i++) {
        final estimate = engine.afterEssentialTargets(p);
        final previous = p;
        final outcome = engine.endMonth(cover(p), resolvedEvent: quiet);
        p = PlayerState.fromJson(outcome.player.toJson());
        expect(outcome.result.balanceChange, estimate);
        expect(p.bankBalance, closeTo(previous.bankBalance + estimate, .001));
        expect(outcome.result.score, inInclusiveRange(80, 100));
        expect(p.wellbeing.stress, inInclusiveRange(0, 100));
        expect(p.quests.map((q) => q.id).toSet(), hasLength(5));
        expect(p.monthlyIncome, 2000);
        expect(p.xp, greaterThan(previous.xp));
      }
      expect(p.age, 28);
      expect(p.monthsInRole, 24);
      expect(p.progressFor(p.careerPath).completedJobs, 36);
      expect(p.progressFor(p.careerPath).totalEarnings, 72000);
    });
  }
}
