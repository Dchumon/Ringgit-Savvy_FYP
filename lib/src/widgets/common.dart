import '../localization.dart';
import 'package:flutter/material.dart';

import '../models.dart';

extension ProductTypeAppearance on ProductType {
  IconData get categoryIcon => switch (this) {
        ProductType.tech => Icons.devices_rounded,
        ProductType.fashion => Icons.checkroom_rounded,
        ProductType.beauty => Icons.spa_rounded,
        ProductType.food => Icons.restaurant_rounded,
        ProductType.subscription => Icons.subscriptions_rounded,
        ProductType.delivery => Icons.delivery_dining_rounded,
        ProductType.entertainment => Icons.confirmation_number_rounded,
        ProductType.service => Icons.home_repair_service_rounded,
        ProductType.home => Icons.home_rounded,
        ProductType.car => Icons.directions_car_rounded,
        ProductType.groceries => Icons.shopping_basket_rounded,
        ProductType.transport => Icons.commute_rounded,
        ProductType.healthcare => Icons.health_and_safety_rounded,
        ProductType.utilities => Icons.bolt_rounded,
      };

  Color get categoryColor => switch (this) {
        ProductType.tech => const Color(0xFF3F51B5),
        ProductType.fashion => const Color(0xFFAD387C),
        ProductType.beauty => const Color(0xFF8E44AD),
        ProductType.food => const Color(0xFFD16B13),
        ProductType.subscription => const Color(0xFF6D55B5),
        ProductType.delivery => const Color(0xFFBE4D32),
        ProductType.entertainment => const Color(0xFFAD493E),
        ProductType.service => const Color(0xFF537078),
        ProductType.home => const Color(0xFF8B633B),
        ProductType.car => const Color(0xFF42677D),
        ProductType.groceries => const Color(0xFF2B7C47),
        ProductType.transport => const Color(0xFF007D82),
        ProductType.healthcare => const Color(0xFFB13E63),
        ProductType.utilities => const Color(0xFF996A00),
      };
}

String ringgit(num value) {
  final negative = value < 0;
  final fixed = value.abs().toStringAsFixed(2);
  final parts = fixed.split('.');
  final chars = parts.first.split('').reversed.toList();
  final groups = <String>[];
  for (var i = 0; i < chars.length; i += 3) {
    groups.add(chars.skip(i).take(3).toList().reversed.join());
  }
  return '${negative ? '-' : ''}RM ${groups.reversed.join(',')}.${parts.last}';
}

IconData assetIcon(String key) => switch (key) {
      'kampung' => Icons.cottage_rounded,
      'flat' => Icons.apartment_rounded,
      'terrace' => Icons.holiday_village_rounded,
      'condo' => Icons.location_city_rounded,
      'bungalow' => Icons.villa_rounded,
      'compact_car' => Icons.directions_car_filled_rounded,
      'sedan' => Icons.time_to_leave_rounded,
      'ev' => Icons.electric_car_rounded,
      _ => Icons.inventory_2_rounded,
    };

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.subtitle, this.trailing});
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(title,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w900)),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    AppText(subtitle!,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant)),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      );
}

class MetricTile extends StatelessWidget {
  const MetricTile(
      {super.key,
      required this.label,
      required this.value,
      required this.icon,
      this.accent,
      this.help});
  final String label;
  final String value;
  final IconData icon;
  final Color? accent;
  final Widget? help;

  @override
  Widget build(BuildContext context) {
    final color = accent ?? Theme.of(context).colorScheme.secondary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              if (help != null) help!,
            ]),
            const Spacer(),
            AppText(value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 3),
            AppText(label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
        content: AppText(message), behavior: SnackBarBehavior.floating));
}

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    this.onDecrease,
    this.onIncrease,
  });

  final int quantity;
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: appStrings(context).decreasePurchaseQuantity,
            onPressed: onDecrease,
            icon: const Icon(Icons.remove_rounded),
          ),
          Text(quantity.toString()),
          IconButton(
            tooltip: appStrings(context).increasePurchaseQuantity,
            onPressed: onIncrease,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      );
}
