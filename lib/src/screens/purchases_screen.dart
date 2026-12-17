import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/utility_receipt.dart';
import '../widgets/tutorial_pointer.dart';

enum _Order { newest, highest, lowest, name }

class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen(
      {super.key, required this.controller, this.guideRefund = false});

  final GameController controller;
  final bool guideRefund;

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  ProductType? _category;
  _Order _order = _Order.newest;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    return Scaffold(
      appBar: AppBar(
          title: Text(s.monthlyPurchasesTitle,
              maxLines: 2,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold))),
      body: SafeArea(
          child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: ListenableBuilder(
                  listenable: widget.controller,
                  builder: (context, _) {
                    final p = widget.controller.player;
                    if (p == null) return const SizedBox.shrink();
                    final categories =
                        p.purchases.map((line) => line.type).toSet();
                    final category =
                        categories.contains(_category) ? _category : null;
                    final items = p.purchases.reversed
                        .where(
                            (line) => category == null || category == line.type)
                        .toList();
                    switch (_order) {
                      case _Order.newest:
                        break;
                      case _Order.highest:
                        items.sort((a, b) => b.total.compareTo(a.total));
                      case _Order.lowest:
                        items.sort((a, b) => a.total.compareTo(b.total));
                      case _Order.name:
                        items.sort((a, b) => purchaseTitle(context, a)
                            .compareTo(purchaseTitle(context, b)));
                    }
                    final subtotal =
                        items.fold(0.0, (value, line) => value + line.total);
                    final other = money(p.purchaseTotal - subtotal);
                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
                      itemCount: items.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _header(context, subtotal,
                                    category == null ? other : 0),
                                if (items.isNotEmpty)
                                  _controls(context, categories, category)
                                else
                                  Padding(
                                      padding: const EdgeInsets.all(28),
                                      child: Column(children: [
                                        Icon(Icons.receipt_long_outlined,
                                            size: 42,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .outline),
                                        const SizedBox(height: 12),
                                        Text(s.emptyPurchaseList,
                                            textAlign: TextAlign.center),
                                      ])),
                              ]);
                        }
                        final line = items[index - 1];
                        final guided = widget.guideRefund &&
                            line.canRemove &&
                            line.type == ProductType.groceries;
                        return TutorialPointer(
                            key: ObjectKey(line),
                            active: guided,
                            child: _Receipt(
                                line: line,
                                guided: guided,
                                onRefund: () => _remove(context, line)));
                      },
                    );
                  },
                ),
              ))),
    );
  }

  Widget _header(BuildContext context, double subtotal, double other) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final s = appStrings(context);
    return DecoratedBox(
        decoration: BoxDecoration(
            color: c.primaryContainer, borderRadius: BorderRadius.circular(20)),
        child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      children: [
                        Text(s.purchaseSubtotal,
                            style: t.textTheme.titleSmall
                                ?.copyWith(color: c.onPrimaryContainer)),
                        Text(ringgit(subtotal),
                            style: t.textTheme.headlineSmall?.copyWith(
                                color: c.onPrimaryContainer,
                                fontWeight: FontWeight.w900)),
                      ]),
                  if (other > 0) ...[
                    const SizedBox(height: 6),
                    Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        spacing: 10,
                        children: [
                          Text(s.purchaseOutside,
                              style: TextStyle(color: c.onPrimaryContainer)),
                          Text(ringgit(other),
                              style: TextStyle(color: c.onPrimaryContainer)),
                        ]),
                  ],
                ])));
  }

  Widget _controls(BuildContext context, Set<ProductType> categories,
      ProductType? category) {
    final s = appStrings(context);
    final labels = {
      _Order.newest: s.purchaseNewest,
      _Order.highest: s.purchaseHighest,
      _Order.lowest: s.purchaseLowest,
      _Order.name: s.shopSortNameAscending,
    };
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Wrap(spacing: 8, runSpacing: 4, children: [
          PopupMenuButton<String>(
            tooltip: s.purchaseCategories,
            initialValue: category?.name ?? '',
            onSelected: (id) => setState(() =>
                _category = id.isEmpty ? null : ProductType.values.byName(id)),
            itemBuilder: (_) => [
              PopupMenuItem(value: '', child: Text(s.purchaseCategories)),
              for (final type in ProductType.values.where(categories.contains))
                PopupMenuItem(value: type.name, child: AppText(type.label)),
            ],
            child: _MenuLabel(
                icon: Icons.filter_list_rounded,
                text: category == null
                    ? s.purchaseCategories
                    : translate(context, category.label)),
          ),
          PopupMenuButton<_Order>(
            tooltip: s.shopSortBy,
            initialValue: _order,
            onSelected: (order) => setState(() => _order = order),
            itemBuilder: (_) => [
              for (final entry in labels.entries)
                PopupMenuItem(value: entry.key, child: Text(entry.value))
            ],
            child: _MenuLabel(icon: Icons.sort_rounded, text: labels[_order]!),
          ),
        ]));
  }

  Future<void> _remove(BuildContext context, PurchaseLine purchase) async {
    final strings = appStrings(context);
    var quantity = 1;
    final confirmed = await showDialog<int>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          scrollable: true,
          title: Text(purchaseTitle(context, purchase)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.removePurchaseQuantity),
              if (purchase.quantity > 1)
                QuantityStepper(
                  quantity: quantity,
                  onDecrease:
                      quantity > 1 ? () => setState(() => quantity--) : null,
                  onIncrease: quantity < purchase.quantity
                      ? () => setState(() => quantity++)
                      : null,
                ),
              Text(strings
                  .purchaseRefundAmount(ringgit(purchase.unitPaid * quantity))),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(strings.cancel),
            ),
            TutorialPointer(
                active: widget.guideRefund &&
                    purchase.type == ProductType.groceries,
                child: FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, quantity),
                  child: Text(strings.confirmPurchaseRemoval),
                )),
          ],
        ),
      ),
    );
    if (confirmed == null || !context.mounted) return;
    final error = widget.controller.removePurchase(purchase, confirmed);
    if (error != null) {
      showMessage(context, error);
    } else if (_category != null &&
        !widget.controller.player!.purchases
            .any((line) => line.type == _category)) {
      setState(() => _category = null);
    }
  }
}

