import 'dart:math';

import 'models.dart';
import 'loans.dart';
import 'income_data.dart';
import 'shopping_lessons.dart';

part 'monthly_quests.dart';

class GameEngine {
  GameEngine({Random? random, this.incomeData}) : _random = random ?? Random();
  final Random _random;
  HouseholdIncomeData? incomeData;

  String get incomeSourceDescription => incomeData == null
      ? 'Starting adult savings use DOSM 2022 household income ranges when survey data is unavailable. T20 uses a RM30,000 game cap.'
      : 'Starting adult savings use a sample from DOSM ${incomeData!.surveyYear} gross monthly household income.';





  static ({int entry, int experienced, int advanced}) careerOdds(int age) {
    final years = (age - 18).clamp(0, 27);
    final experienced = years * 2;
    final advanced = max(0, years - 4);
    return (entry: 100 - experienced - advanced, experienced: experienced, advanced: advanced);
  }

  ({HouseholdTier tier, int age, CareerPath career, CareerLevel level}) randomHousehold() {
    final roll = _random.nextInt(100);
    final tier = roll < 80
        ? HouseholdTier.B40
        : roll < 98
            ? HouseholdTier.M40
            : HouseholdTier.T20;
    final age = 18 + _random.nextInt(28);
    final odds = careerOdds(age);
    final careerRoll = _random.nextInt(100);
    return (
      level: careerRoll < odds.entry ? CareerLevel.entry :
          careerRoll < odds.entry + odds.experienced ? CareerLevel.experienced : CareerLevel.advanced,
      tier: tier,
      age: age,
      career: CareerPath.values[_random.nextInt(CareerPath.values.length)],
    );
  }

  PlayerState randomStartingPlayer(List<ShopItem> catalog) {
    final roll = randomHousehold();
    final age = roll.age;
    final studying = _random.nextInt(100) < (age <= 22 ? 55 : age <= 29 ? 28 : 15);
    final workStudy = studying && age >= 23 && _random.nextBool();
    final student = studying && !workStudy;
    final level = student ? CareerLevel.entry : roll.level;
    var player = createPlayer('', age, roll.tier, careerPath: roll.career, careerLevel: level);
    var education = const Education();
    final field = StudyField.values[_random.nextInt(StudyField.values.length)];
    if (studying) {
      final choices = [
        LifePath.diploma,
        if (age >= 19) LifePath.degree,
        if (age >= 22) LifePath.masters,
        if (age <= 21) ...[LifePath.foundation, LifePath.aLevels],
      ];
      final course = choices[_random.nextInt(choices.length)];
      final private = course.privateOnly || _random.nextInt(4) == 0;
      final terms = EducationTerms.forRoute(course, private, field: field)!;
      final earliestStart = switch (course) {
        LifePath.masters => 22,
        LifePath.degree => 19,
        _ => 18,
      };
      final completed = _random.nextInt(min(terms.months, (age - earliestStart) * 12 + 1));
      final scholarship = student && _random.nextInt(4) == 0;
      final loan = course.allowsLoan(private, workStudy: workStudy) && _random.nextBool();
      education = Education(path: course, terms: terms, privateInstitution: private,
          field: course.hasField ? field : null,
          credential: switch (course) {
            LifePath.masters => LifePath.degree,
            LifePath.degree => LifePath.foundation,
            _ => null,
          },
          credentialField: course == LifePath.masters ? field : null,
          workStudy: workStudy, scholarship: scholarship, ptptn: loan,
          applications: [if (scholarship) 'scholarship', if (loan) 'ptptn']);
      var debt = 0.0;
      for (var month = 0; month < completed; month++) {
        debt += education.copyWith(monthsStudied: month).borrowing(age);
      }
      education = education.copyWith(monthsStudied: completed, debt: (debt * 100).round() / 100);
    } else if (age >= 19 && _random.nextBool()) {
      final credentials = [LifePath.foundation, if(age >= 20) ...[LifePath.aLevels, LifePath.diploma],
        if(age >= 22) LifePath.degree, if(age >= 24) LifePath.masters];
      final qualification = credentials[_random.nextInt(credentials.length)];
      education = Education(credential: qualification, credentialField: qualification.hasField ? field : null);
    }
    player = player.copyWith(education: education, monthlyIncome: student ? Education.studentAllowance : player.monthlyIncome,
        assets: rollStartingAssets(roll.tier, catalog));
    if ((student || !studying) && _random.nextInt(4) == 0) {
      player = setPartTime(player, PartTimeJob.values[_random.nextInt(PartTimeJob.values.length)]);
    }
    return player;
  }

  List<OwnedAsset> rollStartingAssets(HouseholdTier tier, List<ShopItem> catalog) {
    final (homes, cars) = switch (tier) {
      HouseholdTier.B40 => (['kampung_home', 'affordable_apartment'], ['used_compact_car', 'used_sedan']),
      HouseholdTier.M40 => (['flat_home', 'terrace_home'], ['compact', 'sedan']),
      HouseholdTier.T20 => (['semi_detached_house', 'bungalow'], ['hybrid_car', 'ev']),
    };
    final itemsById = {for (final item in catalog) item.id: item};
    return [
      for (final pool in [homes, cars])
        OwnedAsset.fullyPaid(itemsById[pool[_random.nextInt(pool.length)]]!),
    ];
  }

  PlayerState setPartTime(PlayerState player, PartTimeJob? job, {bool primary = false}) {
    if (!primary && player.salaried) {
      if (player.sideJob == job || (job != null && player.education.studying)) return player;
      return player.copyWith(sideJob: job, clearSideJob: job == null,
          monthlyIncome: player.mainIncome + (job?.monthlyPay ?? 0));
    }
    if (player.isMinor || (job == player.partTimeJob && !player.education.needsChoice)) return player;
    final student = player.education.fullTimeStudent;
    final allowance = student ? player.monthlyIncome - (player.partTimeJob?.monthlyPay ?? 0) : 0.0;
    if (student) {
      return player.copyWith(partTimeJob: job, clearPartTime: job == null,
          monthlyIncome: allowance + (job?.monthlyPay ?? 0));
    }
    final education = player.education.needsChoice
        ? player.education.copyWith(path: LifePath.working)
        : player.education.copyWith(
            employer: EmployerAid.none,
            applications: player.education.applications
                .where((request) => request != 'sponsorship' && request != 'reimbursement')
                .toList());
    return player.copyWith(partTimeJob: job, clearPartTime: job == null,
        education: education, clearTierPromotion: true, monthsInRole: 0,
        employment: Employment(seekingWork: job == null && !student,
            recentMonths: player.employment.recentMonths,
            lastApplicationMonth: player.employment.lastApplicationMonth,
            reapplyMonths: player.employment.reapplyMonths),
        monthlyIncome: allowance + (job?.monthlyPay ?? 0));
  }

