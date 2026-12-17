import 'avatars.dart';
import 'payroll.dart';
import 'loans.dart';
import 'education.dart';
export 'payroll.dart';
export 'education.dart';

part 'milestones.dart';
part 'career_rules.dart';
part 'dining.dart';
part 'flights.dart';
part 'price_challenges.dart';
part 'insurance.dart';
part 'shopping_effects.dart';

/// Round at transaction boundaries. The small tolerance handles binary
/// representations just below a half-sen, including negative refunds.
double money(double amount) =>
    (amount * 100 + amount.sign * 1e-8).round() / 100;

/// The enum names are also the tier codes stored in household and history JSON.
enum HouseholdTier {
  B40, // ignore: constant_identifier_names
  M40, // ignore: constant_identifier_names
  T20 // ignore: constant_identifier_names
}

extension HouseholdTierX on HouseholdTier {
  String get label => name.toUpperCase();
  int get rank => index;
}

enum CareerLevel {
  entry('Entry-level career'),
  experienced('Experienced career'),
  advanced('Advanced career'),
  lead('Lead career'),
  executive('Executive career');

  const CareerLevel(this.label);
  final String label;
}

/// Illustrative career progression for the simulation.
enum CareerPath {
  service,
  technical,
  business;

  String occupationForLevel(CareerLevel level) => switch (this) {
        CareerPath.service => [
            'Retail & F&B staff',
            'Retail & F&B manager',
            'Sales director', 'Regional sales director', 'Chief commercial officer'
          ][level.index],
        CareerPath.technical => [
            'Warehouse & delivery worker',
            'Technical & logistics specialist',
            'Senior technology specialist', 'Technology lead', 'Technology director'
          ][level.index],
        CareerPath.business => [
            'Customer service & admin assistant',
            'Business & finance executive',
            'Company director', 'Managing director', 'Group managing director'
          ][level.index],
      };

  static const salaryOfferSpread = .10;

  int salaryBenchmark(CareerLevel level) => switch (this) {
        CareerPath.service => [
            2200,
            4500,
            11000, 13500, 16000
          ][level.index],
        CareerPath.technical => [
            2400,
            4500,
            6500, 8200, 10500
          ][level.index],
        CareerPath.business => [
            2700,
            4500,
            12000, 14500, 17500
          ][level.index],
      };

  static CareerPath fromJson(Object? value) => values.firstWhere((path) => path.name == value, orElse: () => CareerPath.service);
}

enum PartTimeJob {
  cafe('Café crew', 12, 4, 50),
  retail('Shop assistant', 10, 5, 65),
  event('Event crew', 6, 8, 100);

  const PartTimeJob(this.label, this.shifts, this.hours, this.payPerShift);
  final String label;
  final int shifts, hours, payPerShift;
  double get monthlyPay => (shifts * payPerShift).toDouble();
}

enum ProductType {
  tech('Tech Accessories'),
  fashion('Fashion & Apparel'),
  beauty('Beauty & Skincare'),
  food('Food & Snacks'),
  subscription('Subscription Services'),
  delivery('Food Delivery'),
  entertainment('Entertainment & Experiences'),
  service('Services'),
  home('Homes'),
  car('Cars'),
  groceries('Groceries'),
  transport('Transport'),
  healthcare('Healthcare'),
  utilities('Utilities');

  const ProductType(this.label);
  final String label;
}

enum PaymentPlan {
  full,
  instalment,
  rent,
  once
}

class Quest {
  const Quest({
    required this.id,
    required this.title,
    required this.description,
    required this.target,
    required this.rewardXp,
    this.progress = 0,
  });

  final String id;
  final String title;
  final String description;
  final int target;
  final int rewardXp;
  final int progress;

  bool get complete => progress >= target;
  bool get paidOnCompletion => PriceChallenge.lookup(id) != null;
  Set<String> get priceItems => PriceChallenge.lookup(id)?.items ?? const {};
  static Set<String> comparisonItems(bool minor) => minor
      ? const {'snack_pack', 'lunch_ingredients', 'nasi_lemak'}
      : const {'rice', 'value_rice', 'premium_rice'};

  static Quest priceComparison(bool minor) => Quest(
    id: minor ? 'compare_lunch' : 'compare_pantry',
    title: minor ? 'Compare lunch prices' : 'Compare grocery prices',
    description: minor ? 'Check two different lunch options in the shop.' : 'Check the price per kg of two rice packs.',
    target: 2, rewardXp: 40,
  );

  bool get checkedAtMonthEnd => switch (id) {
        'minor_budget' || 'minor_save' || 'budget_all' || 'save5' || 'save15' || 'save25' || 'save10' || 'emergency' || 'calm_month' => true,
        _ => false,
      };

  ProductType? get essentialCategory => switch (id) {
    'pay_bills' => ProductType.utilities,
    'groceries' => ProductType.groceries,
    'health_ready' => ProductType.healthcare,
    _ => null,
  };

  bool get practiceChallenge => const {'basket_swap','funding','repayments','cover_quiz','travel_budget'}.contains(id);

