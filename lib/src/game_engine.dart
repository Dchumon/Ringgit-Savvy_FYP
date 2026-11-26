import 'dart:math';

import 'models.dart';
import 'loans.dart';
import 'income_data.dart';

class GameEngine {
  GameEngine({Random? random, this.incomeData}) : _random = random ?? Random();
  final Random _random;
  HouseholdIncomeData? incomeData;

  String get incomeSourceDescription => incomeData == null
      ? 'Income uses DOSM 2022 class ranges as a fallback. T20 uses a RM30,000 game cap.'
      : 'Income is sampled from DOSM ${incomeData!.surveyYear} gross monthly household income percentile means.';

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
      purchaseSpending: const {},
      assets: const [],
      quests: generateQuests(tier, age),
    );
  }

  double incomeFor(HouseholdTier tier) {
    final data = incomeData;
    if (data != null) {
      final incomes = data.incomesFor(tier);
      return incomes[_random.nextInt(incomes.length)];
    }
    // DOSM 2022 household gross-income thresholds: B40 < 5,250,
    // M40 5,250–11,819, T20 >= 11,820. Upper T20 bound is a game cap.
    return switch (tier) {
      HouseholdTier.B40 => _between(1800, 5249),
      HouseholdTier.M40 => _between(5250, 11819),
      HouseholdTier.T20 => _between(11820, 30000),
    };
  }

  Map<ProductType, double> essentialTargetsFor(PlayerState player) =>
      player.isMinor
          ? {
              ProductType.groceries: 0,
              ProductType.healthcare: 0,
            }
          : {
              ProductType.groceries: player.cpiPrice(130, '01'),
              ProductType.healthcare: player.cpiPrice(85, '06'),
              if (player.utilityTotal > 0)
                ProductType.utilities: player.utilityTotal,
            };

  ({PlayerState player, String? error}) takeLoan(
      PlayerState player, String offerId, double amount, int years) {
    if (player.isMinor) {
      return (player: player, error: 'Loans are available from age 18.');
    }
    if (player.loans.any((loan) => loan.active)) {
      return (
        player: player,
        error: 'Repay your current personal loan before taking another.'
      );
    }
    final offer =
        personalLoanOffers.where((offer) => offer.id == offerId).firstOrNull;
    if (offer == null) {
      return (player: player, error: 'Choose an available loan.');
    }
    if (player.monthlyIncome < offer.minimumIncome) {
      return (
        player: player,
        error: 'Your monthly income does not meet this loan’s requirement.'
      );
    }
    if (!amount.isFinite ||
        amount < offer.minimumAmount ||
        amount > offer.maximumAmount) {
      return (
        player: player,
        error: 'Enter an amount within this loan’s limits.'
      );
    }
    if (years < 2 || years > offer.maximumYears) {
      return (player: player, error: 'Choose a valid repayment term.');
    }
    final loan = offer.quote(amount, years, player.month);
    return (
      player: player.copyWith(
        bankBalance: player.bankBalance + loan.principal,
        loans: [...player.loans, loan],
      ),
      error: null,
    );
  }

  List<Quest> generateQuests(HouseholdTier tier, int age) {
    if (age < 18) {
      final pool = <Quest>[
        const Quest(
            id: 'minor_budget',
            title: 'Plan your allowance',
            description:
                'Shop in three categories and finish within your allowance.',
            target: 1,
            rewardXp: 70),
        const Quest(
            id: 'minor_save',
            title: 'Allowance keeper',
            description:
                'Cover essentials and end the month with at least 20% of your allowance unspent.',
            target: 1,
            rewardXp: 90),
        const Quest(
            id: 'minor_compare',
            title: 'Compare before buying',
            description: 'Open and compare 2 catalog items.',
            target: 2,
            rewardXp: 50),
        const Quest(
            id: 'minor_grocery',
            title: 'Choose essentials',
            description: 'Buy one grocery item from the shop.',
            target: 1,
            rewardXp: 60),
        const Quest(
            id: 'minor_transport',
            title: 'Plan the journey',
            description: 'Buy one transport item or service.',
            target: 1,
            rewardXp: 60),
      ];
      return _pick(pool, 3);
    }
    final common = <Quest>[
      const Quest(
          id: 'budget_all',
          title: 'Every ringgit has a job',
          description:
              'Shop in three categories and finish within your income.',
          target: 1,
          rewardXp: 80),
      const Quest(
          id: 'compare',
          title: 'Smart shopper',
          description: 'Open and compare 3 goods or services.',
          target: 3,
          rewardXp: 60),
      const Quest(
          id: 'groceries',
          title: 'Stock the dapur',
          description: 'Buy one grocery item from the shop.',
          target: 1,
          rewardXp: 60),
    ];
    final tierPool = switch (tier) {
      HouseholdTier.B40 => <Quest>[
          const Quest(
              id: 'save5',
              title: 'Safety buffer',
              description:
                  'Cover essentials and finish the month saving at least 5%.',
              target: 1,
              rewardXp: 100),
          const Quest(
              id: 'utility_budget',
              title: 'Utility essentials',
              description:
                  'Cover your monthly utility target and finish within your income.',
              target: 1,
              rewardXp: 80),
          const Quest(
              id: 'transit_plan',
              title: 'Move affordably',
              description: 'Buy one transport item or service.',
              target: 1,
              rewardXp: 75),
        ],
      HouseholdTier.M40 => <Quest>[
          const Quest(
              id: 'save15',
              title: 'Future fund',
              description:
                  'Cover essentials and finish the month saving at least 15%.',
              target: 1,
              rewardXp: 120),
          const Quest(
              id: 'emergency',
              title: 'Emergency builder',
              description:
                  'Cover essentials, shop in three categories and save at least 15% of your income.',
              target: 1,
              rewardXp: 90),
          const Quest(
              id: 'health_ready',
              title: 'Health ready',
              description: 'Buy one healthcare good or service.',
              target: 1,
              rewardXp: 75),
        ],
      HouseholdTier.T20 => <Quest>[
          const Quest(
              id: 'save25',
              title: 'Wealth discipline',
              description:
                  'Cover essentials and finish the month saving at least 25%.',
              target: 1,
              rewardXp: 140),
          const Quest(
              id: 'debt_free',
              title: 'Clear the title',
              description:
                  'Pay the remaining balance of a home or car in full.',
              target: 1,
              rewardXp: 110),
          const Quest(
              id: 'give',
              title: 'Community fund',
              description: 'Buy the Community Contribution service.',
              target: 1,
              rewardXp: 80),
        ],
    };
    return _pick([...common, ...tierPool], 3);
  }

  LifeEvent rollEvent(PlayerState player) {
    final income = player.monthlyIncome;
    final events = player.isMinor
        ? <LifeEvent>[
            LifeEvent('School project', 'Materials are due this week.',
                income * .12, 'book'),
            LifeEvent('Birthday gift', 'A friend invited you to a party.',
                income * .08, 'gift'),
            LifeEvent('Cracked screen', 'A basic phone repair is needed.',
                income * .25, 'phone'),
            const LifeEvent('Quiet month', 'No surprise spending this month.',
                0, 'sparkles'),
          ]
        : <LifeEvent>[
            LifeEvent('Clinic visit', 'An unexpected household medical bill.',
                income * .12, 'medical'),
            LifeEvent('Car breakdown', 'A worn component needs replacement.',
                income * .18, 'car'),
            LifeEvent(
                'Festive season',
                'Celebrations increase household spending.',
                income * .15,
                'festival'),
            LifeEvent('Appliance repair', 'The refrigerator needs attention.',
                income * .10, 'tools'),
            LifeEvent('Family support', 'A relative needs temporary help.',
                income * .08, 'family'),
            const LifeEvent('Quiet month', 'No major surprise expense arrived.',
                0, 'sparkles'),
          ];
    return events[_random.nextInt(events.length)];
  }

  ({PlayerState player, MonthResult result}) endMonth(PlayerState player) {
    final event = rollEvent(player);
    final actual = player.purchaseSpending;
    double paymentDue(OwnedAsset asset) => asset.paymentPlan == PaymentPlan.rent
        ? (asset.rentPaidThroughMonth < player.month ? asset.monthlyPayment : 0)
        : min(asset.remainingBalance, asset.monthlyPayment);
    final debtPayments = player.assets.fold<double>(
      0,
      (sum, asset) => sum + paymentDue(asset),
    );
    // Checkout already debited purchases. Include them only in the monthly net.
    final loanPayments = player.loanPaymentDue;
    final closeoutChange =
        player.monthlyIncome - event.cost - debtPayments - loanPayments;
    final change = closeoutChange - player.purchaseTotal;
    final savingsRate = change / player.monthlyIncome;
    final categoriesUsed = actual.values.where((amount) => amount > 0).length;
    final essentialTargets = essentialTargetsFor(player);
    final unmetEssentials = essentialTargets.entries
        .where((entry) => (actual[entry.key.label] ?? 0) < entry.value)
        .map((entry) => entry.key.label)
        .toList();
    final essentialsMet = unmetEssentials.isEmpty;
    final essentialCoverage = essentialTargets.entries.fold<double>(
          0,
          (sum, entry) =>
              sum +
              (entry.value <= 0
                  ? 1.0
                  : ((actual[entry.key.label] ?? 0) / entry.value)
                      .clamp(0.0, 1.0)),
        ) /
        essentialTargets.length;
    final evaluatedQuests = player.quests.map((quest) {
      final completedAtMonthEnd = switch (quest.id) {
        'minor_save' => essentialsMet && savingsRate >= .20,
        'save5' => essentialsMet && savingsRate >= .05,
        'save15' => essentialsMet && savingsRate >= .15,
        'save25' => essentialsMet && savingsRate >= .25,
        'utility_budget' => player.utilityTotal > 0 &&
            (actual[ProductType.utilities.label] ?? 0) >= player.utilityTotal &&
            change >= 0,
        'minor_budget' ||
        'budget_all' =>
          essentialsMet && categoriesUsed >= 3 && change >= 0,
        'emergency' =>
          essentialsMet && categoriesUsed >= 3 && savingsRate >= .15,
        _ => false,
      };
      return completedAtMonthEnd
          ? quest.copyWith(progress: quest.target)
          : quest;
    }).toList();
    final completed = evaluatedQuests.where((quest) => quest.complete).length;
    // Each essential contributes equally. Extra spending above its target
    // earns no extra coverage, and financial bonuses depend on meeting needs.
    var score = essentialCoverage * 60;
    if (change >= 0) score += 10;
    score += savingsRate.clamp(-.30, .30) * 50;
    score += min(completed * 5, 15);
    final healthScore = (score * essentialCoverage).round().clamp(0, 100);

    final questXp = evaluatedQuests
        .where((quest) => quest.complete)
        .fold<int>(0, (sum, quest) => sum + quest.rewardXp);
    final xpGained = healthScore * 2 + questXp;
    final newXp = player.xp + xpGained;
    final newLevel = 1 + newXp ~/ 500;
    var high = healthScore >= 80 ? player.highScoreStreak + 1 : 0;
    var low = healthScore < 35 ? player.lowScoreStreak + 1 : 0;
    var tier = player.tier;
    String? tierMessage;
    if (high >= 3 && tier != HouseholdTier.T20) {
      tier = HouseholdTier.values[tier.index + 1];
      tierMessage = 'Promoted to ${tier.label} after 3 strong months.';
      high = 0;
    } else if (low >= 3 && tier != HouseholdTier.B40) {
      tier = HouseholdTier.values[tier.index - 1];
      tierMessage = 'Moved to ${tier.label}. Rebuild your safety buffer.';
      low = 0;
    }
    if (tierMessage != null && !player.isMinor) {
      tierMessage =
          '$tierMessage Career updated: ${player.careerPath.occupationFor(tier)}.';
    }
    final paidAssets = player.assets.map((asset) {
      if (asset.remainingBalance <= 0) return asset;
      return asset.copyWith(
        remainingBalance: asset.remainingBalance - paymentDue(asset),
      );
    }).toList();
    final updated = player.copyWith(
      careerProgress: player.isMinor
          ? player.careerProgress
          : {
              ...player.careerProgress,
              player.careerPath.name: player
                  .progressFor(player.careerPath)
                  .recordSalary(player.monthlyIncome),
            },
      tier: tier,
      monthlyIncome: player.isMinor ? incomeForMinor() : incomeFor(tier),
      bankBalance: player.bankBalance + closeoutChange,
      purchaseSpending: const {},
      month: player.month + 1,
      xp: newXp,
      level: newLevel,
      healthScore: healthScore,
      highScoreStreak: high,
      lowScoreStreak: low,
      assets: paidAssets,
      loans: player.loans.map((loan) => loan.afterMonth(player.month)).toList(),
      quests: generateQuests(tier, player.age),
      lastEvent: event,
    );
    return (
      player: updated,
      result: MonthResult(
        score: healthScore,
        xpGained: xpGained,
        questsCompleted: completed,
        event: event,
        actualExpenses: actual,
        balanceChange: change,
        assetPayments: debtPayments,
        tierMessage: tierMessage,
        unmetEssentials: unmetEssentials,
        loanPayments: loanPayments,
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
