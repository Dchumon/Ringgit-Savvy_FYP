import 'models.dart';

class HouseholdIncomeData {
  HouseholdIncomeData._(this.date, this._incomes);

  final String date;
  final Map<HouseholdTier, List<double>> _incomes;

  int get surveyYear => DateTime.parse(date).year;

  List<double> incomesFor(HouseholdTier tier) => _incomes[tier]!;

  double averageFor(HouseholdTier tier) {
    final incomes = incomesFor(tier);
    final totalCents = incomes.fold<int>(
      0,
      (sum, income) => sum + (income * 100).round(),
    );
    return (totalCents / incomes.length).round() / 100;
  }

  static HouseholdIncomeData? tryFromRows(List<Map<String, dynamic>> rows) {
    if (rows.length != 100) return null;
    final date = rows.first['date'];
    if (date is! String || DateTime.tryParse(date) == null) return null;

    final percentiles = <int, double>{};
    for (final row in rows) {
      final percentile = row['percentile'];
      final income = row['income'];
      if (row['date'] != date ||
          percentile is! int ||
          percentile < 1 ||
          percentile > 100 ||
          percentiles.containsKey(percentile) ||
          income is! num ||
          !income.isFinite ||
          income <= 0) {
        return null;
      }
      percentiles[percentile] = income.toDouble();
    }

    final incomes = {for (final tier in HouseholdTier.values) tier: <double>[]};
    for (var percentile = 1; percentile <= 100; percentile++) {
      final tier = percentile <= 40
          ? HouseholdTier.b40
          : percentile <= 80
              ? HouseholdTier.m40
              : HouseholdTier.t20;
      incomes[tier]!.add(percentiles[percentile]!);
    }
    return HouseholdIncomeData._(date, {
      for (final tier in HouseholdTier.values)
        tier: List<double>.unmodifiable(incomes[tier]!),
    });
  }
}