  Quest copyWith({int? progress}) => Quest(
        id: id,
        title: title,
        description: description,
        target: target,
        rewardXp: rewardXp,
        progress: progress ?? this.progress,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'target': target,
        'rewardXp': rewardXp,
        'progress': progress,
      };

  factory Quest.fromJson(Map<String, dynamic> json) => Quest(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        target: json['target'] as int,
        rewardXp: json['rewardXp'] as int,
        progress: json['progress'] as int? ?? 0,
      );
}

class OwnedAsset {
  const OwnedAsset({
    required this.id,
    required this.name,
    required this.type,
    required this.purchasePrice,
    required this.resaleValue,
    required this.remainingBalance,
    required this.monthlyPayment,
    required this.paymentPlan,
    this.rentPaidThroughMonth = 0,
    required this.icon,
  });

  final String id;
  final String name;
  final ProductType type;
  final double purchasePrice;
  final double resaleValue;
  final double remainingBalance;
  final double monthlyPayment;
  final PaymentPlan paymentPlan;
  final int rentPaidThroughMonth;
  final String icon;

  // Random starts, purchases and practice saves use different instance IDs.
  String get catalogueId {
    if (id == 'tutorial_car') return 'used_compact_car';
    return id.replaceFirst(RegExp(r'^starting_'), '')
        .replaceFirst(RegExp(r'_(\d+|test|practice)$'), '');
  }

  factory OwnedAsset.fullyPaid(ShopItem item) => OwnedAsset(
    id: 'starting_${item.id}', name: item.name, type: item.type,
    purchasePrice: item.price, resaleValue: money(item.price * .75),
    remainingBalance: 0, monthlyPayment: 0, paymentPlan: PaymentPlan.full, icon: item.icon,
  );

  OwnedAsset copyWith({double? remainingBalance}) => OwnedAsset(
        id: id,
        name: name,
        type: type,
        purchasePrice: purchasePrice,
        resaleValue: resaleValue,
        remainingBalance: remainingBalance ?? this.remainingBalance,
        monthlyPayment: monthlyPayment,
        paymentPlan: paymentPlan,
        rentPaidThroughMonth: rentPaidThroughMonth,
        icon: icon,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type.name,
        'purchasePrice': purchasePrice,
        'resaleValue': resaleValue,
        'remainingBalance': remainingBalance,
        'monthlyPayment': monthlyPayment,
        'paymentPlan': paymentPlan.name,
        'rentPaidThroughMonth': rentPaidThroughMonth,
        'icon': icon,
      };

  factory OwnedAsset.fromJson(Map<String, dynamic> json, {int legacyRentPaidThroughMonth = 0}) => OwnedAsset(
        id: json['id'] as String,
        name: json['name'] as String,
        type: ProductType.values.byName(json['type'] as String),
        purchasePrice: (json['purchasePrice'] as num).toDouble(),
        resaleValue: (json['resaleValue'] as num).toDouble(),
        remainingBalance: (json['remainingBalance'] as num).toDouble(),
        monthlyPayment: (json['monthlyPayment'] as num).toDouble(),
        paymentPlan: PaymentPlan.values.byName(json['paymentPlan'] as String),
        rentPaidThroughMonth: json['rentPaidThroughMonth'] as int? ?? legacyRentPaidThroughMonth,
        icon: json['icon'] as String,
      );
}

class ShopItem {
  const ShopItem({
    required this.id,
    required this.name,
    required this.type,
    required this.price,
    required this.description,
    required this.icon,
    this.monthlyPayment = 0,
    this.cpiDivision,
    this.allowedPlans = const [
      PaymentPlan.once
    ],
  });

  final String id;
  final String name;
  final ProductType type;
  final double price;
  final double monthlyPayment;
  final String? cpiDivision;
  final String description;
  final String icon;
  final List<PaymentPlan> allowedPlans;

  static String imageFor(String id) => 'assets/images/shop/${id == 'value_rice' ? 'rice' : id}.png';
  String get imageAsset => imageFor(id);

  bool get canAddToBasket => allowedPlans.length == 1 && allowedPlans.single == PaymentPlan.once && type != ProductType.home && type != ProductType.car && type != ProductType.utilities;
}

class PurchaseLine {
  const PurchaseLine({
    required this.itemId,
    required this.name,
    required this.type,
    required this.plan,
    required this.unitPaid,
    this.menuPrice,
    required this.quantity,
  });

  final String itemId;
  final String name;
  final ProductType type;
  final PaymentPlan plan;
  final double unitPaid;
  // Older purchases predate venue charges. Never recalculate them on restore.
  final double? menuPrice;
  final int quantity;

  double get total => money(unitPaid * quantity);
  bool get canRemove => plan == PaymentPlan.once && type != ProductType.home && type != ProductType.car;

