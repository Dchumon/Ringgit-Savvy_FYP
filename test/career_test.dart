import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'dosm_income_test.dart' show QuietIncomeEngine, incomeRows;
import 'package:rumah_ku_game/src/income_data.dart';

void main() {
  test('recorded jobs advance to Senior and preserve earned salary on reload',
      () {
    final engine =
        QuietIncomeEngine(HouseholdIncomeData.tryFromRows(incomeRows())!);
    final player = engine.createPlayer('Test', 25, HouseholdTier.B40).copyWith(
      careerPath: CareerPath.technical,
      monthlyIncome: 3456.78,
      careerProgress: const {
        'technical': CareerProgress(completedJobs: 24, totalEarnings: 50000)
      },
    );
    final outcome = engine.endMonth(player);
    final progress = outcome.player.progressFor(CareerPath.technical);
    expect(progress.completedJobs, 25);
    expect(progress.isSenior, isTrue);
    expect(progress.rankProgress, 1);
    expect(progress.totalEarnings, 53456.78);
    expect(outcome.player.progressFor(CareerPath.service).completedJobs, 0);
    expect(
        outcome.player.bankBalance, player.bankBalance + player.monthlyIncome);
    final restored = PlayerState.fromJson(outcome.player.toJson());
    expect(restored.progressFor(CareerPath.technical).totalEarnings,
        progress.totalEarnings);
    final legacy = player.toJson()..remove('careerProgress');
    expect(PlayerState.fromJson(legacy).careerProgress, isEmpty);
  });
  test('promotions retain career history and minors do not earn job credit',
      () {
    final engine =
        QuietIncomeEngine(HouseholdIncomeData.tryFromRows(incomeRows())!);
    final player = engine.createPlayer('Test', 25, HouseholdTier.B40).copyWith(
      highScoreStreak: 2,
      quests: const [],
      purchaseSpending: const {'Groceries': 130, 'Healthcare': 85},
      careerProgress: const {
        'service': CareerProgress(completedJobs: 8, totalEarnings: 12000)
      },
    );
    final next = engine.endMonth(player).player;
    expect(next.tier, HouseholdTier.M40);
    expect(next.occupation, player.occupation);
    expect(next.monthlyIncome, player.monthlyIncome);
    expect(next.progressFor(CareerPath.service).completedJobs, 9);
    expect(next.progressFor(CareerPath.service).totalEarnings,
        12000 + player.monthlyIncome);
    expect(
        engine
            .endMonth(engine.createPlayer('Student', 17, HouseholdTier.B40))
            .player
            .careerProgress,
        isEmpty);
  });
  test('three distinct salaried occupations are available per career level',
      () {
    for (final level in CareerLevel.values) {
      expect(
          CareerPath.values
              .map((path) => path.occupationForLevel(level))
              .toSet(),
          hasLength(3));
    }
  });
  test('career survives saves and legacy saves get a default', () {
    final player = GameEngine()
        .createPlayer('Test', 25, HouseholdTier.B40)
        .copyWith(careerPath: CareerPath.technical);
    expect(
        PlayerState.fromJson(player.toJson()).careerPath, CareerPath.technical);
    final legacy = player.copyWith(tier: HouseholdTier.T20).toJson()
      ..remove('careerPath')
      ..remove('careerLevel');
    final migrated = PlayerState.fromJson(legacy);
    expect(migrated.careerPath, CareerPath.service);
    expect(migrated.careerLevel, CareerLevel.advanced);
    expect(migrated.monthlyIncome, player.monthlyIncome);
  });
  test('career promotions depend on months in role and persist salary offers',
      () {
    final data = HouseholdIncomeData.tryFromRows(incomeRows())!;
    final engine = QuietIncomeEngine(data);
    for (final tier in [HouseholdTier.B40, HouseholdTier.M40]) {
      for (final path in CareerPath.values) {
        final level = CareerLevel.values[tier.index];
        final player = engine
            .createPlayer('Test', 25, tier,
                careerPath: path, careerLevel: level)
            .copyWith(
                monthsInRole: 11,
                quests: const [],
                purchaseSpending: const {
              'Groceries': 130,
              'Healthcare': 85,
              'Utilities': 150
            });
        final outcome = engine.endMonth(player);
        expect(outcome.player.tier, tier);
        expect(outcome.result.careerPromotion, isTrue);
        expect(outcome.player.careerLevel.index, level.index + 1);
        expect(outcome.player.careerPath, path);
        expect(outcome.player.occupation,
            path.occupationForLevel(outcome.player.careerLevel));
        expect(outcome.player.occupation, isNot(player.occupation));
        expect(outcome.player.monthlyIncome, greaterThan(player.monthlyIncome));
        final restored = PlayerState.fromJson(outcome.player.toJson());
        expect(engine.endMonth(restored).player.monthlyIncome,
            restored.monthlyIncome);
      }
    }
  });
  test('switching jobs draws a fixed offer and cannot be repeated that month',
      () {
    final engine = GameEngine();
    final player = engine
        .createPlayer('Worker', 25, HouseholdTier.T20)
        .copyWith(
            employment: const Employment(
                recentMonths: [HiringMonth(100, controlledSpending: true)]));
    expect(player.careerLevel, CareerLevel.entry);
    expect(
        engine.applyForJob(player, player.careerPath, correctAnswers: 2).hired,
        isNull);
    final switched = engine
        .applyForJob(player, CareerPath.technical, correctAnswers: 2)
        .player;
    expect(switched.monthlyIncome, inInclusiveRange(2160, 2640));
    expect(switched.monthsInRole, 0);
    expect(
        engine
            .applyForJob(switched, CareerPath.business, correctAnswers: 2)
            .hired,
        isNull);
    expect(
        engine.endMonth(switched).player.monthlyIncome, switched.monthlyIncome);
  });

  test('former business owners can load their saves and apply for a job', () {
    final engine =
        QuietIncomeEngine(HouseholdIncomeData.tryFromRows(incomeRows())!);
    final legacy = engine
        .createPlayer('Worker', 25, HouseholdTier.B40)
        .copyWith(
          bankBalance: 1000,
          monthsInRole: 6,
          purchaseSpending: const {'Business startup capital': 5000},
          education: const Education(
            path: LifePath.degree,
            workStudy: true,
            monthsStudied: 4,
          ),
          employment: const Employment(
            lastApplicationMonth: 1,
            recentMonths: [HiringMonth(80, controlledSpending: true)],
          ),
        )
        .toJson()
      ..['careerPath'] = 'owner'
      ..['businessCapital'] = 5000
      ..['monthlyIncome'] = 16000;

    final player = PlayerState.fromJson(legacy);
    expect(player.occupation, 'Looking for work');
    expect(player.monthlyIncome, 0);
    expect(player.bankBalance, 1000);
    expect(player.purchaseTotal, 5000);
    expect(player.monthsInRole, 0);
    expect(player.employment.hiringChance, 81);
    expect(player.education.paused, isTrue);
    expect(player.education.monthsStudied, 4);
    final application =
        engine.applyForJob(player, CareerPath.technical, correctAnswers: 2);
    expect(application.hired, isTrue);
    expect(application.player.monthlyIncome, 2400);
    expect(engine.endMonth(player).player.monthlyIncome, 0);
    expect(
        PlayerState.fromJson(player.toJson()).employment.seekingWork, isTrue);
  });

  test('students retain allowance mode', () {
    final player = GameEngine().createPlayer('Student', 17, HouseholdTier.T20);
    expect(player.occupation, 'Student (parental allowance)');
    expect(player.monthlyIncome, inInclusiveRange(150, 600));
  });
}