  double incomeForRole(CareerPath career, CareerLevel level) {
    final benchmark = career.salaryBenchmark(level);
    const spread = CareerPath.salaryOfferSpread;
    return (_between(benchmark * (1 - spread), benchmark * (1 + spread)) / 10)
            .round() *
        10.0;
  }

  PlayerState createPlayer(String name, int age, HouseholdTier tier,
      {CareerPath careerPath = CareerPath.service,
      CareerLevel careerLevel = CareerLevel.entry}) {
    final income = age < 18
        ? incomeForMinor(age, tier)
        : incomeForRole(careerPath, careerLevel);
    final initialBalance =
        age < 18 ? income * 2 : incomeFor(tier) * _between(1.2, 4.2);
    return startingHousehold(name, age, tier, careerPath, careerLevel).copyWith(
      monthlyIncome: income,
      bankBalance: initialBalance,
      quests: generateQuests(tier, age),
    );
  }

  /// Base for both setup estimates and new games. Previewing costs must
  /// never roll a salary, savings, or quests.
  PlayerState startingHousehold(String name, int age, HouseholdTier tier,
      CareerPath careerPath, CareerLevel careerLevel) {
    return PlayerState(
      name: name,
      age: age,
      tier: tier,
      careerPath: careerPath,
      careerLevel: careerLevel,
      monthlyIncome: 0,
      bankBalance: 0,
      month: 1,
      xp: 0,
      level: 1,
      healthScore: 70,
      themeDark: false,
      highScoreStreak: 0,
      lowScoreStreak: 0,
      purchaseSpending: const {},
      assets: const [],
      quests: const [],
    );
  }

  PlayerState choosePath(PlayerState state, LifePath path,
      {CareerPath? career,
      StudyField field = StudyField.business,
      bool privateInstitution = false,
      bool parents = false,
      bool scholarship = false,
      bool ptptn = false}) {
    final current = state.education;
    if (!current.needsChoice || state.isMinor) return state;
    if (path == LifePath.working && career != null) {
      return state.copyWith(
          clearPartTime: true, sideJob: state.partTimeJob,
          careerPath: career,
          careerLevel:state.levelFor(career),
          monthsInRole: 0,
          monthlyIncome: incomeForRole(career, state.levelFor(career)) + (state.partTimeJob?.monthlyPay ?? 0),
          education: current.copyWith(path: path));
    }
    if (!current.canEnrol(path, alongsideWork: false)) return state;
    final terms = EducationTerms.forRoute(path, privateInstitution, field:field, previous:current);
    if (terms == null) return state;
    final loan = ptptn && path.allowsLoan(privateInstitution, workStudy:false);
    return state.copyWith(
        monthlyIncome: Education.studentAllowance + (state.partTimeJob?.monthlyPay ?? 0),
        education: current.copyWith(
          path: path,
          privateInstitution: privateInstitution,
          terms: terms,
          field: field,
          monthsStudied: 0,
          applications: [
            if (parents) 'parents',
            if (scholarship) 'scholarship',
            if (loan) 'ptptn'
          ],
          parentsPay: parents && _random.nextDouble() < .60,
          scholarship: scholarship && _random.nextDouble() < .40,
          ptptn: loan && _random.nextDouble() < .75,
        ));
  }

  PlayerState startAdultStudy(PlayerState player, LifePath course,
      {StudyField field = StudyField.business,
      required bool privateInstitution,
      required bool requestEpf,
      required EmployerAid employer,
      required bool requestLoan}) {
    final previous = player.education;
    final terms = EducationTerms.forRoute(course, privateInstitution, field:field, previous:previous);
    if (player.isMinor ||
        player.sideJob != null || previous.path != LifePath.working ||
        terms == null) {
      return player;
    }
    if (!previous.canEnrol(course, alongsideWork:true)) return player;
    if (!player.salaried) employer = EmployerAid.none;
    final epf = !course.preUniversity && requestEpf && player.age < 55 && previous.epfBalance > 0;
    final loan = requestLoan &&
        player.age <= 45 &&
        course.allowsLoan(privateInstitution, workStudy:true);
    return player.copyWith(
        education: previous.copyWith(
      path: course,
      field: field,
      terms: terms,
      workStudy: true,
      paused: false,
      monthsStudied: 0,
      privateInstitution: privateInstitution,
      parentsPay: false,
      scholarship: false,
      applications: [
        if (epf) 'epf',
        if (employer != EmployerAid.none) employer.name,
        if (loan) 'ptptn'
      ],
      epfApproved: epf && _random.nextDouble() < .85,
      employer: employer != EmployerAid.none && _random.nextDouble() < .60
          ? employer
          : EmployerAid.none,
      ptptn: loan && _random.nextDouble() < .75,
    ));
  }

  double incomeFor(HouseholdTier tier) {
    final data = incomeData;
    if (data != null) {
      final incomes = data.incomesFor(tier);
      return incomes[_random.nextInt(incomes.length)];
    }
    // DOSM 2022 household gross-income thresholds: B40 < 5,250,
    // M40 5,250–11,819, T20 >= 11,820. Upper T20 bound is a game cap.
    final (lower, upper) = _fallbackIncomeRange(tier);
    return _between(lower, upper);
  }

  (double, double) _fallbackIncomeRange(HouseholdTier tier) => switch (tier) {
        HouseholdTier.B40 => (1800, 5249),
        HouseholdTier.M40 => (5250, 11819),
        HouseholdTier.T20 => (11820, 30000),
      };

  PlayerState respondToPromotion(PlayerState player, TierPromotionOffer offer,
      {required bool accept}) {
    if (!identical(player.availablePromotion, offer)) return player;
    final next = player.copyWith(
      clearTierPromotion: true,
      careerLevel: accept ? offer.level : null,
      monthlyIncome:
          accept ? offer.salary + (player.sideJob?.monthlyPay ?? 0) : null,
      monthsInRole: accept ? 0 : null,
    );
    return accept
        ? MilestoneProgress.award(next, [Milestone.promotion], player.month)
        : next;
  }

