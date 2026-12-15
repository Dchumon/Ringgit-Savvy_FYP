import 'package:flutter/material.dart';

import '../localization.dart';
import '../models.dart';
import 'common.dart';
import 'shop_street.dart';
import 'shopping_impact.dart';

/// Only compare options for the same purchase decision. Keep rent separate
/// from a home's purchase price and compare rice in equal-size bags.
const _groups = [
  {'value_rice', 'rice', 'premium_rice'},
  {
    'snack_pack',
    'lunch_ingredients',
    'nasi_lemak',
    'sandwiches',
    'chicken_rice',
    'roti_canai',
    'mee_goreng',
    'chicken_combo',
    'chicken_burger',
    'chicken_wrap',
    'nasi_kerabu',
    'chicken_chop',
    'fish_chips',
    'grilled_salmon',
    'mushroom_pasta',
    'casual_dining_set'
  },
  {'basket', 'bulk'},
  {'kuih', 'fruit_cup', 'viral_dessert_cup', 'lava_cake', 'fries'},
  {'milk', 'specialty_coffee', 'bubble_tea', 'teh_tarik', 'lemon_tea', 'soda'},
  {'tofu', 'chicken', 'eggs'},
  {'frozen_meal', 'instant_noodles', 'rolled_oats'},
  {'delivered_breakfast', 'delivered_meal', 'vegetarian_lunch', 'dinner_set'},
  {'school_backpack', 'used_backpack'},
  {'laptop_repair', 'used_laptop'},
  {'shoe_repair', 'school_shoes', 'everyday_sneakers'},
  {'bus_ticket', 'train_fare', 'ride_hailing_trip'},
  {
    'museum_entry',
    'bowling_session',
    'cinema_ticket',
    'concert_ticket',
    'karaoke',
    'roller_skating',
    'fitness_class'
  },
  {'novel', 'comic_book', 'digital_book_pass'},
  {'music_streaming_pass', 'video_streaming_pass', 'gaming_pass'},
  {'phone_case', 'custom_phone_accessory'},
  {'lip_balm', 'tinted_lip_gloss'},
  {'language_learning', 'learning_platform', 'tuition_session'},
];

double shelfPrice(ShopItem item) =>
    item.price == 0 ? item.monthlyPayment : item.checkoutPrice;

List<ShopItem> comparisonOptions(ShopItem original, List<ShopItem> catalog,
    ShopItem Function(ShopItem) price) {
  final group = _groups.where((g) => g.contains(original.id)).firstOrNull;
  final asset =
      original.type == ProductType.car || original.type == ProductType.home;
  if (group == null && !asset) return const [];
  final options = catalog
      .where((item) =>
          item.id != original.id &&
          (asset
              ? item.type == original.type &&
                  (item.price == 0) == (original.price == 0)
              : group!.contains(item.id)))
      .toList();
  options.sort((a, b) => shelfPrice(price(a)).compareTo(shelfPrice(price(b))));
  return options;
}

class ShopProductCard extends StatelessWidget {
  const ShopProductCard(
      {super.key,
      required this.item,
      required this.image,
      required this.pack,
      required this.count,
      required this.lowest,
      required this.onOpen,
      required this.onAdd,
      required this.onCompare});
  final ShopItem item;
  final Widget image;
  final String pack;
  final int count;
  final bool lowest;
  final VoidCallback onOpen, onAdd;
  final VoidCallback? onCompare;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final s = appStrings(context);
    final active = count > 0;
    return AnimatedContainer(
        duration: shopMotion(context, 210),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
                width: 1.5,
                color: active ? colors.primary : colors.outlineVariant)),
        child: Material(
            color: Colors.transparent,
            child: InkWell(
                onTap: onOpen,
                child: Padding(
                    padding: const EdgeInsets.all(9),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: Stack(fit: StackFit.expand, children: [
                            DecoratedBox(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: item.restaurant == null
                                        ? colors.surfaceContainerLow
                                        : const Color(0xfffce9d4)),
                                child: image),
                            if (lowest)
                              Align(
                                  alignment: Alignment.topLeft,
                                  child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: DecoratedBox(
                                          decoration: BoxDecoration(
                                              color: const Color(0xffcff5d9),
                                              borderRadius:
                                                  BorderRadius.circular(9)),
                                          child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 7,
                                                      vertical: 4),
                                              child: Text(s.shelfLowest,
                                                  style: theme
                                                      .textTheme.labelSmall
                                                      ?.copyWith(
                                                          color: const Color(
                                                              0xff155039),
                                                          fontWeight: FontWeight
                                                              .w800)))))),
                          ])),
                          const SizedBox(height: 7),
                          Text(translate(context, item.name),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.w800)),
                          Text(pack,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall
                                  ?.copyWith(color: colors.onSurfaceVariant)),
                          FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                  item.price == 0
                                      ? s.mo(ringgit(item.monthlyPayment))
                                      : ringgit(item.checkoutPrice),
                                  style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      color: colors.primary))),
                          if (item.benefit != noChange)
                            MeterChanges(item.benefit, compact: true)
                          else
                            SizedBox(
                                height:
                                    MediaQuery.textScalerOf(context).scale(19)),
                          const SizedBox(height: 4),
                          Row(children: [
                            if (onCompare != null) ...[
                              Expanded(
                                  flex: 1,
                                  child: TextButton(
                                      key: ValueKey('compare-${item.id}'),
                                      style: TextButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 2)),
                                      onPressed: onCompare,
                                      child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          child: Text(s.shelfCompare)))),
                              const SizedBox(width: 3),
                            ],
                            Expanded(
                                child: item.canAddToBasket
                                    ? Semantics(
                                        liveRegion: true,
                                        label: active
                                            ? s.shelfAdded(
                                                translate(context, item.name))
                                            : null,
                                        child: FilledButton.tonal(
                                            key: ValueKey('add-${item.id}'),
                                            style: FilledButton.styleFrom(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 4),
                                                backgroundColor: active
                                                    ? colors.primary
                                                    : colors.primaryContainer,
                                                foregroundColor: active
                                                    ? colors.onPrimary
                                                    : colors
                                                        .onPrimaryContainer),
                                            onPressed: onAdd,
                                            child: Tooltip(
                                                message: s.townAdd,
                                                child: AnimatedSwitcher(
                                                    duration: shopMotion(
                                                        context, 210),
                                                    transitionBuilder: (child,
                                                            animation) =>
                                                        ScaleTransition(
                                                            scale: animation,
                                                            child: child),
                                                    child: FittedBox(
                                                        key: ValueKey(count),
                                                        fit: BoxFit.scaleDown,
                                                        child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize.min,
                                                            children: [
                                                              Icon(
                                                                  active
                                                                      ? Icons
                                                                          .shopping_cart_rounded
                                                                      : Icons
                                                                          .add_shopping_cart_rounded,
                                                                  size: 19),
                                                              if (active)
                                                                Text(
                                                                    '  ×$count'),
                                                            ]))))))
                                    : TextButton(onPressed: onOpen, style: TextButton.styleFrom(padding: EdgeInsets.zero), child: FittedBox(fit: BoxFit.scaleDown, child: Text(s.shelfDetails)))),
                          ])
                        ])))));
  }
}
