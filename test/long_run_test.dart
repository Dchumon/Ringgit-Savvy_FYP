import 'dart:convert';
import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';

enum _Style { careful, typical, overspending, frugal, workStudy, jobSearch }

void main() {
  test(
      'rent, dismissal, loan repayments and rehiring survive a decade of saves',
      () {
    final engine = GameEngine(random: Random(71));
    const lease = OwnedAsset(
        id: 'rental_room',
        name: 'Room',
        type: ProductType.home,
        purchasePrice: 0,
        resaleValue: 0,
        remainingBalance: 0,
        monthlyPayment: 450,
        paymentPlan: PaymentPlan.rent,
        icon: 'condo');
    var p = engine.createPlayer('Renter', 31, HouseholdTier.M40).copyWith(
        monthlyIncome: 3600,
        bankBalance: 30000,
        assets: const [lease]).withCover({Cover.medical});
    p = engine.takeLoan(p, 'cimb', 2000, 2).player;
    final owed = p.loans.single.remainingBalance;
    var paid = 0.0;
    for (var i = 0; i < 120; i++) {
      if (p.employment.seekingWork && i >= 6) {
        p = engine
            .applyForJob(p, CareerPath.values[i % CareerPath.values.length],
                correctAnswers: Employment.interviewQuestionCount)
            .player;
      }
      final opening = p.bankBalance;
      final needs = engine.essentialTargetsFor(p);
      final purchases = {
        for (final e in needs.entries)
          if (i >= 4 || e.key == ProductType.utilities) e.key.label: e.value
      };
      p = p.copyWith(
          purchaseSpending: purchases,
          bankBalance:
              opening - purchases.values.fold<double>(0, (a, b) => a + b));
      final month = engine.endMonth(p, resolvedEvent: engine.rollEvent(p));
      final result = month.result;
      expect(result.assetPayments, 450);
      expect(result.actualExpenses['Insurance premiums'], 30);
      paid = money(paid + result.loanPayments);
      expect(month.player.bankBalance, money(opening + result.balanceChange));
      if (i == 3) {
        expect(result.employmentNotice, EmploymentNotice.dismissed);
        expect(month.player.wellbeing.stress,
            greaterThanOrEqualTo(p.wellbeing.stress));
      }
      if (i == 4) expect(p.takeHome, 0);
      if (i == 24) expect(paid, owed);
      p = PlayerState.fromJson(jsonDecode(jsonEncode(month.player.toJson())));
      expect(p.bankBalance, greaterThanOrEqualTo(0));
    }
    expect(p.salaried, isTrue);
    expect(paid, owed);
  });

  test('fractional-sen events, old balances and pressure at break-even', () {
    final engine = GameEngine();
    final player = engine.createPlayer('A', 23, HouseholdTier.B40);
    final p = PlayerState.fromJson(player.toJson()..['bankBalance'] = 100.005);
    expect(p.bankBalance, 100.01);
    final month = engine.endMonth(p,
        resolvedEvent: const LifeEvent('Bill', '', 1.005, 'bill'));
    expect(month.result.event.cost, 1.01);
    expect(month.player.bankBalance, money(p.bankBalance + p.takeHome - 1.01));
    for (final (pay, socso, eis) in [
      (85.0, .40, .17),
      (140.0, .60, .24),
      (140.01, .85, .34),
      (200.01, 1.25, .50)
    ]) {
      final slip = Payslip.estimate(age: 26, gross: pay);
      expect(slip.socso, socso);
      expect(slip.eis, eis);
    }
  });
  test(
      'ten-year household paths reconcile through changes of prices, jobs, study and cover',
      () {
    var total = 0, promotions = 0, claims = 0, recoveries = 0, graduations = 0;
    final catalog = ShopScreenState.catalog;
    ShopItem product(String id) => catalog.firstWhere((i) => i.id == id);
    for (final tier in HouseholdTier.values) {
      for (final style in _Style.values) {
        var completed = 0, months = 0, score = 0, stress = 0, deficits = 0;
        for (var seed = 1; seed <= 3; seed++) {
          final engine = GameEngine(random: Random(1000 * tier.index + seed));
          var p = engine
              .createPlayer('Test', 25 + seed, tier,
                  careerLevel: CareerLevel.values[tier.index])
              .copyWith(householdSize: seed, assets: [
            OwnedAsset.fullyPaid(product('kampung_home')),
            if (seed > 1) OwnedAsset.fullyPaid(product('used_compact_car')),
          ]);
          if (seed != 1) p = p.withCover(Cover.values.toSet());
          if (style == _Style.workStudy) {
            p = engine.startAdultStudy(p.copyWith(education: p.education.copyWith(credential: LifePath.foundation)), LifePath.degree,
                privateInstitution: false,
                requestEpf: false,
                employer: EmployerAid.reimbursement,
                requestLoan: true);
          }
          if (style == _Style.jobSearch) {
            p = p.copyWith(
                monthlyIncome: 0,
                employment: const Employment(seekingWork: true));
          }
          if (style == _Style.typical && seed == 2) {
            p = engine.setPartTime(p, PartTimeJob.cafe);
          }
          for (var m = 0; m < 120; m++) {
            if (p.employment.seekingWork && m >= 2) {
              final job = engine.applyForJob(
                  p, CareerPath.values[m % CareerPath.values.length],
                  correctAnswers: Employment.interviewQuestionCount);
              if (job.hired == true) recoveries++;
              p = job.player;
            }
            if (p.availablePromotion case final offer?) {
              p = engine.respondToPromotion(p, offer, accept: true);
              promotions++;
            }
            final factor = pow(1.03, m / 12).toDouble();
            p = p.copyWith(cpiFactors: {
              for (final code in ['01', '04', '06', '11']) code: factor
            });
            final opening = p.bankBalance;
            final spend = {
              for (final e in engine.essentialTargetsFor(p).entries)
                e.key.label: e.value
            };
            final rate = switch (style) {
              _Style.frugal => 0.0,
              _Style.typical => .55,
              _Style.overspending => 1.12,
              _ => .18
            };
            final meal = product(seed == 1
                ? 'roti_canai'
                : seed == 2
                    ? 'chicken_combo'
                    : 'chicken_chop');
            final mealPrice =
                MealPrice(meal.restaurant!, p.cpiPrice(meal.price, '11'));
            final count = style == _Style.frugal ? 0 : seed;
            final dining = mealPrice.totalSen * count / 100;
            if (count > 0) spend[meal.type.label] = dining;
            final needs = money(spend.values.fold<double>(0, (a, b) => a + b));
            // Optional purchases cannot exceed cash. Recurring bills and events
            // can still bankrupt the household at month-end.
            spend['Other'] =
                money(min(max(0.0, opening - needs), p.takeHome * rate));
            final spent = money(spend.values.fold<double>(0, (a, b) => a + b));
            p = p.copyWith(
                purchaseSpending: spend,
                bankBalance: opening - spent,
                purchases: [
                  if (count > 0)
                    PurchaseLine(
                        itemId: meal.id,
                        name: meal.name,
                        type: meal.type,
                        plan: PaymentPlan.once,
                        unitPaid: mealPrice.totalSen / 100,
                        menuPrice: mealPrice.menuSen / 100,
                        quantity: count),
                ]);
            final forecast = engine.projectedShoppingNet(p);
            final event = engine.rollEvent(p);
            final resolved = event.choices.isEmpty
                ? event
                : event.resolve(style == _Style.frugal
                    ? event.choices.indexOf(event.choices
                        .reduce((a, b) => a.cost <= b.cost ? a : b))
                    : m % event.choices.length);
            final closed = engine.endMonth(p, resolvedEvent: resolved);
            final r = closed.result;
            final history = SpendingMonth.fromResult(p, r);
            final next = closed.player;
            expect(next.bankBalance, money(opening + r.balanceChange));
            expect(r.balanceChange, money(forecast - r.event.cost));
            expect(r.balanceChange, money(history.income - history.totalSpent));
            expect(next.retirementSavings,
                money(p.retirementSavings + p.payslip.retirementCredit));
            expect(next.quests.map((q) => q.id).toSet(), hasLength(5));
            for (final value in [
              r.score,
              next.wellbeing.health,
              next.wellbeing.stress,
              next.wellbeing.joy
            ]) {
              expect(value, inInclusiveRange(0, 100));
            }
            if (r.event.covered > 0) claims++;
            if (r.graduated) graduations++;
            if (r.balanceChange < 0) deficits++;
            score += r.score;
            stress += next.wellbeing.stress;
            months++;
            total++;
            p = PlayerState.fromJson(jsonDecode(jsonEncode(next.toJson())));
            expect(p.bankBalance, next.bankBalance);
            expect(p.activeCover, next.activeCover);
            if (p.bankBalance < 0) break;
            if (m == 119) completed++;
          }
        }
        // ignore: avoid_print
        print(
            'RUN ${tier.name} ${style.name} completed=$completed/3 months=$months deficits=$deficits score=${(score / months).toStringAsFixed(1)} stress=${(stress / months).toStringAsFixed(1)}');
        if (style == _Style.careful) expect(completed, 3);
        if (style == _Style.overspending) expect(deficits, greaterThan(0));
      }
    }
    // ignore: avoid_print
    print(
        'TOTAL months=$total promotions=$promotions recoveries=$recoveries claims=$claims graduations=$graduations');
    for (final count in [promotions, recoveries, claims, graduations]) {
      expect(count, greaterThan(0));
    }
  });
}