  ({PlayerState player, bool? hired}) applyForJob(
      PlayerState player, CareerPath career,
      {required int correctAnswers}) {
    final employment = player.employment;
    final role = player.roleFor(career);
    if (player.isMinor ||
        player.education.fullTimeStudent ||
        player.education.needsChoice ||
        (player.education.studying && player.partTimeJob != null) ||
        employment.lastApplicationMonth == player.month ||
        (employment.reapplyMonths[role] ?? 0) > player.month ||
        player.isCurrentRole(career)) {
      return (player: player, hired: null);
    }
    final hired = correctAnswers == Employment.interviewQuestionCount &&
        _random.nextInt(100) <
            player.interviewChance(career,correctAnswers);
    final education = player.education;
    final changingEmployer =
        hired && !employment.seekingWork && education.workStudy;
    const employerRequests = {'sponsorship', 'reimbursement'};
    final next = player.copyWith(
      clearPartTime: hired,
      clearTierPromotion: hired,
      careerLevel:hired ? player.levelFor(career) : player.careerLevel,
      sideJob: hired ? player.activeShifts : null,
      careerPath: hired ? career : player.careerPath,
      monthsInRole: hired ? 0 : player.monthsInRole,
      monthlyIncome: hired
          ? incomeForRole(career, player.levelFor(career)) +
              (player.activeShifts?.monthlyPay ?? 0)
          : player.monthlyIncome,
      education: changingEmployer
          ? education.copyWith(
              employer: EmployerAid.none,
              applications: education.applications
                  .where((request) => !employerRequests.contains(request))
                  .toList(),
            )
          : education,
      employment: Employment(
        seekingWork: !hired && employment.seekingWork,
        poorMonthStreak: hired ? 0 : employment.poorMonthStreak,
        lastApplicationMonth: player.month,
        recentMonths: employment.recentMonths,
        reapplyMonths: {
          ...employment.reapplyMonths,
          if (!hired) role: player.month + Employment.rejectionMonths + 1,
        },
      ),
    );
    return (
      player: hired && employment.seekingWork
          ? MilestoneProgress.award(next, [Milestone.recovery], player.month)
          : next,
      hired: hired,
    );
  }

  Map<ProductType, double> essentialTargetsFor(PlayerState player) =>
      player.isMinor
          ? {
              ProductType.groceries: 0,
              ProductType.healthcare: 0,
            }
          : {
              ProductType.groceries: player.cpiPrice((130 + player.tier.index * 18) * (1 + .65 * (player.householdSize - 1)), '01'),
              ProductType.healthcare: player.cpiPrice((85 + player.tier.index * 12) * (1 + .45 * (player.householdSize - 1)), '06'),
              if (player.utilityTotal > 0)
                ProductType.utilities: player.utilityTotal,
            };

  // All five-kilogram rice packs supply the same amount of pantry food.
  double groceryCreditBonus(PlayerState player, String id, double price, int quantity) =>
      (id == 'value_rice' || id == 'premium_rice') ? (player.cpiPrice(28, '01') - price) * quantity : 0;

  double essentialCredit(PlayerState player, ProductType type) =>
      (player.purchaseSpending[type.label] ?? 0) +
      (type == ProductType.groceries
          ? player.purchases.fold<double>(
              0,
              (sum, line) =>
                  sum + groceryCreditBonus(player, line.itemId, line.unitPaid, line.quantity))
          : 0);

  Map<ProductType, double> essentialGapsFor(PlayerState player,
      {Map<ProductType, double> additions = const {}}) {
    final gaps = <ProductType, double>{};
    for (final entry in essentialTargetsFor(player).entries) {
      if (entry.value <= 0) continue;
      final spent = essentialCredit(player, entry.key);
      final remaining = entry.value - spent - (additions[entry.key] ?? 0);
      gaps[entry.key] = max(0, (remaining * 100).round()) / 100;
    }
    return gaps;
  }

  double shoppingSavingsGoal(PlayerState player) =>
      player.takeHome *
      (player.isMinor
          ? .20
          : switch (player.tier) {
              HouseholdTier.B40 => .05,
              HouseholdTier.M40 => .15,
              HouseholdTier.T20 => .25,
            });

  double projectedShoppingNet(PlayerState player, {double basketTotal = 0, Iterable<String> basketIds = const []}) =>
      money(player.savingsInterest + _cashFlowAtClose(player, assetPaymentsFor(player), basketIds: basketIds) -
      player.purchaseTotal -
      basketTotal -
      (essentialGapsFor(player)[ProductType.utilities] ?? 0));

  /// Monthly spending room after outstanding bills and essential targets.
  /// Utility payments are already reserved in projectedShoppingNet.
  double afterEssentialTargets(PlayerState player) {
    final gaps = essentialGapsFor(player)..remove(ProductType.utilities);
    final remainder = projectedShoppingNet(player) -
        gaps.values.fold<double>(0, (sum, gap) => sum + gap);
    return (remainder * 100).round() / 100;
  }

  ({Map<ProductType, double> gaps, double shortfall, bool needsIncome})?
      questRequirements(PlayerState player, String id, double routineNet) {
    final rate = _questSavingsRate(id);
    if (rate == null) return null;
    final gaps = essentialGapsFor(player)..removeWhere((type, gap) => gap == 0);
    return _budgetCheck(rate, player.takeHome, routineNet, gaps);
  }

  double? _questSavingsRate(String id) => switch (id) {
      'budget_all' || 'emergency' || 'calm_month' => 0.0,
      'save10' => .10,
      'save5' => .05,
      'save15' => .15,
      'save25' => .25,
      _ => null,
    };

  ({Map<ProductType, double> gaps, double shortfall, bool needsIncome})
      _budgetCheck(double rate, double takeHome, double routineNet,
          Map<ProductType, double> gaps) => (
      gaps: gaps,
      needsIncome: rate > 0 && takeHome <= 0,
      shortfall: max(0, ((takeHome * rate - routineNet) * 100).round()) / 100,
    );

  double _assetPaymentDue(OwnedAsset asset, int month) =>
      asset.paymentPlan == PaymentPlan.rent
          ? (asset.rentPaidThroughMonth < month ? asset.monthlyPayment : 0)
          : min(asset.remainingBalance, asset.monthlyPayment);

  double assetPaymentsFor(PlayerState player) => money(player.assets.fold<double>(
      0, (sum, asset) => sum + _assetPaymentDue(asset, player.month)));

