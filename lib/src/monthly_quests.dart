part of 'game_engine.dart';

const _extraQuests = [
  Quest(id: 'compare_flights', title: 'Compare return fares',
      description: 'Review flights to two different destinations at Seri Bayu Airport. No booking needed.',
      target: 2, rewardXp: 45),
  Quest(id: 'travel_budget', title: 'Leave room for the journey',
      description: 'Choose a return fare that leaves enough for food and local transport.',
      target: 1, rewardXp: 50),
  Quest(
      id: 'compare_menus',
      title: 'Compare restaurant bills',
      description: 'Open a dish at each of two different restaurants. Compare the final prices, including charges.',
      target: 2,
      rewardXp: 45),
  Quest(
      id: 'read_payslip',
      title: 'Read your payslip',
      description: 'Open your payslip on Home to check how much of your wages you can spend.',
      target: 1,
      rewardXp: 35),
  Quest(
      id: 'cover_quiz',
      title: 'What will the clinic cost?',
      description: 'Practise adding the premium to your share of a medical bill.',
      target: 1,
      rewardXp: 50),
  Quest(
      id: 'debt_check',
      title: 'Check your repayments',
      description: 'Open Personal loans at Bank Seri Makmur in the Shop to review your debt payments.',
      target: 1,
      rewardXp: 40),
  Quest(
      id: 'save10',
      title: 'Steady saver',
      description:
          'Cover essentials and save at least 10% of income after the event.',
      target: 1,
      rewardXp: 100),
  Quest(
      id: 'pay_bills',
      title: 'Bills in order',
      description: 'Settle the full utility bill for your current home.',
      target: 1,
      rewardXp: 40),
  Quest(
      id: 'interview',
      title: 'Back in the running',
      description: 'Finish a job interview from Home. Both outcomes count.',
      target: 1,
      rewardXp: 70),
  Quest(
      id: 'calm_month',
      title: 'Room to breathe',
      description:
          'Cover essentials, stay within income and finish with less Stress.',
      target: 1,
      rewardXp: 80),
  Quest(
      id: 'emergency',
      title: 'Ready for surprises',
      description:
          'Cover essentials and keep the monthly net at zero or above after the life event.',
      target: 1,
      rewardXp: 120),
  Quest(
      id: 'basket_swap',
      title: 'The cheaper basket',
      description:
          'Swap an item in a practice basket to cut the total without losing quantity.',
      target: 1,
      rewardXp: 40),
  Quest(
      id: 'funding',
      title: 'Fund your studies',
      description:
          'Compare two study funding plans and find the smaller shortfall.',
      target: 1,
      rewardXp: 50),
  Quest(
      id: 'repayments',
      title: 'Look beyond instalments',
      description:
          'Compare total repayments for two offers without taking out a loan.',
      target: 1,
      rewardXp: 60),
  Quest(
      id: 'school_lunch',
      title: 'Plan your school lunch',
      description:
          'Get Packed Lunch Ingredients or a School Snack Pack and keep it through month-end.',
      target: 1,
      rewardXp: 45),
  Quest(
      id: 'school_ready',
      title: 'Get ready for school',
      description:
          'Choose one school item to keep this month. Stationery, shoes or a backpack count.',
      target: 1,
      rewardXp: 50),
  Quest(
      id: 'day_out',
      title: 'Make room for a day out',
      description:
          'Open two different entertainment items to compare outing costs.',
      target: 2,
      rewardXp: 45),
  Quest(
      id: 'fares',
      title: 'Find a ride across town',
      description:
          'Check two different fares from the bus, train and ride-hailing options.',
      target: 2,
      rewardXp: 40),
  Quest(
      id: 'care_prices',
      title: 'Price a care kit',
      description: 'Open two healthcare items to compare costs.',
      target: 2,
      rewardXp: 50),
  Quest(
      id: 'subscriptions',
      title: 'Check recurring costs',
      description: 'Inspect two different subscription prices in the Shop.',
      target: 2,
      rewardXp: 40),
  Quest(
      id: 'tech_prices',
      title: 'Tech on a budget',
      description: 'Check the prices of three different tech items.',
      target: 3,
      rewardXp: 45),
  Quest(
      id: 'meal_cost',
      title: 'Eat in or order out',
      description: 'Open one food item and one delivery item to compare costs.',
      target: 2,
      rewardXp: 45),
  Quest(
      id: 'review_plan',
      title: 'Know your numbers',
      description: 'Tap your bank balance on Home and review the monthly plan.',
      target: 1,
      rewardXp: 30),
  Quest(
      id: 'study_check',
      title: 'Check your education costs',
      description: 'Open Education on Home to review your tuition and funding.',
      target: 1,
      rewardXp: 35),
];

