import 'dart:convert';

import 'models.dart';

/// Prices in the original catalogue are game assumptions for September 2026.
const cpiBaseMonth = '2026-09-01';
const cpiDivisions = [
  '01',
  '03',
  '04',
  '05',
  '06',
  '07',
  '08',
  '09',
  '10',
  '11',
  '13'
];

const cpiDivisionLabels = {
  '01': 'Food & beverages',
  '03': 'Clothing & footwear',
  '04': 'Housing & utilities',
  '05': 'Furnishings & household maintenance',
  '06': 'Health',
  '07': 'Transport',
  '08': 'Information & communication',
  '09': 'Recreation, sport & culture',
  '10': 'Education',
  '11': 'Restaurants & accommodation',
  '13': 'Personal care & miscellaneous services',
};

class CpiData {
  CpiData._(this.months);
  final Map<String, Map<String, double>> months;

  /// Percentage change against the same calendar month one year earlier.
  double? annualInflation(String month, String division) {
    final date = DateTime.parse(month);
    final previous =
        '${date.year - 1}-${date.month.toString().padLeft(2, '0')}-01';
    final current = months[month]?[division];
    final baseline = months[previous]?[division];
    if (current == null || baseline == null) return null;
    return (current / baseline - 1) * 100;
  }

  factory CpiData.fromJson(String source) => CpiData.fromRows(
      (jsonDecode(source) as List).cast<Map<String, dynamic>>());

  factory CpiData.fromRows(List<Map<String, dynamic>> rows) {
    final months = <String, Map<String, double>>{};
    for (final row in rows) {
      final date = row['date'];
      final division = row['division'];
      final index = row['index'];
      if (date is! String ||
          DateTime.tryParse(date) == null ||
          division is! String ||
          !cpiDivisions.contains(division) ||
          index is! num ||
          !index.isFinite ||
          index <= 0) {
        continue;
      }
      final indices = months.putIfAbsent(date, () => {});
      if (indices.containsKey(division)) {
        throw FormatException('Duplicate CPI observation: $date/$division');
      }
      indices[division] = index.toDouble();
    }
    return CpiData._(months);
  }

  /// Merge cloud rows with the bundled base. Incomplete months cannot be selected.
  CpiData withRows(List<Map<String, dynamic>> rows) {
    final incoming = CpiData.fromRows(rows);
    return CpiData._({
      ...months,
      for (final entry in incoming.months.entries)
        entry.key: {...?months[entry.key], ...entry.value},
    });
  }

  String get latestCompleteMonth {
    final dates = months.keys
        .where((date) =>
            date.compareTo(cpiBaseMonth) >= 0 &&
            cpiDivisions.every((code) => months[date]!.containsKey(code)))
        .toList()
      ..sort();
    if (dates.isEmpty) throw const FormatException('No complete CPI month');
    return dates.last;
  }

  PlayerState snapshot(PlayerState player) {
    final month = latestCompleteMonth;
    final base = months[cpiBaseMonth];
    if (base == null || !cpiDivisions.every(base.containsKey)) {
      throw const FormatException('Missing CPI base month');
    }
    // Never move an existing save backwards when an offline bundle is older.
    if (player.cpiMonth != null && player.cpiMonth!.compareTo(month) > 0) {
      return player;
    }
    final factors = {
      for (final code in cpiDivisions)
        code: months[month]![code]! / base[code]!,
    };
    final next = player.copyWith(
        cpiMonth: month, cpiFactors: factors, utilityReceiptLines: const {});
    return next.copyWith(utilityReceiptLines: Map.of(next.utilityLines));
  }
}

ShopItem priceItem(ShopItem item, PlayerState player) => ShopItem(
      id: item.id,
      name: item.name,
      type: item.type,
      price: item.type == ProductType.utilities
          ? player.utilityLines[const {
              'electricity_bill': 'Electricity',
              'water_bill': 'Water',
              'cooking_gas': 'Cooking gas',
            }[item.id]] ?? player.cpiPrice(item.price, item.cpiDivision)
          : player.cpiPrice(item.price, item.cpiDivision),
      monthlyPayment: player.cpiPrice(item.monthlyPayment, item.cpiDivision),
      description: item.description,
      icon: item.icon,
      allowedPlans: item.allowedPlans,
      cpiDivision: item.cpiDivision,
    );