  PurchaseLine withQuantity(int quantity) => PurchaseLine(
        itemId: itemId,
        name: name,
        type: type,
        plan: plan,
        menuPrice: menuPrice,
        unitPaid: unitPaid,
        quantity: quantity,
      );

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'name': name,
        'type': type.name,
        'plan': plan.name,
        if (menuPrice != null) 'menuPrice': menuPrice,
        'unitPaid': unitPaid,
        'quantity': quantity,
      };

  factory PurchaseLine.fromJson(Map<String, dynamic> json) => PurchaseLine(
        itemId: json['itemId'] as String,
        name: json['name'] as String,
        type: ProductType.values.byName(json['type'] as String),
        plan: PaymentPlan.values.byName(json['plan'] as String),
        menuPrice: (json['menuPrice'] as num?)?.toDouble(),
        unitPaid: (json['unitPaid'] as num).toDouble(),
        quantity: json['quantity'] as int,
      );
}

typedef WellbeingDelta = ({
  int health,
  int stress,
  int joy
});

class HouseholdWellbeing {
  const HouseholdWellbeing({this.health = 70, this.stress = 30, this.joy = 50});

  final int health;
  final int stress;
  final int joy;

  bool get needsRecovery => health == 0 || stress == 100 || joy == 0;

  WellbeingDelta get monthlyEffects => (
        health: (stress <= 20 ? 2 : 0) - (stress >= 80 ? 3 : 0),
        stress: joy >= 80 ? -3 : 0,
        joy: stress == 0 ? 3 : (stress >= 80 ? -3 : 0),
      );

  int xpAdjustment(int questXp) {
    final reward = (health >= 80 ? 8 : 0) + (joy == 100 ? 6 : 0);
    final penalty = (health <= 20 ? 4 : 0) + (joy <= 20 ? 4 : 0);
    return reward - penalty.clamp(0, questXp.clamp(0, 6));
  }

  HouseholdWellbeing adjust({int health = 0, int stress = 0, int joy = 0}) => HouseholdWellbeing(
        health: (this.health + health).clamp(0, 100),
        stress: (this.stress + stress).clamp(0, 100),
        joy: (this.joy + joy).clamp(0, 100),
      );

  Map<String, int> toJson() => {
        'health': health,
        'stress': stress,
        'joy': joy
      };

  factory HouseholdWellbeing.fromJson(Map<String, dynamic>? json) => HouseholdWellbeing(
        health: (json?['health'] as int? ?? 70).clamp(0, 100),
        stress: (json?['stress'] as int? ?? 30).clamp(0, 100),
        joy: (json?['joy'] as int? ?? 50).clamp(0, 100),
      );
}

class LifeEvent {
  const LifeEvent(this.title, this.description, this.cost, this.icon,
      {this.choices = const [],
      this.risk,
      this.covered = 0,
      this.followUp = FollowUp.none,
      this.wellbeing = (
        health: 0,
        stress: 0,
        joy: 0
      )});
  final String title;
  final String description;
  final double cost;
  final String icon;
  final Cover? risk;
  final double covered;
  final WellbeingDelta wellbeing;
  final FollowUp followUp;
  final List<
      ({
        String label,
        String outcome,
        double cost,
        FollowUp followUp,
        WellbeingDelta wellbeing
      })> choices;

  LifeEvent rounded() {
    final amount = money(cost);
    if (cost == amount) return this;
    return LifeEvent(title, description, amount, icon, choices: choices,
        risk: risk, covered: covered, wellbeing: wellbeing, followUp: followUp);
  }

  LifeEvent resolve(int choiceIndex) {
    final choice = choices[choiceIndex];
    return LifeEvent(title, choice.outcome, money(choice.cost), icon,
        risk: risk, wellbeing: choice.wellbeing, followUp: choice.followUp);
  }
}

enum EmploymentNotice {
  warning,
  dismissed
}

typedef YouthScore = ({int allowance, int savings, int decision, int learning});

class MonthResult {
  final YouthScore? youthScore;
  final double savingsUsed;
  const MonthResult({
    this.youthScore,
    this.savingsUsed = 0,
    required this.score,
    required this.xpGained,
    required this.questsCompleted,
    required this.event,
    required this.actualExpenses,
    required this.balanceChange,
    required this.assetPayments,
    required this.tierMessage,
    this.unmetEssentials = const [],
    this.unfinishedQuests = const [],
    this.newMilestones = const [],
    this.loanPayments = 0,
    this.wellbeingXpAdjustment = 0,
    this.employmentNotice,
    this.careerPromotion = false,
    this.graduated = false,
  });

  final int score;
  final int xpGained;
  final int questsCompleted;
  final LifeEvent event;
  final Map<String, double> actualExpenses;
  final double balanceChange;
  final double assetPayments;
  final String? tierMessage;
  final List<String> unmetEssentials;
  final List<String> unfinishedQuests;
  final List<Milestone> newMilestones;
  final double loanPayments;
  final int wellbeingXpAdjustment;
  final EmploymentNotice? employmentNotice;
  final bool careerPromotion;
  final bool graduated;
  bool get positive => unmetEssentials.isEmpty && score >= 55 && balanceChange >= 0;
}

class SpendingMonth {
  const SpendingMonth({
    required this.month,
    required this.income,
    required this.score,
    required this.balanceChange,
    required this.eventTitle,
    required this.expenses,
  });

  final int month;
  final double income;
  final int score;
  final double balanceChange;
  final String eventTitle;
  final Map<String, double> expenses;

