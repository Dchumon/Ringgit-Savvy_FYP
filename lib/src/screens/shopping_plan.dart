import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';

enum ShoppingSituation {
  pantry(['rice', 'eggs', 'basket']),
  outing(['museum_entry', 'bowling_session', 'cinema_ticket']),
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
