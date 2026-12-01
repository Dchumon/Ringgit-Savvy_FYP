import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/loans.dart';
import 'package:rumah_ku_game/src/models.dart';

class QuietLoanEngine extends GameEngine {
  @override
  LifeEvent rollEvent(PlayerState player) => const LifeEvent('Quiet month', 'No unexpected cost.', 0, 'sparkles');
}

void main() {
  final engine = QuietLoanEngine();
  PlayerState household({int age = 30, double income = 4000}) => engine.createPlayer('Test household', age, HouseholdTier.B40).copyWith(monthlyIncome: income, quests: const []);

  for (final offer in personalLoanOffers) {
    test('under-18 players cannot take ${offer.id} loans', () {
      final before = household(age: 17, income: 10000);
      final outcome = engine.takeLoan(before, offer.id, offer.minimumAmount, 2);
      expect(outcome.error, isNotNull);
      expect(outcome.player, same(before));
      expect(outcome.player.loans, isEmpty);
      expect(outcome.player.bankBalance, before.bankBalance);
    });

    test('${offer.id} minimum income is enforced at the boundary', () {
      expect(engine.takeLoan(household(income: offer.minimumIncome - 1), offer.id, offer.minimumAmount, 2).error, isNotNull);
      expect(engine.takeLoan(household(income: offer.minimumIncome), offer.id, offer.minimumAmount, 2).error, isNull);
    });

    test('${offer.id} instalments repay the exact quoted total', () {
      for (var years = 2; years <= offer.maximumYears; years++) {
        var loan = offer.quote(offer.minimumAmount + .01, years, 1);
        final totalCents = loan.totalRepaymentCents;
        var paidCents = 0;
        expect(loan.paymentDue(1), 0);
        for (var month = 2; month <= years * 12 + 1; month++) {
          paidCents += (loan.paymentDue(month) * 100).round();
          loan = loan.afterMonth(month);
        }
        expect(paidCents, totalCents);
        expect(loan.remainingCents, 0);
        expect(loan.remainingMonths, 0);
        expect(loan.paymentDue(200), 0);
        expect(loan.afterMonth(200), same(loan));
      }
    });
  }

  test('adult game eligibility starts at 18 and proceeds are credited once', () {
    final before = household(age: 18);
    final outcome = engine.takeLoan(before, 'cimb', 5000, 2);
    expect(outcome.error, isNull);
    expect(outcome.player.bankBalance, before.bankBalance + 5000);
    expect(outcome.player.monthlyIncome, before.monthlyIncome);
    expect(outcome.player.purchaseTotal, before.purchaseTotal);
    final duplicate = engine.takeLoan(outcome.player, 'maybank', 5000, 2);
    expect(duplicate.error, isNotNull);
    expect(duplicate.player, same(outcome.player));
  });

  test('amount, offer and term validation leaves the household unchanged', () {
    final before = household();
    for (final amount in [
      double.nan,
      double.infinity,
      -100.0,
      1999.0,
      200001.0
    ]) {
      final result = engine.takeLoan(before, 'cimb', amount, 2);
      expect(result.error, isNotNull);
      expect(result.player, same(before));
    }
    for (final years in [
      0,
      1,
      8
    ]) {
      expect(engine.takeLoan(before, 'cimb', 5000, years).error, isNotNull);
    }
    expect(engine.takeLoan(before, 'unknown', 5000, 2).error, isNotNull);
    expect(engine.takeLoan(before, 'maybank', 5000, 7).error, isNotNull);
    expect(engine.takeLoan(before, 'hlb', 5000, 6).error, isNotNull);
  });

  test('early payoff records the remaining debt once and stops instalments', () {
    final borrowed = engine.takeLoan(household(), 'cimb', 5000, 2).player;
    final before = engine.endMonth(engine.endMonth(borrowed).player).player;
    final loan = before.loans.single;
    final short = before.copyWith(bankBalance: loan.remainingBalance - .01);
    expect(engine.settleLoan(short, loan.id).player, same(short));

    final outcome = engine.settleLoan(before, loan.id);
    expect(outcome.error, isNull);
    final settled = PlayerState.fromJson(outcome.player.toJson());
    expect(settled.bankBalance, closeTo(before.bankBalance - loan.remainingBalance, .001));
    expect(settled.loans.single.active, isFalse);
    expect(settled.loans.single.remainingMonths, 0);
    expect(engine.settleLoan(settled, loan.id).player, same(settled));
    final closed = engine.endMonth(settled);
    expect(closed.result.loanPayments, 0);
    expect(closed.player.bankBalance, closeTo(settled.bankBalance + settled.monthlyIncome, .001));
    final history = SpendingMonth.fromResult(settled, closed.result);
    expect(history.expenses[earlyDebtSettlementsLabel], loan.remainingBalance);
    expect(history.balanceChange, closeTo(history.income - history.totalSpent, .001));
  });

  test('Meibank starting rate applies only to the matching amount tier', () {
    final offer = personalLoanOffers.first;
    expect(offer.rateFor(20000), 8);
    expect(offer.rateFor(20001), 7);
    expect(offer.rateFor(50000), 7);
    expect(offer.rateFor(50001), 6.5);
    final quote = offer.quote(10000, 2, 1);
    expect(quote.name, 'Meibank Personal Loan / Financing-i');
    final legacy = quote.toJson()..['name'] = 'Maybank Personal Loan / Financing-i';
    final restored = PersonalLoan.fromJson(legacy);
    expect(restored.name, quote.name);
    expect(restored.offerId, quote.offerId);
    expect(restored.remainingCents, quote.remainingCents);
    expect(quote.totalInterest, 1600);
    expect(quote.totalRepayment, 11600);
    expect(quote.monthlyPayment, 483.34);
  });

  test('repayments start next month and are deducted and recorded once', () {
    final before = household();
    final borrowed = engine.takeLoan(before, 'cimb', 5000, 2).player;
    final first = engine.endMonth(borrowed);
    expect(first.result.loanPayments, 0);
    expect(first.player.loans.single.remainingMonths, 24);

    final due = first.player.loanPaymentDue;
    final next = engine.endMonth(first.player);
    expect(next.result.loanPayments, due);
    expect(next.result.balanceChange, first.player.monthlyIncome - due);
    expect(next.player.bankBalance, closeTo(first.player.bankBalance + first.player.monthlyIncome - due, .001));
    expect(next.player.loans.single.remainingMonths, 23);
    expect(next.player.loans.single.remainingBalance, closeTo(borrowed.loans.single.totalRepayment - due, .001));
    final history = SpendingMonth.fromResult(first.player, next.result);
    expect(history.expenses['Loan repayments'], due);
    expect(history.totalSpent, due);
    expect(history.balanceChange, history.income - history.totalSpent);
    expect(next.result.score, 0);
  });

  test('loan repayments remain separate from purchases and asset payments', () {
    final base = household().copyWith(
      month: 2,
      purchaseSpending: const {
        'Groceries': 130,
        'Healthcare': 85,
        'Utilities': 150
      },
      loans: [
        personalLoanOffers[1].quote(5000, 2, 1)
      ],
      assets: const [
        OwnedAsset(id: 'car', name: 'Car', type: ProductType.car, purchasePrice: 5000, resaleValue: 2000, remainingBalance: 900, monthlyPayment: 100, paymentPlan: PaymentPlan.instalment, icon: 'sedan')
      ],
    );
    final outcome = engine.endMonth(base);
    final history = SpendingMonth.fromResult(base, outcome.result);
    expect(outcome.result.assetPayments, 100);
    expect(history.totalSpent, base.purchaseTotal + 100 + base.loanPaymentDue);
    expect(outcome.result.balanceChange, base.monthlyIncome - history.totalSpent);
    expect(outcome.player.loans.single.remainingMonths, 23);
  });

  test('loans survive saves and older saves still load without loans', () {
    final legacy = household().toJson()..remove('loans');
    expect(PlayerState.fromJson(legacy).loans, isEmpty);
    final borrowed = engine.takeLoan(household(), 'cimb', 5000, 2).player;
    final restored = PlayerState.fromJson(borrowed.toJson());
    expect(restored.bankBalance, borrowed.bankBalance);
    expect(restored.loans.single.toJson(), borrowed.loans.single.toJson());
    final history = SpendingMonth.fromResult(restored, engine.endMonth(restored).result);
    final decoded = SpendingMonth.fromJson({
      'month_number': history.month,
      'income': history.income,
      'health_score': history.score,
      'balance_change': history.balanceChange,
      'event_title': history.eventTitle,
      'actual_expenses': history.expenses,
    });
    expect(decoded.expenses, history.expenses);
  });

  test('a fully repaid loan permits borrowing again', () {
    var player = engine.takeLoan(household(), 'cimb', 5000, 2).player;
    for (var i = 0; i < 25; i++) {
      player = engine.endMonth(player).player.copyWith(monthlyIncome: 4000);
    }
    expect(player.loans.single.active, isFalse);
    expect(engine.takeLoan(player, 'hlb', 5000, 2).error, isNull);
  });
}
