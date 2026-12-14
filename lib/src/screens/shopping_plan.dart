import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';

enum ShoppingSituation {
  pantry(['rice', 'eggs', 'basket']),
  outing([
    'museum_entry',
    'bowling_session',
    'cinema_ticket',
    'karaoke',
    'roller_skating'
  ]),
  commute(['bus_ticket', 'train_fare', 'ride_hailing_trip']),
  school(['school_stationery', 'school_shoes', 'school_backpack']),
  lunch(['snack_pack', 'lunch_ingredients', 'nasi_lemak']);

  const ShoppingSituation(this.itemIds);
  final List<String> itemIds;

  static ShoppingSituation forMonth(PlayerState player) {
    final cycle =
        player.isMinor ? [school, lunch, outing] : [pantry, outing, commute];
    return cycle[(player.month - 1) % cycle.length];
  }

  String title(AppLocalizations strings) => switch (this) {
        pantry => strings.shopPantryTitle,
        outing => strings.shopOutingTitle,
        commute => strings.shopCommuteTitle,
        school => strings.shopSchoolTitle,
        lunch => strings.shopLunchTitle,
      };

  String prompt(AppLocalizations strings) => switch (this) {
        pantry => strings.shopPantryPrompt,
        outing => strings.shopOutingPrompt,
        commute => strings.shopCommutePrompt,
        school => strings.shopSchoolPrompt,
        lunch => strings.shopLunchPrompt,
      };
}

class ShoppingNeeds extends StatelessWidget {
  const ShoppingNeeds({super.key, required this.gaps, this.showChips = false});

  final Map<ProductType, double> gaps;
  final bool showChips;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    if (gaps.isEmpty) return Text(strings.shopNeedsCoveredByFamily);
    return Wrap(
      spacing: 12,
      runSpacing: 4,
      children: [
        for (final entry in gaps.entries)
          if (showChips)
            Chip(
              avatar: Icon(
                  entry.value == 0
                      ? Icons.check_circle_outline
                      : Icons.adjust_rounded,
                  size: 17),
              label: Text(entry.value == 0
                  ? strings.shopNeedCovered(translate(context, entry.key.label))
                  : strings.shopNeedRemaining(
                      translate(context, entry.key.label),
                      ringgit(entry.value))),
              backgroundColor: entry.value == 0
                  ? Theme.of(context).colorScheme.secondaryContainer
                  : Theme.of(context).colorScheme.surfaceContainerHigh,
              side: BorderSide.none,
            )
          else
            Text(
              entry.value == 0
                  ? strings.shopNeedCovered(translate(context, entry.key.label))
                  : strings.shopNeedRemaining(
                      translate(context, entry.key.label),
                      ringgit(entry.value)),
              style: Theme.of(context).textTheme.bodySmall,
            ),
      ],
    );
  }
}

class CheckoutForecast extends StatelessWidget {
  const CheckoutForecast(
      {super.key, required this.cash, required this.net, required this.goal});
  final double cash, net;
  final double? goal;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final warning = net < -.005;
    Widget line(IconData icon, String label, {bool negative = false}) =>
        Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Icon(icon,
                  size: 19, color: negative ? colors.error : colors.primary),
              const SizedBox(width: 9),
              Expanded(
                  child: Text(label,
                      style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: negative ? colors.error : colors.onSurface))),
            ]));
    return DecoratedBox(
        decoration: BoxDecoration(
            color: colors.primaryContainer.withValues(alpha: .32),
            borderRadius: BorderRadius.circular(18)),
        child: Padding(
            padding: const EdgeInsets.all(16),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(s.shopCheckoutPreview,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w900)),
              line(Icons.account_balance_wallet_outlined,
                  s.shopCashAfterBasket(ringgit(cash)),
                  negative: cash < 0),
              line(Icons.calendar_month_rounded, s.shopNetPreview(ringgit(net)),
                  negative: warning),
              if (goal case final amount?) ...[
                line(
                    Icons.savings_outlined, s.shopSavingsGoal(ringgit(amount))),
                if (amount > 0)
                  Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: LinearProgressIndicator(
                          value: (net / amount).clamp(0.0, 1.0),
                          color: warning ? colors.error : colors.primary,
                          backgroundColor: colors.surface,
                          borderRadius: BorderRadius.circular(5),
                          minHeight: 6)),
              ],
              const SizedBox(height: 6),
              if (warning)
                Text(s.shopSavingsWarning,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: colors.error)),
              Text(s.shopForecastNote, style: theme.textTheme.bodySmall)
            ])));
  }
}