class _MenuLabel extends StatelessWidget {
  const _MenuLabel({required this.icon, required this.text});
  final IconData icon;
  final String text;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 46),
      decoration: BoxDecoration(
          border: Border.all(color: c.outlineVariant),
          borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 18, color: c.primary),
        const SizedBox(width: 6),
        Flexible(
            child: Text(text, style: Theme.of(context).textTheme.labelLarge)),
        const Icon(Icons.arrow_drop_down_rounded, size: 20),
      ]),
    );
  }
}

class _Receipt extends StatelessWidget {
  const _Receipt(
      {required this.line, required this.guided, required this.onRefund});
  final PurchaseLine line;
  final bool guided;
  final VoidCallback onRefund;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final flight = ReturnFlight.lookup(line.itemId);
    final art = flight == null
        ? ShopItem.imageFor(line.itemId)
        : 'assets/images/street/cabin_${flight.cabin.name}.png';
    final venue = Restaurant.forId(line.itemId);
    final meal = venue != null && line.menuPrice != null
        ? MealPrice(venue, line.menuPrice!)
        : null;
    final payment = switch (line.plan) {
      PaymentPlan.instalment => s.purchaseDeposit,
      PaymentPlan.rent => s.purchaseRent,
      PaymentPlan.full => s.purchaseFull,
      PaymentPlan.once => s.purchaseUnit,
    };
    Widget detail(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child:
            Wrap(alignment: WrapAlignment.spaceBetween, spacing: 10, children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
        ]));
    final summary = Row(children: [
      Container(
          width: 56,
          height: 56,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
              color: line.type.categoryColor.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(14)),
          child: Image.asset(art,
              cacheWidth: 160,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
              errorBuilder: (_, __, ___) => Icon(
                  flight == null
                      ? line.type.categoryIcon
                      : Icons.flight_takeoff_rounded,
                  color: c.primary))),
      const SizedBox(width: 12),
      Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AppText(line.type.label,
            style: t.textTheme.labelMedium?.copyWith(color: c.primary)),
        Text(purchaseTitle(context, line),
            style:
                t.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text(
            line.canRemove
                ? '${line.quantity} × ${ringgit(line.unitPaid)}'
                : payment,
            style: t.textTheme.bodyMedium?.copyWith(color: c.onSurfaceVariant)),
      ])),
    ]);
    return Card(
        margin: const EdgeInsets.only(bottom: 12),
        clipBehavior: Clip.antiAlias,
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            tilePadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            title: guided ? InkWell(onTap: onRefund, child: summary) : summary,
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            children: [
              const Divider(),
              Text(s.purchaseDetails,
                  style: t.textTheme.labelLarge?.copyWith(color: c.primary)),
              detail(s.purchaseQuantityLabel, line.quantity.toString()),
              detail(payment, ringgit(line.unitPaid)),
              if (meal != null) ...[
                Text(meal.venue.title, style: t.textTheme.labelLarge),
                detail(s.dineMenu, ringgit(meal.menuSen * line.quantity / 100)),
                if (meal.serviceSen > 0)
                  detail(s.dineService,
                      ringgit(meal.serviceSen * line.quantity / 100)),
                if (meal.taxSen > 0)
                  detail(s.dineTax, ringgit(meal.taxSen * line.quantity / 100)),
              ],
              detail(s.total, ringgit(line.total)),
            ],
          ),
          Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
              child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 6,
                  children: [
                    Text(ringgit(line.total),
                        style: t.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    if (meal != null)
                      TextButton.icon(
                          onPressed: () =>
                              DiningReceipt.showPaid(context, line),
                          icon:
                              const Icon(Icons.receipt_long_outlined, size: 18),
                          label: Text(s.dineCheck)),
                    if (line.canRemove)
                      TextButton.icon(
                          onPressed: onRefund,
                          icon: const Icon(Icons.undo_rounded, size: 18),
                          label: Text(s.purchaseRefund))
                    else
                      Text(s.assetPurchaseDetails,
                          style: t.textTheme.labelMedium),
                  ])),
        ]));
  }
}