  double _cashFlowAtClose(PlayerState player, double assetPayments,
      {Iterable<String> basketIds = const []}) {
    final education = player.education;
    return player.takeHome +
        education.refundDue -
        assetPayments -
        player.loanPaymentDue -
        player.premiums -
        education.payable(player.age) -
        education.repayment -
        player.followUpWith(basketIds).cost;
  }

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

  ({PlayerState player, String? error}) settleLoan(
      PlayerState player, String loanId) {
    final loan = player.loans.where((loan) => loan.id == loanId).firstOrNull;
    if (loan == null || !loan.active) {
      return (player: player, error: 'This debt is no longer outstanding.');
    }
    final amount = loan.remainingBalance;
    if (player.bankBalance + 1e-8 < amount) {
      return (
        player: player,
        error: 'Not enough bank balance for this payment.',
      );
    }
    return (
      player: MilestoneProgress.afterPayment(
          player,
          player.copyWith(
            bankBalance: max(0.0, player.bankBalance - amount),
            purchaseSpending:
                player.recordExpense(earlyDebtSettlementsLabel, amount),
            loans: [
              for (final item in player.loans)
                item.id == loanId ? loan.settled() : item,
            ],
          )),
      error: null,
    );
  }

  List<Quest> generateQuests(HouseholdTier tier, int age, {int month = 1}) =>
      _selectMonthly(tier, age, month, null, const {});

  PlayerState startQuestMonth(PlayerState p,
          {Set<String> previous = const {}}) =>
      p.copyWith(quests: _selectMonthly(p.tier, p.age, p.month, p, previous));

  int reserveGoalCents(PlayerState player) =>
      (essentialTargetsFor(player).values.fold<double>(0, (a, b) => a + b) *
              100)
          .round() *
      3;

  List<Quest> currentQuests(PlayerState player) {
    final targets = essentialTargetsFor(player);
    return player.quests.map((quest) {
      if (quest.id == 'school_ready' || quest.id == 'school_lunch') {
        final items = quest.id == 'school_ready'
            ? const {'school_stationery', 'school_shoes', 'school_backpack', 'used_backpack'}
            : const {'snack_pack', 'lunch_ingredients'};
        return quest.copyWith(
            progress:
                player.purchases.any((p) => items.contains(p.itemId)) ? 1 : 0);
      }
      final category = quest.essentialCategory;
      if (category == null) return quest;
      final spent = essentialCredit(player, category);
      final target = targets[category] ?? 0;
      return quest.copyWith(
          progress: target > 0 && spent + 1e-8 >= target ? quest.target : 0);
    }).toList();
  }

  List<Quest> restoreQuests(PlayerState player) {
    final pool = [
      ..._questPool(player.tier, player.age),
      ..._extraQuests.where((q) => player.isMinor
          ? !const {
              'save10',
              'pay_bills',
              'interview',
              'calm_month',
              'emergency',
              'funding',
              'repayments',
              'debt_check',
              'compare_menus',
              'compare_flights',
              'travel_budget',
              'read_payslip',
              'cover_quiz',
              'care_prices'
            }.contains(q.id)
          : !const {'school_lunch', 'school_ready'}.contains(q.id))
    ];
    final templates = {for (final quest in pool) quest.id: quest};
    final restored = <Quest>[];
    for (final saved in player.quests) {
      if (!player.isMinor && saved.id == 'debt_free' && saved.complete) {
        restored.add(saved);
        continue;
      }
      final template = templates.remove(saved.id);
      if (template == null) continue;
      final isComparison = saved.id == 'compare' || saved.id == 'minor_compare';
      // Older saves did not keep the item IDs behind partial comparisons.
      final progress = isComparison && !saved.complete
          ? min(saved.progress, player.viewedCatalogItems.where((id) => !id.contains(':')).length)
          : saved.progress;
      restored.add(template.copyWith(progress: min(template.target, progress)));
    }
    final savedComparison = player.quests.where((q) => q.paidOnCompletion).firstOrNull;
    final comparison = PriceChallenge.lookup(savedComparison?.id ?? '')?.quest ??
        PriceChallenge.forMonth(player.isMinor, player.month, const {}).quest;
    final lesson = ShoppingLesson.forPlayer(player).quest;
    final savedLesson =
        player.quests.where((quest) => quest.id == lesson.id).firstOrNull;
    return [
      ...[...restored, ...templates.values].take(3),
      comparison.copyWith(progress: savedComparison?.progress ?? 0),
      lesson.copyWith(progress: savedLesson?.complete == true ? 1 : 0),
    ];
  }