  double get totalSpent => money(expenses.values.fold<double>(0, (sum, value) => sum + value));
  bool get fullBreakdown => expenses.containsKey('Life event') && expenses.containsKey('Asset payments');

  factory SpendingMonth.fromResult(PlayerState before, MonthResult result) => SpendingMonth(
        month: before.month,
        income: before.availableIncome,
        score: result.score,
        balanceChange: result.balanceChange,
        eventTitle: result.event.title,
        expenses: {
          ...result.actualExpenses,
          'Life event': result.event.cost,
          'Asset payments': result.assetPayments,
          'Loan repayments': result.loanPayments,
        },
      );

  factory SpendingMonth.fromJson(Map<String, dynamic> json) => SpendingMonth(
        month: (json['month_number'] as num).toInt(),
        income: (json['income'] as num).toDouble(),
        score: (json['health_score'] as num).toInt(),
        balanceChange: (json['balance_change'] as num).toDouble(),
        eventTitle: json['event_title'] as String,
        expenses: (json['actual_expenses'] as Map<String, dynamic>).map(
          (key, value) => MapEntry(key, (value as num).toDouble()),
        ),
      );
}

enum AppColorTheme {
  yellow,
  green,
  blue,
  red,
  black;

  String get label => name[0].toUpperCase() + name.substring(1);

  static AppColorTheme fromJson(Object? value) => values.firstWhere(
        (theme) => theme.name == value,
        orElse: () => green,
      );
}

/// Career history starts when recorded; older saves receive empty statistics.
class CareerProgress {
  const CareerProgress({this.completedJobs = 0, this.totalEarnings = 0});
  static const seniorThreshold = 25;
  final int completedJobs;
  final double totalEarnings;
  bool get isSenior => completedJobs >= seniorThreshold;
  double get rankProgress => (completedJobs / seniorThreshold).clamp(0.0, 1.0);
  int get jobsUntilSenior => (seniorThreshold - completedJobs).clamp(0, seniorThreshold);
  CareerProgress recordSalary(double salary) => CareerProgress(completedJobs: completedJobs + 1, totalEarnings: totalEarnings + salary);
  Map<String, dynamic> toJson() => {
        'completedJobs': completedJobs,
        'totalEarnings': totalEarnings
      };
  factory CareerProgress.fromJson(Map<String, dynamic> json) => CareerProgress(completedJobs: (json['completedJobs'] as num?)?.toInt() ?? 0, totalEarnings: (json['totalEarnings'] as num?)?.toDouble() ?? 0);
}

class HiringMonth {
  const HiringMonth(this.healthScore, {required this.controlledSpending});

  final int healthScore;
  final bool controlledSpending;

  Map<String, dynamic> toJson() => {
        'healthScore': healthScore,
        'controlledSpending': controlledSpending,
      };

  factory HiringMonth.fromJson(Map<String, dynamic> json) => HiringMonth(json['healthScore'] as int, controlledSpending: json['controlledSpending'] as bool);
}

class Employment {
  const Employment({
    this.seekingWork = false,
    this.poorMonthStreak = 0,
    this.lastApplicationMonth = 0,
    this.recentMonths = const [],
    this.reapplyMonths = const {},
  });

  final bool seekingWork;
  final int poorMonthStreak;
  final int lastApplicationMonth;
  final List<HiringMonth> recentMonths;
  final Map<String, int> reapplyMonths;

  static const interviewQuestionCount = 2;
  static const rejectionMonths = 3;
  static const minimumBudgetScore = 35;

  static String roleKey(CareerPath path, CareerLevel level) => '${path.name}-${level.name}';

  int chanceWithCorrectAnswers(int count) => (hiringChance + count * 20).clamp(0, 100);

  bool get warned => !seekingWork && poorMonthStreak >= 3;

  int get hiringChance {
    if (recentMonths.isEmpty) return 20;
    final health = recentMonths.fold<int>(0, (sum, month) => sum + month.healthScore);
    final controlled = recentMonths.where((month) => month.controlledSpending).length;
    return (20 + (health * .45 + controlled * 25) / recentMonths.length).round();
  }

  Map<String, dynamic> toJson() => {
        'seekingWork': seekingWork,
        'poorMonthStreak': poorMonthStreak,
        'lastApplicationMonth': lastApplicationMonth,
        'reapplyMonths': reapplyMonths,
        'recentMonths': recentMonths.map((month) => month.toJson()).toList(),
      };

  factory Employment.fromJson(Map<String, dynamic> json) {
    final recentMonths = (json['recentMonths'] as List<dynamic>? ?? const [])
        .map((month) => HiringMonth.fromJson(month as Map<String, dynamic>))
        .toList();
    final savedStreak = json['poorMonthStreak'] as int? ?? 0;
    // Older saves also counted cash shortfalls. Retain only months that
    // qualify under the current rule when the recorded scores are available.
    final validStreak = recentMonths.isEmpty
        ? savedStreak
        : recentMonths
            .take(savedStreak)
            .takeWhile((month) => month.healthScore < minimumBudgetScore)
            .length;
    return Employment(
      seekingWork: json['seekingWork'] as bool? ?? false,
      poorMonthStreak: validStreak,
      lastApplicationMonth: json['lastApplicationMonth'] as int? ?? 0,
      reapplyMonths:
          Map<String, int>.from(json['reapplyMonths'] as Map? ?? const {}),
      recentMonths: recentMonths,
    );
  }
}

