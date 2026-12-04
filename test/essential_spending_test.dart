import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'home_fixture.dart';

class QuietGameEngine extends GameEngine {
  @override
  LifeEvent rollEvent(PlayerState player) => const LifeEvent('Quiet month', 'No surprise expenses.', 0, 'sparkles');
}

class RepairGameEngine extends GameEngine {
  @override
  LifeEvent rollEvent(PlayerState player) =>
      LifeEvent('Cracked screen', 'Phone repair', player.monthlyIncome * .25, 'phone');
}

void main() {
  final engine = QuietGameEngine();

  PlayerState household({HouseholdTier tier = HouseholdTier.B40, int age = 30}) => engine.createPlayer('Test household', age, tier).copyWith(
        monthlyIncome: age < 18 ? 150 : 4000,
        assets: age < 18 ? const [] : const [testHome],
        quests: const [],
      );

  Map<String, double> coveredEssentials(PlayerState player) => engine.essentialTargetsFor(player).map((type, target) => MapEntry(type.label, target));

  test('basket forecast reserves unpaid utilities once', () {
    final player = household().copyWith(purchaseSpending: {'Utilities': 40});
    const basket = 215.0;
    final preview = engine.projectedShoppingNet(player, basketTotal: basket);
    final checkout = player.copyWith(purchaseSpending: {
      'Utilities': player.utilityTotal,
      'Groceries': 130,
      'Healthcare': 85,
    });
    expect(engine.essentialGapsFor(player)[ProductType.utilities], 110);
    expect(preview, engine.endMonth(checkout).result.balanceChange);
  });

  for (final tier in HouseholdTier.values) {
    test('${tier.label} cannot earn a positive result by spending nothing', () {
      final player = household(tier: tier).copyWith(
            highScoreStreak: 2,
          );
      final outcome = engine.endMonth(player);

      expect(outcome.result.score, 0);
      expect(outcome.result.positive, isFalse);
      expect(outcome.result.questsCompleted, 0);
      expect(outcome.result.xpGained, 0);
      expect(outcome.player.highScoreStreak, 0);
      expect(outcome.player.tier.index, lessThanOrEqualTo(tier.index));
      expect(
          outcome.result.unmetEssentials,
          containsAll([
            'Groceries',
            'Healthcare',
            'Utilities'
          ]));
    });
  }

  test('optional shopping and completed quests cannot replace essentials', () {
    final player = household().copyWith(
      purchaseSpending: const {
        'Tech Accessories': 100,
        'Fashion & Apparel': 100,
        'Entertainment & Experiences': 100
      },
      quests: const [
        Quest(id: 'compare', title: 'Compare', description: '', target: 1, rewardXp: 60, progress: 1)
      ],
    );
    expect(engine.endMonth(player).result.score, 0);
  });

  test('covering essentials within income produces a positive score', () {
    final player = household();
    final outcome = engine.endMonth(player.copyWith(purchaseSpending: coveredEssentials(player)));

    expect(outcome.result.score, 85);
    expect(outcome.result.positive, isTrue);
    expect(outcome.result.unmetEssentials, isEmpty);
    expect(outcome.player.purchaseSpending, isEmpty);
    expect(outcome.result.actualExpenses['Utilities'], 150);
  });

  for (final missing in [
    ProductType.groceries,
    ProductType.healthcare,
    ProductType.utilities
  ]) {
    test('skipping ${missing.label} prevents a positive month', () {
      final player = household();
      final spending = coveredEssentials(player)..remove(missing.label);
      final outcome = engine.endMonth(player.copyWith(purchaseSpending: spending));

      expect(outcome.result.score, lessThan(55));
      expect(outcome.result.positive, isFalse);
      expect(outcome.result.unmetEssentials, contains(missing.label));
    });
  }

  test('larger optional purchases cannot inflate essential coverage', () {
    final player = household();
    final basics = coveredEssentials(player);
    final essentialsScore = engine.endMonth(player.copyWith(purchaseSpending: basics)).result.score;
    final extraScore = engine
        .endMonth(player.copyWith(
          purchaseSpending: {
            ...basics,
            'Tech Accessories': 500
          },
        ))
        .result
        .score;

    expect(extraScore, essentialsScore);
  });

  test('extra spending in one essential cannot replace another', () {
    final result = engine
        .endMonth(household().copyWith(
          purchaseSpending: const {
            'Groceries': 1000
          },
        ))
        .result;

    expect(result.score, lessThan(35));
    expect(result.unmetEssentials, [
      'Healthcare',
      'Utilities'
    ]);
  });

  test('overspending still makes a month difficult after essentials are met', () {
    final player = household();
    final result = engine
        .endMonth(player.copyWith(
          purchaseSpending: {
            ...coveredEssentials(player),
            'Cars': 5000
          },
        ))
        .result;

    expect(result.balanceChange, lessThan(0));
    expect(result.positive, isFalse);
    expect(result.score, lessThan(80));
  });

  test('services do not complete the utility bill quest', () {
    final player = household().copyWith(
      purchaseSpending: const {
        'Services': 250
      },
      quests: const [
        Quest(id: 'utility_budget', title: 'Utility essentials', description: '', target: 1, rewardXp: 80)
      ],
    );
    expect(engine.endMonth(player).result.questsCompleted, 0);
    expect(
        engine
            .endMonth(player.copyWith(purchaseSpending: const {
              'Utilities': 150
            }))
            .result
            .questsCompleted,
        1);
  });

  test('under-18 essentials are guardian-covered with no minimum spending', () {
    final player = household(age: 16);
    final targets = engine.essentialTargetsFor(player);
    expect(targets, {
      ProductType.groceries: 0,
      ProductType.healthcare: 0
    });
    expect(engine.endMonth(player).result.score, 85);
    expect(engine.endMonth(player).result.unmetEssentials, isEmpty);
    final saving = player.copyWith(quests: const [
      Quest(id: 'minor_save', title: 'Allowance keeper', description: '', target: 1, rewardXp: 90),
    ]);
    expect(engine.endMonth(saving).result.questsCompleted, 1);
    expect(engine.essentialTargetsFor(household(age: 18)), {
      ProductType.groceries: 130,
      ProductType.healthcare: 85,
      ProductType.utilities: 150,
    });
    expect(engine.endMonth(player.copyWith(purchaseSpending: coveredEssentials(player))).result.positive, isTrue);
  });

  test('existing saves and new utility spending round-trip correctly', () {
    final player = household();
    final legacy = PlayerState.fromJson(player.toJson());
    expect(engine.endMonth(legacy).result.score, 0);

    final saved = PlayerState.fromJson(player
        .copyWith(
          purchaseSpending: coveredEssentials(player),
        )
        .toJson());
    expect(saved.purchaseTotal, 365);
    expect(engine.endMonth(saved).result.score, 85);
  });

  test('youth quest set is separate and checks shopping and savings independently', () {
    const ids = {'minor_budget', 'minor_save', 'minor_compare'};
    for (final tier in HouseholdTier.values) {
      expect(engine.generateQuests(tier, 17).map((quest) => quest.id).toSet(),
          {...ids, 'shopping_unit_price', 'compare_lunch'});
      final adultIds =
          engine.generateQuests(tier, 18).map((quest) => quest.id).toSet();
      expect(adultIds.intersection(ids), isEmpty);
      expect(adultIds, contains('shopping_unit_price'));
    }
    final player = engine.createPlayer('Student', 17, HouseholdTier.B40)
        .copyWith(monthlyIncome: 100);
    expect(engine.endMonth(player).result.questsCompleted, 2);
    final atCap = player.copyWith(purchaseSpending: const {'Food & Snacks': 70});
    expect(engine.endMonth(atCap).result.questsCompleted, 2);
    expect(RepairGameEngine().endMonth(atCap).result.questsCompleted, 1);
    final aboveCap = player.copyWith(purchaseSpending: const {'Food & Snacks': 80});
    expect(engine.endMonth(aboveCap).result.questsCompleted, 1);
  });

  test('household size, tier and guardian support determine targets', () {
    final single = household();
    final large = single.copyWith(householdSize: 4);
    double target(PlayerState state) => engine.essentialTargetsFor(state)[ProductType.groceries]!;
    expect(target(large), greaterThan(target(single.copyWith(tier: HouseholdTier.T20))));
    expect(target(single.copyWith(tier: HouseholdTier.M40)), greaterThan(target(single)));
    expect(target(large.copyWith(age: 17)), 0);
    expect(PlayerState.fromJson(large.toJson()).householdSize, 4);
    final legacy = single.toJson()..remove('householdSize')..remove('staysWithFamily')..remove('walkableCommute');
    final loaded = PlayerState.fromJson(legacy);
    expect(loaded.householdSize, 1);
    expect(loaded.staysWithFamily && loaded.walkableCommute, isTrue);
  });

  test('housing instability has a stronger effect than unreliable transport', () {
    final family = household().copyWith(assets: []);
    HouseholdWellbeing close(PlayerState p) => engine.endMonth(p).player.wellbeing;
    final baseline = close(family);
    final unstable = family.copyWith(staysWithFamily: false);
    final first = engine.endMonth(unstable).player;
    expect(first.wellbeing.stress - baseline.stress, 14);
    expect(first.monthsWithoutShelter, 1);
    expect(close(unstable.copyWith(monthsWithoutShelter: 1)).health, lessThan(first.wellbeing.health));
    final isolated = family.copyWith(walkableCommute: false);
    expect(close(isolated).stress - baseline.stress, 5);
    final bus = isolated.copyWith(purchases: const [PurchaseLine(itemId: 'pass', name: 'Transit Monthly Pass',
      type: ProductType.transport, plan: PaymentPlan.once, unitPaid: 100, quantity: 1)]);
    expect(bus.lacksTransport, isFalse);
    expect(unstable.copyWith(age: 17).lacksShelter, isFalse);
    expect(unstable.copyWith(assets: [testHome]).lacksShelter, isFalse);
  });

  test('older saves replace retired quests and retain completed debt quests', () {
    const debt = Quest(
      id: 'debt_free', title: 'Clear the title', description: '',
      target: 1, rewardXp: 110,
    );
    final adult = household(tier: HouseholdTier.T20);
    expect(engine.restoreQuests(adult.copyWith(quests: [debt]))
        .map((quest) => quest.id), isNot(contains(debt.id)));
    final completed = debt.copyWith(progress: 1);
    expect(engine.restoreQuests(adult.copyWith(quests: [completed])),
        contains(completed));
  });

  test('adult grocery and healthcare quests use spending targets', () {
    final player = household(tier: HouseholdTier.M40).copyWith(quests: const [
      Quest(id: 'groceries', title: '', description: '', target: 1, rewardXp: 60),
      Quest(id: 'health_ready', title: '', description: '', target: 1, rewardXp: 75),
    ]);
    final covered = player.copyWith(
      purchaseSpending: coveredEssentials(player),
    );
    final liveQuests = engine.currentQuests(covered);
    expect(liveQuests.every((quest) => quest.complete), isTrue);
    expect(engine.endMonth(covered).result.questsCompleted, 2);

    final refunded = covered.copyWith(
      quests: liveQuests,
      purchaseSpending: const {'Groceries': 129, 'Healthcare': 84},
    );
    expect(engine.currentQuests(refunded).any((quest) => quest.complete), isFalse);
    expect(engine.endMonth(refunded).result.questsCompleted, 0);
  });
}
