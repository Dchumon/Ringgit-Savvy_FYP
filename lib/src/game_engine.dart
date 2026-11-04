import 'dart:math';

import 'models.dart';

class GameEngine {
  GameEngine({Random? random}) : _random = random ?? Random();
  final Random _random;

  static const autoQuestIds = <String>{
    'minor_budget',
    'minor_save',
    'minor_compare',
    'minor_grocery',
    'minor_transport',
    'budget_all',
    'compare',
    'groceries',
    'save5',
    'utility_budget',
    'transit_plan',
    'save15',
    'emergency',
    'health_ready',
    'save25',
    'debt_free',
    'give',
  };

  static const adultCategories = <String>[
    'Groceries',
    'Utilities',
    'Transport',
    'Housing',
    'Healthcare',
    'Other',
  ];
  static const minorCategories = <String>[
    'School meals',
    'Transport',
    'Mobile & data',
    'Study supplies',
    'Leisure',
    'Savings',
  ];

  PlayerState createPlayer(String name, int age, HouseholdTier tier) {
    final income = age < 18 ? _between(150, 600) : incomeFor(tier);
    final initialBalance = age < 18 ? income * 2 : income * _between(1.2, 4.2);
    return PlayerState(
      name: name,
      age: age,
      tier: tier,
      monthlyIncome: income,
      bankBalance: initialBalance,
      month: 1,
      xp: 0,
      level: 1,
      healthScore: 70,
      themeDark: false,
      highScoreStreak: 0,
      lowScoreStreak: 0,
      budgets: {for (final item in age < 18 ? minorCategories : adultCategories) item: 0},
      assets: const [],
      quests: generateQuests(tier, age),
    );
  }

  double incomeFor(HouseholdTier tier) {
    // DOSM 2022 household gross-income thresholds: B40 < 5,250,
    // M40 5,250–11,819, T20 >= 11,820. Upper T20 bound is a game cap.
    return switch (tier) {
      HouseholdTier.b40 => _between(1800, 5249),
      HouseholdTier.m40 => _between(5250, 11819),
      HouseholdTier.t20 => _between(11820, 30000),
    };
  }

  List<Quest> generateQuests(HouseholdTier tier, int age) {
    if (age < 18) {
      final pool = <Quest>[
        const Quest(id: 'minor_budget', title: 'Plan your allowance', description: 'Enter an amount in every youth budget field.', target: 1, rewardXp: 70),
        const Quest(id: 'minor_save', title: 'Allowance keeper', description: 'End the month with at least 20% of your allowance unspent.', target: 1, rewardXp: 90),
        const Quest(id: 'minor_compare', title: 'Compare before buying', description: 'Open and compare 2 catalog items.', target: 2, rewardXp: 50),
        const Quest(id: 'minor_grocery', title: 'Choose essentials', description: 'Buy one grocery item from the shop.', target: 1, rewardXp: 60),
        const Quest(id: 'minor_transport', title: 'Plan the journey', description: 'Buy one transport item or service.', target: 1, rewardXp: 60),
      ];
      return _pick(pool, 3);
    }
    final common = <Quest>[
      const Quest(id: 'budget_all', title: 'Every ringgit has a job', description: 'Set all six monthly budget fields.', target: 1, rewardXp: 80),
      const Quest(id: 'compare', title: 'Smart shopper', description: 'Open and compare 3 goods or services.', target: 3, rewardXp: 60),
      const Quest(id: 'groceries', title: 'Stock the dapur', description: 'Buy one grocery item from the shop.', target: 1, rewardXp: 60),
    ];
    final tierPool = switch (tier) {
      HouseholdTier.b40 => <Quest>[
          const Quest(id: 'save5', title: 'Safety buffer', description: 'Finish the month saving at least 5%.', target: 1, rewardXp: 100),
          const Quest(id: 'utility_budget', title: 'Jimat tenaga', description: 'Finish with actual utilities at or below your utility budget.', target: 1, rewardXp: 80),
          const Quest(id: 'transit_plan', title: 'Move affordably', description: 'Buy one transport item or service.', target: 1, rewardXp: 75),
        ],
      HouseholdTier.m40 => <Quest>[
          const Quest(id: 'save15', title: 'Future fund', description: 'Finish the month saving at least 15%.', target: 1, rewardXp: 120),
          const Quest(id: 'emergency', title: 'Emergency builder', description: 'Fill every budget while leaving at least 15% of income unallocated.', target: 1, rewardXp: 90),
          const Quest(id: 'health_ready', title: 'Health ready', description: 'Buy one healthcare good or service.', target: 1, rewardXp: 75),
        ],
      HouseholdTier.t20 => <Quest>[
          const Quest(id: 'save25', title: 'Wealth discipline', description: 'Finish the month saving at least 25%.', target: 1, rewardXp: 140),
          const Quest(id: 'debt_free', title: 'Clear the title', description: 'Pay the remaining balance of a home or car in full.', target: 1, rewardXp: 110),
          const Quest(id: 'give', title: 'Community fund', description: 'Buy the Community Contribution service.', target: 1, rewardXp: 80),
        ],
    };
    return _pick([...common, ...tierPool], 3);
  }

