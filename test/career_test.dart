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
  test('three distinct occupations per tier', () {
    for (final tier in HouseholdTier.values) {
      expect(CareerPath.values.map((path) => path.occupationFor(tier)).toSet(),
          hasLength(3));
    }
  });
  test('career survives saves and legacy saves get a default', () {
    final player = GameEngine()
        .createPlayer('Test', 25, HouseholdTier.B40)
        .copyWith(careerPath: CareerPath.technical);
    expect(
        PlayerState.fromJson(player.toJson()).careerPath, CareerPath.technical);
    final legacy = player.toJson()..remove('careerPath');
    expect(PlayerState.fromJson(legacy).careerPath, CareerPath.service);
  });
  test('promotion advances each career and uses the new tier income', () {
    final data = HouseholdIncomeData.tryFromRows(incomeRows())!;
    final engine = QuietIncomeEngine(data);
    for (final tier in [HouseholdTier.B40, HouseholdTier.M40]) {
      for (final path in CareerPath.values) {
        final player = engine.createPlayer('Test', 25, tier).copyWith(
            careerPath: path,
            highScoreStreak: 2,
            quests: const [],
            purchaseSpending: const {
              'Groceries': 130,
              'Healthcare': 85,
              'Utilities': 150
            });
        final outcome = engine.endMonth(player);
        expect(outcome.player.tier.index, tier.index + 1);
        expect(outcome.player.careerPath, path);
        expect(
            outcome.player.occupation, path.occupationFor(outcome.player.tier));
        expect(outcome.player.occupation, isNot(player.occupation));
        expect(outcome.result.tierMessage, contains(outcome.player.occupation));
        expect(outcome.player.monthlyIncome,
            data.incomesFor(outcome.player.tier).first);
      }
    }
  });
  test('students retain allowance mode', () {
    final player = GameEngine().createPlayer('Student', 17, HouseholdTier.T20);
    expect(player.occupation, 'Student (parental allowance)');
    expect(player.monthlyIncome, inInclusiveRange(150, 600));
  });
}
