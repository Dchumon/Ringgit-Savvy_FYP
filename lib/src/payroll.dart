import 'dart:math' as math;

/// Educational monthly estimate for a resident Malaysian worker. Gross job
/// offers stay unchanged. No year-to-date filing, bonus or family adjustments.
class Payslip {
  const Payslip._(this.salary, this.shifts, this.allowance, this.epf,
      this.employerEpf, this.socso, this.eis, this.annualChargeable, this.tax);

  final double salary, shifts, allowance, epf, employerEpf, socso, eis;
  final double annualChargeable, tax;
  double get wages => _money(salary + shifts);
  double get gross => _money(wages + allowance);
  double get deductions => _money(epf + socso + eis + tax);
  double get takeHome => _money(gross - deductions);

  // Keep the game's existing 3% education allocation inside total savings.
  double get educationCredit =>
      _money(math.min(wages * .03, epf + employerEpf));
  double get retirementCredit => _money(epf + employerEpf - educationCredit);

  static double _money(double n) => (n * 100).round() / 100;

  factory Payslip.estimate(
      {required int age,
      required double gross,
      double shiftPay = 0,
      bool student = false}) {
    final shifts = age < 18 ? 0.0 : math.min(gross, shiftPay);
    final allowance = age < 18 || student ? gross - shifts : 0.0;
    final salary = _money(gross - allowance - shifts);
    double epf = 0, employer = 0, socso = 0, eis = 0;
    // Separate employers use their own wage bands. Combine earnings only
    // for the income tax estimate. Values below are in ringgit.
    for (final pay in [salary, shifts]) {
      if (pay <= 0) continue;
      if (age >= 60) {
        employer += (pay * .04).ceil();
        continue;
      }
      final step = pay <= 5000 ? 20 : 100;
      final basis = pay > 20000 ? pay : (pay / step).ceil() * step;
      if (pay > 10) {
        epf += (basis * 11 / 100).ceil();
        employer += (basis * (pay <= 5000 ? 13 : 12) / 100).ceil();
      }
      final insured = switch (pay) {
        <= 30 => 20,
        <= 50 => 40,
        <= 70 => 60,
        <= 100 => 85,
        <= 140 => 120,
        <= 200 => 170,
        _ => math.min(6000, (pay / 100).ceil() * 100) - 50,
      };
      socso += pay > 70 && pay <= 100 ? .40 : insured * .005;
      eis += insured * .002;
    }
    socso = _money(socso);
    eis = _money(eis);
    final annual = math
        .max(
            0.0,
            (salary + shifts) * 12 -
                9000 -
                math.min(4000.0, epf * 12) -
                math.min(350.0, (socso + eis) * 12))
        .floorToDouble();
    return Payslip._(salary, shifts, _money(allowance), epf, employer, socso,
        eis, annual, _money(annualTax(annual) / 12));
  }

  /// HASiL resident brackets for YA 2025, with the individual rebate.
  static double annualTax(double chargeable) {
    var amount = 0.0;
    var lower = 0.0;
    for (final (upper, rate) in const [
      (5000.0, 0),
      (20000.0, 1),
      (35000.0, 3),
      (50000.0, 6),
      (70000.0, 11),
      (100000.0, 19),
      (400000.0, 25),
      (600000.0, 26),
      (2000000.0, 28),
      (double.infinity, 30),
    ]) {
      if (chargeable <= lower) break;
      amount += (math.min(chargeable, upper) - lower) * rate / 100;
      lower = upper;
    }
    return _money(math.max(0.0, amount - (chargeable <= 35000 ? 400 : 0)));
  }
}