const earlyDebtSettlementsLabel = 'Early debt settlements';

class TierPromotionOffer {
  const TierPromotionOffer(this.tier, this.career, this.level, this.salary);

  final HouseholdTier tier;
  final CareerPath career;
  final CareerLevel level;
  final double salary;

  String get occupation => career.occupationForLevel(level);

  Map<String, dynamic> toJson() => {
        'tier': tier.name,
        'career': career.name,
        'level': level.name,
        'salary': salary,
      };

  factory TierPromotionOffer.fromJson(Map<String, dynamic> json) =>
      TierPromotionOffer(
        HouseholdTier.values.byName(json['tier'] as String),
        CareerPath.values.byName(json['career'] as String),
        CareerLevel.values.byName(json['level'] as String),
        (json['salary'] as num).toDouble(),
      );
}

/// The closing figures survive even if spending history has not synced yet.
typedef BankruptcySummary = ({double net, double income, List<String> missing});

class PlayerState {
  const PlayerState({
    required this.name,
    this.avatarId = 'malay_male',
    this.partTimeJob, this.sideJob,
    required this.age,
    this.education = const Education(),
    required this.tier,
    this.careerPath = CareerPath.service,
    this.careerLevel = CareerLevel.entry,
    this.tierPromotionOffer,
    this.monthsInRole = 0,
    this.careerProgress = const {},
    this.employment = const Employment(),
    required this.monthlyIncome,
    this.retirementSavings = 0,
    this.insurance = const {},
    required this.bankBalance,
    this.savingsBalance = 0,
    required this.month,
    required this.xp,
    required this.level,
    required this.healthScore,
    this.wellbeing = const HouseholdWellbeing(),
    required this.themeDark,
    this.colorTheme = AppColorTheme.green,
    required this.highScoreStreak,
    required this.lowScoreStreak,
    required this.purchaseSpending,
    this.purchases = const [],
    required this.assets,
    required this.quests,
    this.milestones = const MilestoneProgress(),
    this.viewedCatalogItems = const {},
    this.householdSize = 1,
    this.staysWithFamily = true,
    this.walkableCommute = true,
    this.monthsWithoutShelter = 0,
    this.lastEvent,
    this.bankruptcy,
    this.pendingEffect = FollowUp.none,
    this.loans = const [],
    this.cpiMonth,
    this.cpiFactors = const {},
    this.utilityReceiptLines = const {},
  });

  final String name;
  final String avatarId;
  final PartTimeJob? partTimeJob;
  final PartTimeJob? sideJob;
  PartTimeJob? get activeShifts => sideJob ?? partTimeJob;
  double get mainIncome => monthlyIncome - (sideJob?.monthlyPay ?? 0);
  bool get salaried => !isMinor && !education.needsChoice && !education.fullTimeStudent && !employment.seekingWork && partTimeJob == null;
  int get workloadStress => sideJob != null ? 4 : education.studying && (salaried || partTimeJob != null) ? 2 : 0;
  final int age;
  final Education education;
  final HouseholdTier tier;
  final CareerPath careerPath;
  final CareerLevel careerLevel;
  final TierPromotionOffer? tierPromotionOffer;
  TierPromotionOffer? get availablePromotion {
    final offer = tierPromotionOffer;
    if (offer == null ||
        isMinor ||
        employment.seekingWork ||
        education.fullTimeStudent ||
        education.needsChoice ||
        offer.tier != tier ||
        offer.career != careerPath ||
        offer.level.index < careerLevel.index ||
        offer.salary <= mainIncome) {
      return null;
    }
    return offer;
  }
  final int monthsInRole;
  final Employment employment;
  final Map<String, CareerProgress> careerProgress;
  CareerProgress progressFor(CareerPath path) => careerProgress[path.name] ?? const CareerProgress();
  String get occupation => partTimeJob?.label ?? (education.fullTimeStudent
      ? education.stage(age)
      : isMinor
          ? 'Student (parental allowance)'
          : employment.seekingWork
              ? 'Looking for work'
              : careerPath.occupationForLevel(careerLevel));
  // Gross income is retained for job offers, eligibility and old saves.
  final double monthlyIncome;
  final double retirementSavings;
  final Set<Cover> insurance;
  Payslip get payslip => Payslip.estimate(age: age, gross: monthlyIncome,
      shiftPay: activeShifts?.monthlyPay ?? 0, student: education.fullTimeStudent);
  double get takeHome => payslip.takeHome;
  double takeHomeWithOffer(TierPromotionOffer offer) => copyWith(
      monthlyIncome: offer.salary + (sideJob?.monthlyPay ?? 0)).takeHome;
  final double bankBalance;
  final double savingsBalance;