  List<Quest> _questPool(HouseholdTier tier, int age) {
    if (age < 18) {
      return [
        const Quest(
            id: 'minor_budget',
            title: 'Plan your allowance',
            description:
                'Keep shop spending at or below 70% of your monthly allowance.',
            target: 1,
            rewardXp: 70),
        const Quest(
            id: 'minor_save',
            title: 'Allowance keeper',
            description:
                'Finish the month with at least 20% of your allowance left after shopping and surprise expenses.',
            target: 1,
            rewardXp: 90),
        const Quest(
            id: 'minor_compare',
            title: 'Compare before buying',
            description: 'Open 2 different items outside the +40 XP price challenge.',
            target: 2,
            rewardXp: 50),
      ];
    }
    final common = <Quest>[
      const Quest(
          id: 'budget_all',
          title: 'Every ringgit has a job',
          description:
              'Cover your monthly essentials and finish within your income.',
          target: 1,
          rewardXp: 80),
      const Quest(
          id: 'compare',
          title: 'Smart shopper',
          description: 'Open 3 different items outside the +40 XP price challenge.',
          target: 3,
          rewardXp: 60),
      const Quest(
          id: 'groceries',
          title: 'Stock the dapur',
          description: 'Meet your monthly grocery spending target.',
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
              id: 'health_ready',
              title: 'Health ready',
              description: 'Meet your monthly healthcare spending target.',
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
              id: 'give',
              title: 'Community fund',
              description: 'Buy the Community Contribution service.',
              target: 1,
              rewardXp: 80),
        ],
    };
    return [...common, ...tierPool];
  }

  LifeEvent practiceMonthEvent(PlayerState player) {
    final costBase = _eventCostBase(player);
    return player.isMinor || player.education.fullTimeStudent
        ? _schoolProject(costBase)
        : _festiveSeason(costBase);
  }

  double _eventCostBase(PlayerState player) =>
      player.monthlyIncome > 0 ? player.monthlyIncome : 1000;

  LifeEvent _schoolProject(double costBase) => LifeEvent('School project', 'Materials are due this week.',
        costBase * .12, 'book',
        choices: [
          (
            label: 'Buy new supplies',
            outcome: 'You bought a full set of new supplies.',
            cost: costBase * .12,
            followUp: FollowUp.none,
            wellbeing: (health: 0, stress: -2, joy: 1),
          ),
          (
            label: 'Reuse materials at home',
            outcome:
                'You reused materials and paid for the missing supplies.',
            cost: costBase * .04,
            followUp: FollowUp.none,
            wellbeing: (health: 0, stress: 3, joy: 1),
          ),
        ]);

  LifeEvent _festiveSeason(double costBase) => LifeEvent(
        'Festive season',
        'Celebrations increase household spending.',
        costBase * .15,
        'festival',
        choices: [
          (
            label: 'Host the full celebration',
            outcome:
                'You covered the food and supplies for the gathering.',
            cost: costBase * .15,
            followUp: FollowUp.none,
            wellbeing: (health: 0, stress: 2, joy: 10),
          ),
          (
            label: 'Organise a potluck',
            outcome:
                'Guests brought dishes and you covered the basics.',
            cost: costBase * .06,
            followUp: FollowUp.none,
            wellbeing: (health: 0, stress: 0, joy: 6),
          ),
        ]);

  LifeEvent laptopEvent(PlayerState player) {
    double quote(String id) {
      final item = townProducts.singleWhere((item) => item.id == id);
      return player.cpiPrice(item.price, item.cpiDivision);
    }

    final repair = quote('laptop_repair');
    return LifeEvent(
      'Laptop breakdown',
      player.education.studying
          ? 'Your laptop has stopped charging before an assignment. How will you keep studying?'
          : 'Your laptop stops charging during a busy week. What will you do?',
      repair, 'laptop',
      choices: [
        (
          label: 'Repair the charging port',
          outcome: 'The workshop fixed your laptop in two days.',
          cost: repair,
          wellbeing: (health: 0, stress: 2, joy: 0),
          followUp: FollowUp.repaired,
        ),
        (
          label: 'Buy a used laptop',
          outcome: 'You got back to work today with a second-hand laptop.',
          cost: quote('used_laptop'),
          wellbeing: (health: 0, stress: -1, joy: 2),
          followUp: FollowUp.secondHand,
        ),
        (
          label: 'Buy new with a warranty',
          outcome: 'You chose a new laptop with support included.',
          cost: player.cpiPrice(1800, '08'),
          wellbeing: (health: 0, stress: -3, joy: 4),
          followUp: FollowUp.warranty,
        ),
        (
          label: 'Borrow a laptop and postpone the repair',
          outcome: 'You borrowed a laptop for this month. Visit the workshop or thrift store next month to avoid a callout.',
          cost: 0.0,
          wellbeing: (health: 0, stress: 3, joy: -1),
          followUp: player.education.studying ? FollowUp.studyDelay : FollowUp.postponed,
        ),
      ],
    );
  }

  LifeEvent rollEvent(PlayerState player) {
    if (player.wellbeing.needsRecovery) return _recoveryEvent(player);
    // Job loss stops salary, but surprise expenses can still draw on savings.
    final costBase = _eventCostBase(player);
    const quietMonth = LifeEvent(
      'Quiet month',
      'No surprise spending this month.',
      0,
      'sparkles',
      choices: [
        (
          label: 'Take time to rest at home',
          outcome:
              'Your household took a quiet break and had time to recharge.',
          cost: 0,
          followUp: FollowUp.none,
          wellbeing: (health: 0, stress: -5, joy: 0),
        ),
        (
          label: 'Plan a free family outing',
          outcome: 'Your household spent time together without spending money.',
          cost: 0,
          followUp: FollowUp.none,
          wellbeing: (health: 0, stress: 0, joy: 5),
        ),
      ],
    );
    final canBreakLaptop = !player.isMinor &&
        (player.education.studying || !player.employment.seekingWork) &&
        !player.keptItems.any(isLaptopSolution) &&
        player.pendingEffect == FollowUp.none;
    final hasVehicle = player.assets.any((asset) => asset.type == ProductType.car);
    final insurableEvents = <LifeEvent>[
      LifeEvent('Clinic visit', 'An unexpected household medical bill.',
          costBase * .12, 'medical', risk: Cover.medical),
      if (hasVehicle)
        LifeEvent('Car breakdown', 'A worn component needs replacement.',
            costBase * .18, 'car', risk: Cover.vehicle,
            choices: [
              (
                label: 'Pay for an express repair',
                outcome:
                    'You paid for priority service to get the car back sooner.',
                cost: costBase * .18,
                followUp: FollowUp.none,
                wellbeing: (health: 0, stress: -2, joy: 0),
              ),
              (
                label: 'Take transit while the garage repairs it',
                outcome:
                    'You paid for a standard repair and temporary transit fares.',
                cost: costBase * .12,
                followUp: FollowUp.none,
                wellbeing: (health: 0, stress: 5, joy: 0),
              ),
            ])
    ];
    final events = player.isMinor || player.education.fullTimeStudent
        ? <LifeEvent>[
            _schoolProject(costBase),
            if (!player.isMinor) ...insurableEvents,
            LifeEvent('Birthday gift', 'A friend invited you to a party.',
                costBase * .08, 'gift',
                choices: [
                  (
                    label: 'Buy a gift yourself',
                    outcome: 'You covered the full cost of your gift.',
                    cost: costBase * .08,
                    followUp: FollowUp.none,
                    wellbeing: (health: 0, stress: 0, joy: 6),
                  ),
                  (
                    label: 'Chip in for a group gift',
                    outcome:
                        'You split the cost of a shared gift with friends.',
                    cost: costBase * .03,
                    followUp: FollowUp.none,
                    wellbeing: (health: 0, stress: -2, joy: 6),
                  ),
                ]),
            LifeEvent('Cracked screen', 'A basic phone repair is needed.',
                costBase * .25, 'phone',
                choices: [
                  (
                    label: 'Get a same-day repair',
                    outcome:
                        'You paid for a same-day repair and got your phone back immediately.',
                    cost: costBase * .25,
                    followUp: FollowUp.none,
                    wellbeing: (health: 0, stress: -3, joy: 1),
                  ),
                  (
                    label: 'Borrow a spare phone while you wait',
                    outcome:
                        'You borrowed a spare phone and booked a cheaper repair slot.',
                    cost: costBase * .15,
                    followUp: FollowUp.none,
                    wellbeing: (health: 0, stress: 4, joy: 0),
                  ),
                ]),
            quietMonth,
          ]
        : <LifeEvent>[
            ...insurableEvents,
            if (!hasVehicle)
              LifeEvent(
                  'Transport disruption',
                  'Your usual route is unavailable for several days.',
                  costBase * .18,
                  'car',
                  choices: [
                    (
                      label: 'Book rides directly',
                      outcome:
                          'You paid for direct rides and kept your usual departure time.',
                      cost: costBase * .18,
                      followUp: FollowUp.none,
                      wellbeing: (health: 0, stress: 0, joy: 0),
                    ),
                    (
                      label: 'Leave earlier and take a bus detour',
                      outcome:
                          'You paid lower fares and spent more time commuting.',
                      cost: costBase * .05,
                      followUp: FollowUp.none,
                      wellbeing: (health: 0, stress: 6, joy: -1),
                    ),
                  ]),
            _festiveSeason(costBase),
            LifeEvent('Appliance repair', 'The refrigerator needs attention.',
                costBase * .10, 'tools',
                choices: [
                  (
                    label: 'Book an urgent callout',
                    outcome:
                        'You paid the urgent callout rate to get the fridge running sooner.',
                    cost: costBase * .10,
                    followUp: FollowUp.fridgeFixed,
                    wellbeing: (health: 2, stress: -3, joy: 0),
                  ),
                  (
                    label: 'Store groceries with a neighbour and wait',
                    outcome:
                        'A neighbour stored your groceries until your standard repair appointment.',
                    cost: costBase * .06,
                    followUp: FollowUp.fridgeWait,
                    wellbeing: (health: 0, stress: 3, joy: 1),
                  ),
                ]),
            LifeEvent('Family support', 'A relative needs temporary help.',
                costBase * .08, 'family',
                choices: [
                  (
                    label: 'Cover the full amount',
                    outcome: 'You covered the shortfall yourself.',
                    cost: costBase * .08,
                    followUp: FollowUp.none,
                    wellbeing: (health: 0, stress: -1, joy: 5),
                  ),
                  (
                    label: 'Split the contribution with family',
                    outcome: 'Other family members helped cover the shortfall.',
                    cost: costBase * .04,
                    followUp: FollowUp.none,
                    wellbeing: (health: 0, stress: -2, joy: 4),
                  ),
                ]),
            quietMonth,
          ];
    if (canBreakLaptop) events.add(laptopEvent(player));
    return events[_random.nextInt(events.length)];
  }

  LifeEvent _recoveryEvent(PlayerState player) {
    final wellbeing = player.wellbeing;
    final health = wellbeing.health == 0 ? 16 : 0;
    final stress = wellbeing.stress == 100 ? -18 : 0;
    final joy = wellbeing.joy == 0 ? 12 : 0;
    final clinicCost = player.cpiPrice(25, '06');
    return LifeEvent(
      'Time to recover',
      'A wellbeing score reached its limit. Pick an activity to help your household recover.',
      0,
      'sparkles',
      choices: [
        (
          label: 'Take time to rest at home',
          outcome: 'Your household took a quiet break and had time to recharge.',
          cost: 0,
          followUp: FollowUp.none,
          wellbeing: (health: health + 4, stress: stress - 3, joy: joy),
        ),
        (
          label: 'Plan a free family outing',
          outcome: 'Your household spent time together without spending money.',
          cost: 0,
          followUp: FollowUp.none,
          wellbeing: (health: health, stress: stress, joy: joy + 5),
        ),
        if (wellbeing.health == 0 && !player.isMinor && player.bankBalance >= clinicCost)
          (
            label: 'Get extra care',
            outcome: 'Your household paid for extra care and took time to recover.',
            cost: clinicCost,
            followUp: FollowUp.none,
            wellbeing: (health: health + 12, stress: stress - 3, joy: joy),
          ),
      ],
    );
  }

  ({PlayerState player, MonthResult result}) endMonth(PlayerState player,
      {LifeEvent? resolvedEvent, PlayerState Function(PlayerState)? nextPrices}) {
    final education = player.education;
    if (education.needsChoice) throw StateError('Choose your next step first.');
    final rolledEvent = resolvedEvent ?? rollEvent(player);
    final event = player.settleEvent(
        rolledEvent.choices.isEmpty ? rolledEvent.rounded() : rolledEvent.resolve(0));
    final actual = player.purchaseSpending;
    double paymentDue(OwnedAsset asset) =>
        _assetPaymentDue(asset, player.month);
    final debtPayments = assetPaymentsFor(player);
    // Checkout already debited purchases. Include them only in the monthly net.
    final loanPayments = player.loanPaymentDue;
    final closeoutChange = money(_cashFlowAtClose(player, debtPayments) - event.cost);
    // Round at the ledger boundary so a rounding residue cannot turn a
    // break-even month into a shortfall.
    final cash = money(player.bankBalance + closeoutChange);
    final savings = money(player.savingsBalance + player.savingsInterest);
    final savingsUsed = min(savings, max(0.0, -cash));
    final closingCash = money(cash + savingsUsed);
    // Transfers are internal. Interest belongs in the ledger, not spending performance.
    final routineNet = money(closeoutChange - player.purchaseTotal);
    final netChange = money(routineNet + player.savingsInterest);
    // A one-off payoff belongs in the cash report. Routine budget and job
    // checks measure whether the household can cover its regular expenses.
    final change = ((routineNet + player.earlyDebtSettlements) * 100).round() / 100;
    final slip = player.payslip;
    final savingsRate = slip.takeHome > 0
        ? change / slip.takeHome
        : (change < 0 ? -.30 : 0.0);
    final essentialTargets = essentialTargetsFor(player);
    // All budget quests settle against the same purchases and payslip.
    final missing = essentialGapsFor(player)..removeWhere((_, gap) => gap == 0);
    final unmetEssentials = missing.keys.map((type) => type.label).toList();
    final essentialCoverage = essentialTargets.entries.fold<double>(
          0,
          (sum, entry) =>
              sum +
              (entry.value <= 0
                  ? 1.0
                  : (essentialCredit(player, entry.key) / entry.value)
                      .clamp(0.0, 1.0)),
        ) /
        essentialTargets.length;
    final effect = event.wellbeing;
    final shopping = player.shopEffect;
    final previous = player.dueEffect;
    final monthlyEffects = player.wellbeing.monthlyEffects;
    final joyDrift = (player.wellbeing.joy - 50).abs() < 3
        ? 0
        : (player.wellbeing.joy < 50 ? 2 : -2);
    // With full coverage and non-negative net, the score already exceeds
    // the job warning threshold without quest points. Stress can therefore
    // be checked here without making score and stress depend on each other.
    final baseStress = (player.lacksShelter ? 14 : 0) +
        (player.lacksTransport ? 5 : 0) +
        (closingCash < 0 ? 5 : 0) +
        shopping.stress + previous.stress + effect.stress +
        monthlyEffects.stress;
    final evaluatedQuests = currentQuests(player).map((quest) {
      final rate = _questSavingsRate(quest.id);
      final requirements = rate == null ? null : _budgetCheck(
          rate, slip.takeHome, quest.id == 'emergency' ? routineNet : change, missing);
      final completedAtMonthEnd = requirements != null
          ? !requirements.needsIncome &&
              requirements.gaps.isEmpty &&
              requirements.shortfall == 0 &&
              (quest.id != 'calm_month' ||
                  (player.wellbeing.stress > 0 &&
                      baseStress + player.workloadStress - 3 < 0))
          : switch (quest.id) {
              'minor_save' => savingsRate >= .20,
              'minor_budget' =>
                player.purchaseTotal <= player.monthlyIncome * .70,
              'utility_budget' => player.utilityTotal > 0 &&
                  (actual[ProductType.utilities.label] ?? 0) >=
                      player.utilityTotal &&
                  change >= 0,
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
    // Keep large recurring deficits distinct from small overruns, without
    // penalising a one-off early repayment or a job seeker twice.
    score += savingsRate.clamp(-.50, .30) * 50;
    score += min(completed * 5, 15);
    // The 80+ band requires every essential, even when bonus quests are done.
    // Only active learning counts here. Allowance and savings already
    // receive their own points and the Shop decision is scored separately.
    YouthScore? youth;
    if (player.isMinor) {
      final lesson = ShoppingLesson.forPlayer(player).id;
      final passed = evaluatedQuests.where((q) => q.complete).map((q) => q.id).toSet();
      final decision = passed.remove(lesson);
      passed.removeAll({'minor_budget', 'minor_save'});
      youth = (
        allowance: change >= 0 ? 30 : 0,
        savings: savingsRate >= .20 ? 25 : (savingsRate.clamp(0.0, .20) * 125).floor(),
        decision: decision ? 25 : 0,
        learning: min(2, passed.length) * 10,
      );
    }
    final budgetScore = youth != null
        ? youth.allowance + youth.savings + youth.decision + youth.learning
        : (score * essentialCoverage)
        .round().clamp(0, unmetEssentials.isEmpty ? 100 : 79);
    final employment = player.employment;
    final working = player.salaried;
    final poor = budgetScore < Employment.minimumBudgetScore;
    final poorMonths = working && poor ? employment.poorMonthStreak + 1 : 0;
    final dismissed = poorMonths >= 4;
    final stressChange = baseStress +
        (change < 0
            ? 7
            : poor || unmetEssentials.isNotEmpty
                ? 0
                : -3) +
        (poor ? 2 : 0) +
        (dismissed ? 6 : 0);
    // The poor-month minimum applies to financial pressure. Workload
    // is an independent commitment and contributes exactly once.
    // A shopping bonus may soften pressure but cannot turn an unmet need
    // or an overdrawn month into a relaxing one. Preserve recovery at 100.
    final pressure = poor
        ? 2
        : change < 0 || unmetEssentials.isNotEmpty
            ? 1
            : 0;
    final stressBeforeWork = dismissed
        ? max(8, stressChange)
        : pressure > 0 && player.wellbeing.stress < 100
            ? max(pressure, stressChange)
            : stressChange;
    final wellbeing = player.wellbeing.adjust(
      health: (player.lacksShelter
              ? (player.monthsWithoutShelter > 0 ? -10 : -5)
              : 0) +
          (essentialCoverage * 12 - 8).round() +
          shopping.health + effect.health +
          monthlyEffects.health,
      stress: stressBeforeWork + player.workloadStress,
      joy: (player.lacksShelter ? -10 : 0) +
          (player.lacksTransport ? -3 : 0) +
          joyDrift +
          shopping.joy + previous.joy + effect.joy +
          monthlyEffects.joy,
    );
    final seekingWork = employment.seekingWork || dismissed;
    final employmentNotice = dismissed
        ? EmploymentNotice.dismissed
        : poorMonths == 3
            ? EmploymentNotice.warning
            : null;
    // During job search, essentials may come out of savings.
    final controlledSpending = unmetEssentials.isEmpty &&
        (employment.seekingWork
            ? actual.entries.every((entry) =>
                entry.value <= 0 || entry.key == earlyDebtSettlementsLabel ||
                essentialTargets.keys.any((type) => type.label == entry.key))
            : change >= 0);
    final recentMonths = [
      if (working || employment.seekingWork)
        HiringMonth(budgetScore, controlledSpending: controlledSpending),
      ...employment.recentMonths,
    ].take(3).toList();

    final questXp = evaluatedQuests
        .where((quest) => quest.complete && !quest.paidOnCompletion)
        .fold<int>(0, (sum, quest) => sum + quest.rewardXp);
    final wellbeingXpAdjustment = player.wellbeing.xpAdjustment(questXp);
    final xpGained = budgetScore * 2 + questXp + wellbeingXpAdjustment;
    final newXp = player.xp + xpGained;
    final newLevel = 1 + newXp ~/ 500;
    var high = budgetScore >= 80 ? player.highScoreStreak + 1 : 0;
    var low = budgetScore < 35 ? player.lowScoreStreak + 1 : 0;
    final tier = player.tier;

    final paidAssets = player.assets.map((asset) {
      if (asset.remainingBalance <= 0) return asset;
      return asset.copyWith(
        remainingBalance: money(asset.remainingBalance - paymentDue(asset)),
      );
    }).toList();
    final birthdayMonths = education.birthdayMonths + 1;
    final nextAge = player.age + (birthdayMonths == 12 ? 1 : 0);
    final studied = education.monthsStudied + (education.studying ? 1 : 0);
    final finished = education.studying && studied == education.duration;
    final path = player.isMinor && nextAge == 18
        ? LifePath.deciding
        : finished
            ? (education.workStudy ? LifePath.working : LifePath.graduated)
            : education.path;
    final qualified = finished ? education.withCompletedCourse(education) : education;
    final nextEducation = qualified.copyWith(
      path: path,
      clearTerms: finished,
      monthsStudied: studied,
      workStudy: education.workStudy && !finished,
      paused:
          education.paused || (dismissed && education.workStudy && !finished),
      employer: dismissed ? EmployerAid.none : education.employer,
      applications: dismissed
          ? education.applications
              .where((request) =>
                  request != 'sponsorship' && request != 'reimbursement')
              .toList()
          : education.applications,

      refundDue: education.employer == EmployerAid.reimbursement
          ? education.employerShare(player.age)
          : 0,
      epfBalance: ((education.epfBalance -
                      education.withdrawal(player.age) +
                      slip.educationCredit) *
                  100)
              .round() /
          100,
      birthdayMonths: birthdayMonths % 12,
      debt: ((education.debt +
                      education.borrowing(player.age) -
                      education.repayment) *
                  100)
              .round() /
          100,
    );
    final monthsInRole = working ? player.monthsInRole + 1 : 0;
    final eligibleForOffer = working && !dismissed && !nextEducation.needsChoice;
    var offer = eligibleForOffer ? player.availablePromotion : null;
    final due = eligibleForOffer && poorMonths < 3 && offer == null &&
        monthsInRole >= player.careerLevel.promotionMonths && player.careerLevel != CareerLevel.values.last;
    if (due) {
      final nextLevel = CareerLevel.values[player.careerLevel.index + 1];
      final salary = max(incomeForRole(player.careerPath, nextLevel), (player.mainIncome * 110).round() / 100);
      offer = TierPromotionOffer(tier, player.careerPath, nextLevel, salary);
    }
    final updated = player.copyWith(
      clearSideJob: dismissed, partTimeJob: dismissed ? player.sideJob : null, tierPromotionOffer: offer,
      clearTierPromotion: offer == null,
      monthsInRole: due || dismissed ? 0 : monthsInRole,
      age: nextAge,
      education: nextEducation,
      employment: Employment(
        seekingWork: seekingWork,
        poorMonthStreak: dismissed ? 0 : poorMonths,
        lastApplicationMonth: employment.lastApplicationMonth,
        recentMonths: recentMonths,
        reapplyMonths: {
          for (final entry in employment.reapplyMonths.entries)
            if (entry.value > player.month + 1) entry.key: entry.value,
        },
      ),
      careerProgress: !working
          ? player.careerProgress
          : {
              ...player.careerProgress,
              player.careerPath.name: player
                  .progressFor(player.careerPath)
                  .recordSalary(player.mainIncome),
            },
      tier: tier,
      monthlyIncome: nextEducation.needsChoice || seekingWork
          ? (player.activeShifts?.monthlyPay ?? 0)
          : nextAge < 18
              ? incomeForMinor(nextAge, tier)
              : education.fullTimeStudent
                  ? player.monthlyIncome
                  : player.monthlyIncome,
      retirementSavings: ((player.retirementSavings + slip.retirementCredit) * 100).round() / 100,
      bankBalance: closingCash,
      savingsBalance: savings - savingsUsed,
      bankruptcy: closingCash < 0
          ? (net: netChange, income: player.availableIncome,
              missing: unmetEssentials)
          : null,
      purchaseSpending: const {},
      purchases: const [],
      month: player.month + 1,
      xp: newXp,
      level: newLevel,
      healthScore: budgetScore,
      wellbeing: wellbeing,
      monthsWithoutShelter: player.lacksShelter ? player.monthsWithoutShelter + 1 : 0,
      highScoreStreak: high,
      lowScoreStreak: low,
      assets: paidAssets,
      loans: player.loans.map((loan) => loan.afterMonth(player.month)).toList(),
      quests: const [],
      viewedCatalogItems: const {},
      lastEvent: event,
      pendingEffect: event.followUp,
    );
    final rewarded = player.milestones.closeMonth(player, updated,
        net: netChange,
        needsCovered: unmetEssentials.isEmpty,
        graduated: finished,
        reserveGoalCents: reserveGoalCents(player));
    return (
      player: startQuestMonth(nextPrices?.call(rewarded) ?? rewarded,
          previous: player.quests.map((q) => q.id).toSet()),
      result: MonthResult(
        newMilestones: [
          for (final badge in Milestone.values)
            if (!player.milestones.has(badge) && rewarded.milestones.has(badge))
              badge
        ],
        score: budgetScore,
        xpGained: rewarded.xp - player.xp,
        questsCompleted: completed,
        unfinishedQuests: [
          for (final quest in evaluatedQuests)
            if (!quest.complete) quest.title,
        ],
        event: event,
        actualExpenses: {
          ...actual,
          if (player.premiums > 0) 'Insurance premiums': player.premiums,
          if (previous.cost > 0) 'Previous event': previous.cost,
          if (education.payable(player.age) > 0)
            'Tuition': education.payable(player.age),
          if (education.repayment > 0) 'PTPTN repayment': education.repayment,
        },
        youthScore: youth,
        savingsUsed: savingsUsed,
        balanceChange: netChange,
        assetPayments: debtPayments,
        tierMessage: null,
        unmetEssentials: unmetEssentials,
        loanPayments: loanPayments,
        wellbeingXpAdjustment: wellbeingXpAdjustment,
        employmentNotice: employmentNotice,
        graduated: finished,
      ),
    );

  }

  static ({double min, double max}) allowanceRange(
      int age, HouseholdTier tier) {
    if (age < 7) {
      return switch (tier) {
        HouseholdTier.B40 => (min: 12, max: 24),
        HouseholdTier.M40 => (min: 24, max: 48),
        HouseholdTier.T20 => (min: 36, max: 72),
      };
    }
    return switch (tier) {
      HouseholdTier.B40 => age <= 12 ? (min: 40, max: 80) : (min: 80, max: 160),
      HouseholdTier.M40 =>
        age <= 12 ? (min: 60, max: 120) : (min: 150, max: 300),
      HouseholdTier.T20 =>
        age <= 12 ? (min: 100, max: 200) : (min: 250, max: 500),
    };
  }

  double incomeForMinor(int age, HouseholdTier tier) {
    final range = allowanceRange(age, tier);
    return _between(range.min, range.max);
  }


  double _between(num min, num max) =>
      min.toDouble() + _random.nextDouble() * (max.toDouble() - min.toDouble());
}
