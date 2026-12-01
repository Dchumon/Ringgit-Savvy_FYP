import 'dart:math';

class PersonalLoanOffer {
  const PersonalLoanOffer({
    required this.id,
    required this.name,
    required this.minimumIncome,
    required this.minimumAmount,
    required this.maximumAmount,
    required this.annualFlatRate,
    required this.maximumYears,
  });

  final String id;
  final String name;
  final double minimumIncome;
  final double minimumAmount;
  final double maximumAmount;
  final double annualFlatRate;
  final int maximumYears;

  double rateFor(double amount) => id == 'maybank'
      ? (amount <= 20000
          ? 8
          : amount <= 50000
              ? 7
              : 6.5)
      : annualFlatRate;

  PersonalLoan quote(double amount, int years, int currentMonth) {
    final principalCents = (amount * 100).round();
    final rate = rateFor(amount);
    final totalCents = (principalCents * (1 + rate / 100 * years)).round();
    return PersonalLoan(
      id: '${id}_${DateTime.now().microsecondsSinceEpoch}',
      offerId: id,
      name: name,
      principalCents: principalCents,
      annualFlatRate: rate,
      termMonths: years * 12,
      remainingMonths: years * 12,
      totalRepaymentCents: totalCents,
      remainingCents: totalCents,
      monthlyPaymentCents: (totalCents / (years * 12)).ceil(),
      firstRepaymentMonth: currentMonth + 1,
    );
  }
}

const personalLoanOffers = [
  PersonalLoanOffer(
    id: 'maybank',
    name: 'Meibank Personal Loan / Financing-i',
    minimumIncome: 3500,
    minimumAmount: 5000,
    maximumAmount: 100000,
    annualFlatRate: 6.5,
    maximumYears: 6,
  ),
  PersonalLoanOffer(
    id: 'cimb',
    name: 'Cemerlang Bank Personal Loan',
    minimumIncome: 2000,
    minimumAmount: 2000,
    maximumAmount: 200000,
    annualFlatRate: 4.38,
    maximumYears: 7,
  ),
  PersonalLoanOffer(
    id: 'hlb',
    name: 'Harmoni Bank Personal Loan / Financing-i',
    minimumIncome: 2000,
    minimumAmount: 5000,
    maximumAmount: 250000,
    annualFlatRate: 6.5,
    maximumYears: 5,
  ),
];

class PersonalLoan {
  const PersonalLoan({
    required this.id,
    required this.offerId,
    required this.name,
    required this.principalCents,
    required this.annualFlatRate,
    required this.termMonths,
    required this.remainingMonths,
    required this.totalRepaymentCents,
    required this.remainingCents,
    required this.monthlyPaymentCents,
    required this.firstRepaymentMonth,
  });

  final String id;
  final String offerId;
  final String name;
  final int principalCents;
  final double annualFlatRate;
  final int termMonths;
  final int remainingMonths;
  final int totalRepaymentCents;
  final int remainingCents;
  final int monthlyPaymentCents;
  final int firstRepaymentMonth;

  bool get active => remainingCents > 0;
  double get principal => principalCents / 100;
  double get totalRepayment => totalRepaymentCents / 100;
  double get remainingBalance => remainingCents / 100;
  double get monthlyPayment => monthlyPaymentCents / 100;
  double get totalInterest => (totalRepaymentCents - principalCents) / 100;

  int _paymentCents(int month) => month < firstRepaymentMonth
      ? 0
      : min(remainingCents, monthlyPaymentCents);

  double paymentDue(int month) => _paymentCents(month) / 100;

  PersonalLoan afterMonth(int month) {
    final payment = _paymentCents(month);
    if (payment == 0) return this;
    return _withBalance(remainingCents - payment, max(0, remainingMonths - 1));
  }

  PersonalLoan settled() => _withBalance(0, 0);

  PersonalLoan _withBalance(int balanceCents, int months) {
    return PersonalLoan(
      id: id,
      offerId: offerId,
      name: name,
      principalCents: principalCents,
      annualFlatRate: annualFlatRate,
      termMonths: termMonths,
      remainingMonths: months,
      totalRepaymentCents: totalRepaymentCents,
      remainingCents: balanceCents,
      monthlyPaymentCents: monthlyPaymentCents,
      firstRepaymentMonth: firstRepaymentMonth,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'offerId': offerId,
        'name': name,
        'principalCents': principalCents,
        'annualFlatRate': annualFlatRate,
        'termMonths': termMonths,
        'remainingMonths': remainingMonths,
        'totalRepaymentCents': totalRepaymentCents,
        'remainingCents': remainingCents,
        'monthlyPaymentCents': monthlyPaymentCents,
        'firstRepaymentMonth': firstRepaymentMonth,
      };

  factory PersonalLoan.fromJson(Map<String, dynamic> json) => PersonalLoan(
        id: json['id'] as String,
        offerId: json['offerId'] as String,
        name: switch (json['offerId']) {
          'maybank' => 'Meibank Personal Loan / Financing-i',
          'cimb' => 'Cemerlang Bank Personal Loan',
          'hlb' => 'Harmoni Bank Personal Loan / Financing-i',
          _ => json['name'] as String,
        },
        principalCents: (json['principalCents'] as num).toInt(),
        annualFlatRate: (json['annualFlatRate'] as num).toDouble(),
        termMonths: (json['termMonths'] as num).toInt(),
        remainingMonths: (json['remainingMonths'] as num).toInt(),
        totalRepaymentCents: (json['totalRepaymentCents'] as num).toInt(),
        remainingCents: (json['remainingCents'] as num).toInt(),
        monthlyPaymentCents: (json['monthlyPaymentCents'] as num).toInt(),
        firstRepaymentMonth: (json['firstRepaymentMonth'] as num).toInt(),
      );
}