  // Nominal 2% annually, credited on the closing savings balance in sen.
  double get savingsInterest => ((savingsBalance * 100).round() + 300) ~/ 600 / 100;
  double get availableIncome => money(takeHome + education.refundDue + savingsInterest);
  final int month;
  final int xp;
  final int level;
  // Retains the original field and save key for the Budget Score.
  final int healthScore;
  final HouseholdWellbeing wellbeing;
  final bool themeDark;
  final AppColorTheme colorTheme;
  final int highScoreStreak;
  final int lowScoreStreak;
  final Map<String, double> purchaseSpending;
  final List<PurchaseLine> purchases;
  final List<OwnedAsset> assets;
  final List<Quest> quests;
  final MilestoneProgress milestones;
  final int householdSize;
  final bool staysWithFamily;
  final bool walkableCommute;
  final int monthsWithoutShelter;
  bool get lacksShelter => !isMinor && currentHome == null && !staysWithFamily;
  bool get lacksTransport => !isMinor && !walkableCommute &&
      !assets.any((asset) => asset.type == ProductType.car) &&
      !purchases.any((line) => const {'pass', 'bus_ticket', 'train_fare', 'ride_hailing_trip'}.contains(line.itemId));
  final Set<String> viewedCatalogItems;
  final LifeEvent? lastEvent;
  final BankruptcySummary? bankruptcy;

  // Legacy saves lack a flag. A utility payment can temporarily overdraw
  // cash before payday, so check the balance before this month's purchases.
  bool get isBankrupt => bankruptcy != null ||
      (bankBalance < 0 && money(bankBalance + purchaseTotal) < 0);
  final FollowUp pendingEffect;
  final List<PersonalLoan> loans;
  final String? cpiMonth;
  final Map<String, double> cpiFactors;
  final Map<String, double> utilityReceiptLines;

  double cpiPrice(double base, String? division) => money(base * (cpiFactors[division] ?? 1));

  // Illustrative monthly game costs, based on the current residence.
  // Use the frozen CPI factors rather than legacy fixed receipt amounts so
  // moving home also updates the current month's bill.
  Map<String, double> get utilityLines {
    final home = currentHome;
    if (isMinor || home == null) return const {};
    final (electricity, water, gas) = switch (home.catalogueId) {
      'rental_room' => (45.0, 10.0, 5.0),
      'studio_apartment' => (65.0, 15.0, 10.0),
      'affordable_apartment' || 'flat_home' => (80.0, 20.0, 15.0),
      'kampung_home' => (70.0, 20.0, 20.0),
      'condo_rent' => (120.0, 30.0, 20.0),
      'semi_detached_house' => (160.0, 40.0, 25.0),
      'bungalow' => (250.0, 60.0, 30.0),
      _ => (100.0, 30.0, 20.0),
    };
    return {
      'Electricity': cpiPrice(electricity, '04'),
      'Water': cpiPrice(water, '04'),
      'Cooking gas': cpiPrice(gas, '04'),
    };
  }

  double get utilityTotal => (utilityLines.values.fold(0.0, (a, b) => a + b) * 100).round() / 100;

  double get loanPaymentDue => loans.fold(0.0, (sum, loan) => sum + loan.paymentDue(month));

  double get purchaseTotal => money(purchaseSpending.values.fold<double>(0, (sum, amount) => sum + amount));

  double get earlyDebtSettlements =>
      purchaseSpending[earlyDebtSettlementsLabel] ?? 0;

  Map<String, double> recordSpending(ProductType type, double amount) =>
      recordExpense(type.label, amount);

  Map<String, double> recordExpense(String label, double amount) => {
        ...purchaseSpending,
        label: money((purchaseSpending[label] ?? 0) + amount),
      };

  bool get isMinor => age < 18;
  int get nextLevelXp => level * 500;
  int get playerRank => level >= 8 ? 3 : level >= 4 ? 2 : 1;

  OwnedAsset? get currentHome {
    final homes = assets.where((asset) => asset.type == ProductType.home);
    return homes.isEmpty ? null : homes.last;
  }