  LifeEvent rollEvent(PlayerState player) {
    final income = player.monthlyIncome;
    final events = player.isMinor
        ? <LifeEvent>[
            LifeEvent('School project', 'Materials are due this week.', income * .12, 'book'),
            LifeEvent('Birthday gift', 'A friend invited you to a party.', income * .08, 'gift'),
            LifeEvent('Cracked screen', 'A basic phone repair is needed.', income * .25, 'phone'),
            const LifeEvent('Quiet month', 'No surprise spending this month.', 0, 'sparkles'),
          ]
        : <LifeEvent>[
            LifeEvent('Clinic visit', 'An unexpected household medical bill.', income * .12, 'medical'),
            LifeEvent('Car breakdown', 'A worn component needs replacement.', income * .18, 'car'),
            LifeEvent('Festive season', 'Celebrations increase household spending.', income * .15, 'festival'),
            LifeEvent('Appliance repair', 'The refrigerator needs attention.', income * .10, 'tools'),
            LifeEvent('Family support', 'A relative needs temporary help.', income * .08, 'family'),
            const LifeEvent('Quiet month', 'No major surprise expense arrived.', 0, 'sparkles'),
          ];
    return events[_random.nextInt(events.length)];
  }

  ({PlayerState player, MonthResult result}) endMonth(PlayerState player) {
    final event = rollEvent(player);
    final actual = <String, double>{};
    for (final entry in player.budgets.entries) {
      final baseline = entry.value == 0
          ? player.monthlyIncome / player.budgets.length * .62
          : entry.value;
      actual[entry.key] = baseline * _between(.88, 1.16);
    }
    final debtPayments = player.assets.fold<double>(0, (sum, asset) =>
        sum + (asset.remainingBalance > 0 ? asset.monthlyPayment : 0));
    final totalExpense = actual.values.fold<double>(0, (a, b) => a + b) +
        event.cost + debtPayments;
    final change = player.monthlyIncome - totalExpense;
    final savingsRate = change / player.monthlyIncome;
    final evaluatedQuests = player.quests.map((quest) {
      final completedAtMonthEnd = switch (quest.id) {
        'minor_save' => savingsRate >= .20,
        'save5' => savingsRate >= .05,
        'save15' => savingsRate >= .15,
        'save25' => savingsRate >= .25,
        'utility_budget' => (player.budgets['Utilities'] ?? 0) > 0 &&
            (actual['Utilities'] ?? double.infinity) <= player.budgets['Utilities']!,
        _ => false,
      };
      return completedAtMonthEnd ? quest.copyWith(progress: quest.target) : quest;
    }).toList();
    final nonZeroBudgets = player.budgets.values.where((value) => value > 0).length;
    final adherence = actual.entries.where((entry) {
      final budget = player.budgets[entry.key] ?? 0;
      return budget > 0 && entry.value <= budget * 1.1;
    }).length;
    final completed = evaluatedQuests.where((quest) => quest.complete).length;
    var score = 25;
    score += (nonZeroBudgets / player.budgets.length * 15).round();
    score += (adherence / player.budgets.length * 25).round();
    score += (savingsRate.clamp(-.25, .30) * 70).round();
    score += completed * 10;
    score = score.clamp(0, 100);

    final questXp = evaluatedQuests
        .where((quest) => quest.complete)
        .fold<int>(0, (sum, quest) => sum + quest.rewardXp);
    final xpGained = score * 2 + questXp;
    final newXp = player.xp + xpGained;
    final newLevel = 1 + newXp ~/ 500;
    var high = score >= 80 ? player.highScoreStreak + 1 : 0;
    var low = score < 35 ? player.lowScoreStreak + 1 : 0;
    var tier = player.tier;
    String? tierMessage;
    if (high >= 3 && tier != HouseholdTier.t20) {
      tier = HouseholdTier.values[tier.index + 1];
      tierMessage = 'Promoted to ${tier.label} after 3 strong months.';
      high = 0;
    } else if (low >= 3 && tier != HouseholdTier.b40) {
      tier = HouseholdTier.values[tier.index - 1];
      tierMessage = 'Moved to ${tier.label}. Rebuild your safety buffer.';
      low = 0;
    }
    final paidAssets = player.assets.map((asset) {
      if (asset.remainingBalance <= 0) return asset;
      return asset.copyWith(
        remainingBalance: max(0, asset.remainingBalance - asset.monthlyPayment),
      );
    }).toList();
    final updated = player.copyWith(
      tier: tier,
      monthlyIncome: player.isMinor ? incomeForMinor() : incomeFor(tier),
      bankBalance: player.bankBalance + change,
      month: player.month + 1,
      xp: newXp,
      level: newLevel,
      healthScore: score,
      highScoreStreak: high,
      lowScoreStreak: low,
      assets: paidAssets,
      quests: generateQuests(tier, player.age),
      lastEvent: event,
    );
    return (
      player: updated,
      result: MonthResult(
        score: score,
        xpGained: xpGained,
        questsCompleted: completed,
        event: event,
        actualExpenses: actual,
        balanceChange: change,
        assetPayments: debtPayments,
        tierMessage: tierMessage,
      ),
    );
  }

  double incomeForMinor() => _between(150, 600);

  List<T> _pick<T>(List<T> values, int count) {
    values.shuffle(_random);
    return values.take(count).toList();
  }

  double _between(num min, num max) =>
      min.toDouble() + _random.nextDouble() * (max.toDouble() - min.toDouble());
}