/// Three rotating objectives plus the Shop's price check and practice lesson.
/// Select from distinct groups so one purchase cannot fill a whole board.
extension _MonthlyQuestRules on GameEngine {
  List<Quest> _selectMonthly(HouseholdTier tier, int age, int month,
      PlayerState? player, Set<String> previous) {
    final minor = age < 18;
    final templates = {
      for (final q in [..._questPool(tier, age), ..._extraQuests]) q.id: q
    };
    final funds = player == null
        ? double.infinity
        : player.bankBalance - player.utilityTotal;
    final margin =
        player == null ? double.infinity : afterEssentialTargets(player);
    final income = player?.takeHome ?? 1;
    final needs = player == null
        ? 0.0
        : essentialTargetsFor(player)
            .entries
            .where((e) => e.key != ProductType.utilities)
            .fold<double>(0, (s, e) => s + e.value);
    final canCover = income > 0 && margin >= 0 && funds >= needs;
    final studying = player?.education.studying ?? false;
    final seeking = player?.employment.seekingWork ?? false;
    final comparison = PriceChallenge.forMonth(minor, month, previous);
    final selected = <String>[];
    void choose(List<String> options) {
      final candidates = options
          .where((id) => templates.containsKey(id) && !selected.contains(id) &&
              !comparison.conflicts.contains(id))
          .toList();
      final fresh = candidates.where((id) => !previous.contains(id)).toList();
      final pool = fresh.isEmpty ? candidates : fresh;
      if (pool.isNotEmpty) selected.add(pool[_random.nextInt(pool.length)]);
    }

    if (minor) {
      if (month == 1) {
        selected.addAll(['minor_budget', 'minor_save', 'minor_compare']);
      } else {
        choose(['minor_budget', 'minor_save']);
        if (month == 2) {
          selected.add('minor_compare');
        } else {
          choose([
            'day_out',
            'tech_prices',
            'fares',
            'meal_cost',
            'subscriptions',
            'minor_compare'
          ]);
        }
        choose([
          'study_check',
          'basket_swap',
          'review_plan',
          if (funds >= (player?.cpiPrice(10, '01') ?? 10)) 'school_lunch',
          if (funds >= (player?.cpiPrice(18, '09') ?? 18)) 'school_ready'
        ]);
      }
    } else {
      if (seeking &&
          player != null &&
          !player.education.fullTimeStudent &&
          !player.education.needsChoice &&
          !(studying && player.partTimeJob != null) &&
          player.employment.lastApplicationMonth != month &&
          CareerPath.values.any((path) =>
              (player.employment.reapplyMonths[
                      player.roleFor(path)] ??
                  0) <=
              month)) {
        selected.add('interview');
      } else if (canCover) {
        choose([
          'budget_all',
          'emergency',
          for (final (id, rate) in [
            ('save5', .05),
            ('save10', .10),
            ('save15', .15),
            ('save25', .25)
          ])
            if (margin >= income * rate) id,
          if (player != null &&
              player.wellbeing.stress > 0 &&
              !player.lacksShelter &&
              !player.lacksTransport &&
              player.workloadStress +
                      player.dueEffect.stress +
                      player.wellbeing.monthlyEffects.stress <
                  3)
            'calm_month'
        ]);
      } else {
        choose(['review_plan', 'basket_swap', 'repayments', 'cover_quiz']);
      }
      if (player != null &&
          MilestoneProgress.hasDebt(player) &&
          !previous.contains('debt_check')) {
        selected.add('debt_check');
      } else if (studying) {
        choose(['study_check', 'funding']);
      } else {
        choose([
          if ((player?.utilityTotal ?? 0) > 0 && funds >= 0) 'pay_bills',
          if (player == null ||
              funds >= essentialTargetsFor(player)[ProductType.groceries]!)
            'groceries',
          if (player == null ||
              funds >= essentialTargetsFor(player)[ProductType.healthcare]!)
            'health_ready',
          if (funds - needs >= (player?.cpiPrice(3, '07') ?? 3)) 'transit_plan',
          if (funds - needs >= 250) 'give',
          'basket_swap',
          'repayments',
          'cover_quiz',
          'review_plan'
        ]);
      }
      choose([
        'day_out',
        'fares',
        'care_prices',
        'subscriptions',
        'tech_prices',
        'meal_cost',
        'compare_menus',
        'compare_flights',
        'travel_budget',
        if (player != null && player.payslip.wages > 0) 'read_payslip',
        'compare'
      ]);
    }
    return [
      for (final id in selected) templates[id]!,
      comparison.quest,
      ShoppingLesson.forMonth(month, minor: minor).quest
    ];
  }
}