  PlayerState copyWith({String? name,
    PartTimeJob? partTimeJob,
    PartTimeJob? sideJob, bool clearSideJob = false, bool clearPartTime = false,
    String? avatarId,
    int? age,
    Education? education,
    HouseholdTier? tier,
    CareerPath? careerPath,
    CareerLevel? careerLevel,
    TierPromotionOffer? tierPromotionOffer,
    bool clearTierPromotion = false,
    int? monthsInRole,
    Map<String, CareerProgress>? careerProgress,
    Employment? employment,
    double? monthlyIncome,
    double? retirementSavings,
    Set<Cover>? insurance,
    double? bankBalance,
    double? savingsBalance,
    int? month,
    int? xp,
    int? level,
    int? healthScore,
    HouseholdWellbeing? wellbeing,
    bool? themeDark,
    AppColorTheme? colorTheme,
    int? highScoreStreak,
    int? lowScoreStreak,
    Map<String, double>? purchaseSpending,
    List<PurchaseLine>? purchases,
    List<OwnedAsset>? assets,
    List<Quest>? quests,
    MilestoneProgress? milestones,
    int? householdSize,
    bool? staysWithFamily,
    bool? walkableCommute,
    int? monthsWithoutShelter,
    Set<String>? viewedCatalogItems,
    LifeEvent? lastEvent,
    BankruptcySummary? bankruptcy,
    FollowUp? pendingEffect,
    List<PersonalLoan>? loans,
    String? cpiMonth,
    Map<String, double>? cpiFactors,
    Map<String, double>? utilityReceiptLines,
  }) =>
      PlayerState(
        name: name ?? this.name,
        sideJob: clearSideJob ? null : sideJob ?? this.sideJob, partTimeJob: clearPartTime ? null : partTimeJob ?? this.partTimeJob,
        avatarId: avatarId ?? this.avatarId,
        age: age ?? this.age,
        education: education ?? this.education,
        tier: tier ?? this.tier,
        careerPath: careerPath ?? this.careerPath,
        careerLevel: careerLevel ?? this.careerLevel,
        tierPromotionOffer: clearTierPromotion
            ? null
            : tierPromotionOffer ?? this.tierPromotionOffer,
        monthsInRole: monthsInRole ?? this.monthsInRole,
        careerProgress: careerProgress ?? this.careerProgress,
        employment: employment ?? this.employment,
        monthlyIncome: monthlyIncome ?? this.monthlyIncome,
        retirementSavings: retirementSavings ?? this.retirementSavings,
        insurance: insurance ?? this.insurance,
        bankBalance: money(bankBalance ?? this.bankBalance),
        savingsBalance: money(savingsBalance ?? this.savingsBalance),
        month: month ?? this.month,
        xp: xp ?? this.xp,
        level: level ?? this.level,
        healthScore: healthScore ?? this.healthScore,
        wellbeing: wellbeing ?? this.wellbeing,
        themeDark: themeDark ?? this.themeDark,
        colorTheme: colorTheme ?? this.colorTheme,
        highScoreStreak: highScoreStreak ?? this.highScoreStreak,
        lowScoreStreak: lowScoreStreak ?? this.lowScoreStreak,
        purchaseSpending: purchaseSpending ?? this.purchaseSpending,
        purchases: purchases ?? this.purchases,
        assets: assets ?? this.assets,
        quests: quests ?? this.quests,
        milestones: milestones ?? this.milestones,
        householdSize: householdSize ?? this.householdSize,
        staysWithFamily: staysWithFamily ?? this.staysWithFamily,
        walkableCommute: walkableCommute ?? this.walkableCommute,
        monthsWithoutShelter: monthsWithoutShelter ?? this.monthsWithoutShelter,
        viewedCatalogItems: viewedCatalogItems ?? this.viewedCatalogItems,
        lastEvent: lastEvent ?? this.lastEvent,
        bankruptcy: bankruptcy ?? this.bankruptcy,
        pendingEffect: pendingEffect ?? this.pendingEffect,
        loans: loans ?? this.loans,
        cpiMonth: cpiMonth ?? this.cpiMonth,
        cpiFactors: cpiFactors ?? this.cpiFactors,
        utilityReceiptLines: utilityReceiptLines ?? this.utilityReceiptLines,
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        if (sideJob != null) 'sideJob': sideJob!.name, if (partTimeJob != null) 'partTimeJob': partTimeJob!.name,
        'avatarId': avatarId,
        'age': age,
        'education': education.toJson(),
        'tier': tier.name,
        'careerPath': careerPath.name,
        'careerLevel': careerLevel.name,
        if (tierPromotionOffer case final offer?) 'tierPromotionOffer': offer.toJson(),
        'monthsInRole': monthsInRole,
        'employment': employment.toJson(),
        'careerProgress': careerProgress.map((key, value) => MapEntry(key, value.toJson())),
        'monthlyIncome': monthlyIncome,
        'retirementSavings': retirementSavings,
        'insurance': [for (final policy in activeCover) policy.name],
        'bankBalance': bankBalance,
        'savingsBalance': savingsBalance,
        if (bankruptcy case final end?)
          'bankruptcy': {'net': end.net, 'income': end.income, 'missing': end.missing},
        'month': month,
        'xp': xp,
        'level': level,
        'healthScore': healthScore,
        'wellbeing': wellbeing.toJson(),
        'themeDark': themeDark,
        'colorTheme': colorTheme.name,
        'highScoreStreak': highScoreStreak,
        'lowScoreStreak': lowScoreStreak,
        'purchaseSpending': purchaseSpending,
        'purchases': purchases.map((purchase) => purchase.toJson()).toList(),
        'assets': assets.map((asset) => asset.toJson()).toList(),
        'milestones': milestones.toJson(),
        'pendingEffect': pendingEffect.name,
        'quests': quests.map((quest) => quest.toJson()).toList(),
        'householdSize': householdSize,
        'staysWithFamily': staysWithFamily,
        'walkableCommute': walkableCommute,
        'monthsWithoutShelter': monthsWithoutShelter,
        'viewedCatalogItems': viewedCatalogItems.toList(),
        'loans': loans.map((loan) => loan.toJson()).toList(),
        'cpiMonth': cpiMonth,
        'cpiFactors': cpiFactors,
        'utilityReceiptLines': utilityReceiptLines,
      };

  factory PlayerState.fromJson(Map<String, dynamic> json) {
    final formerOwner = json['careerPath'] == 'owner';
    return PlayerState(
      sideJob: PartTimeJob.values.where((job) => job.name == json['sideJob']).firstOrNull, partTimeJob: PartTimeJob.values.where((job) => job.name == json['partTimeJob']).firstOrNull,
      avatarId: GameAvatar.resolve(json['avatarId']).id,
      careerPath: formerOwner ? CareerPath.business : CareerPath.fromJson(json['careerPath']),
      careerLevel: json['careerLevel'] is String ? CareerLevel.values.byName(json['careerLevel'] as String) : CareerLevel.values[HouseholdTier.values.byName((json['tier'] as String).toUpperCase()).index],
      tierPromotionOffer: json['tierPromotionOffer'] is Map<String, dynamic>
          ? TierPromotionOffer.fromJson(json['tierPromotionOffer'] as Map<String, dynamic>)
          : null,
      monthsInRole: formerOwner ? 0 : json['monthsInRole'] as int? ?? 0,
      employment: Employment.fromJson({
        ...?json['employment'] as Map<String, dynamic>?,
        if (formerOwner) ...{
          'seekingWork': true,
          'lastApplicationMonth': 0,
          'poorMonthStreak': 0,
        },
      }),
      careerProgress: (json['careerProgress'] as Map<String, dynamic>? ?? const {}).map((key, value) => MapEntry(key, CareerProgress.fromJson(value as Map<String, dynamic>))),
      cpiMonth: json['cpiMonth'] as String?,
      utilityReceiptLines: (json['utilityReceiptLines'] as Map<String, dynamic>? ?? const {}).map((key, value) => MapEntry(key, (value as num).toDouble())),
      cpiFactors: (json['cpiFactors'] as Map<String, dynamic>? ?? const {}).map((key, value) => MapEntry(key, (value as num).toDouble())),
      name: json['name'] as String,
      age: json['age'] as int,
      education: Education.fromJson({
        ...?json['education'] as Map<String, dynamic>?,
        if (formerOwner && (json['education'] as Map?)?['workStudy'] == true) 'paused': true,
      }),
      tier: HouseholdTier.values.byName((json['tier'] as String).toUpperCase()),
      insurance: {
        for (final policy in Cover.values)
          if ((json['insurance'] as List?)?.contains(policy.name) ?? false) policy,
      },
      retirementSavings: (json['retirementSavings'] as num?)?.toDouble() ?? 0,
      monthlyIncome: formerOwner ? 0 : (json['monthlyIncome'] as num).toDouble(),
      bankBalance: money((json['bankBalance'] as num).toDouble()),
      savingsBalance: money((json['savingsBalance'] as num?)?.toDouble() ?? 0),
      bankruptcy: switch (json['bankruptcy']) {
        final Map<String, dynamic> end => (
          net: (end['net'] as num).toDouble(),
          income: (end['income'] as num).toDouble(),
          missing: List<String>.from(end['missing'] as List),
        ),
        _ => null,
      },
      month: json['month'] as int,
      xp: json['xp'] as int,
      level: json['level'] as int,
      healthScore: json['healthScore'] as int,
      wellbeing: HouseholdWellbeing.fromJson(json['wellbeing'] as Map<String, dynamic>?),
      themeDark: json['themeDark'] as bool? ?? false,
      colorTheme: AppColorTheme.fromJson(json['colorTheme']),
      highScoreStreak: json['highScoreStreak'] as int? ?? 0,
      lowScoreStreak: json['lowScoreStreak'] as int? ?? 0,
      purchaseSpending: (json['purchaseSpending'] as Map<String, dynamic>? ?? const {}).map((key, value) => MapEntry(key, (value as num).toDouble())),
      purchases: (json['purchases'] as List<dynamic>? ?? []).map((item) => PurchaseLine.fromJson(item as Map<String, dynamic>)).toList(),
      assets: (json['assets'] as List<dynamic>? ?? [])
          .map((item) => OwnedAsset.fromJson(
                item as Map<String, dynamic>,
                legacyRentPaidThroughMonth: json['month'] as int,
              ))
          .toList(),
      pendingEffect: FollowUp.values.firstWhere((e) => e.name == json['pendingEffect'],
            orElse: () => FollowUp.none),
        milestones: MilestoneProgress.fromJson(json['milestones'] as Map<String,dynamic>?),
      quests: (json['quests'] as List<dynamic>? ?? []).map((item) => Quest.fromJson(item as Map<String, dynamic>)).toList(),
      householdSize: (json['householdSize'] as int? ?? 1).clamp(1, 8),
      staysWithFamily: json['staysWithFamily'] as bool? ?? true,
      walkableCommute: json['walkableCommute'] as bool? ?? true,
      monthsWithoutShelter: json['monthsWithoutShelter'] as int? ?? 0,
      viewedCatalogItems: (json['viewedCatalogItems'] as List<dynamic>? ?? []).cast<String>().toSet(),
      loans: (json['loans'] as List<dynamic>? ?? []).map((item) => PersonalLoan.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }
}
