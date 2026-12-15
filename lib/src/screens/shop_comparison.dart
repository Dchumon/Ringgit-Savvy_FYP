part of 'shop_screen.dart';

extension _CompareProducts on ShopScreenState {
  Future<void> _compare(ShopItem original, List<ShopItem> alternatives) async {
    final controller = widget.controller;
    final player = controller.player!;
    var other = alternatives.first;
    final baseline = shoppingBenefits(player.keptItems.followedBy(_basketIds));
    // This is a deliberate view of both products, just like opening the two
    // detail sheets. Existing quest tracking handles duplicates and XP.
    controller.recordCatalogView(original);
    controller.recordCatalogView(other);
    final picked = await showModalBottomSheet<ShopItem>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        constraints: BoxConstraints(
            maxWidth: 620, maxHeight: MediaQuery.sizeOf(context).height * .91),
        builder: (context) => StatefulBuilder(builder: (context, refresh) {
              final s = appStrings(context);
              final theme = Theme.of(context);
              final colors = theme.colorScheme;
              final first = controller.pricedItem(original);
              final second = controller.pricedItem(other);
              final diff = shelfPrice(first) - shelfPrice(second);
              final cheap = diff > 0 ? second : first;
              final rice = Quest.comparisonItems(false).contains(original.id);
              Widget option(ShopItem base, ShopItem item) {
                final total = shoppingBenefits(player.keptItems
                    .followedBy(_basketIds)
                    .followedBy([item.id]));
                final extra = (
                  health: total.health - baseline.health,
                  stress: total.stress - baseline.stress,
                  joy: total.joy - baseline.joy
                );
                final net = controller.engine.projectedShoppingNet(player,
                    basketTotal: _basketTotal + item.checkoutPrice,
                    basketIds: [..._basketIds, item.id]);
                final best = diff.abs() > .005 && cheap.id == item.id;
                return DecoratedBox(
                    decoration: BoxDecoration(
                        color: best
                            ? colors.primaryContainer.withValues(alpha: .38)
                            : colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color:
                                best ? colors.primary : colors.outlineVariant)),
                    child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 100, child: _itemImage(item)),
                              const SizedBox(height: 8),
                              AppText(item.name,
                                  style: theme.textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w900)),
                              Text(_packLabel(context, item),
                                  style: theme.textTheme.bodySmall),
                              FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(ringgit(shelfPrice(item)),
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold))),
                              if (rice)
                                Text('${ringgit(item.price / 5)} / kg',
                                    style: theme.textTheme.bodySmall),
                              if (item.canAddToBasket) ...[
                                const Divider(),
                                Text(s.shelfWellbeing,
                                    style: theme.textTheme.labelSmall),
                                const SizedBox(height: 4),
                                if (extra == noChange)
                                  Text(s.shelfNoChange,
                                      style: theme.textTheme.bodySmall)
                                else
                                  MeterChanges(extra),
                                const SizedBox(height: 8),
                                Text(s.shelfNet,
                                    style: theme.textTheme.labelSmall),
                                FittedBox(
                                    fit: BoxFit.scaleDown,
                                    child: Text(ringgit(net),
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.w800,
                                                color: net < 0
                                                    ? colors.error
                                                    : colors.primary))),
                              ] else if (item.monthlyPayment > 0 &&
                                  item.price > 0)
                                Text(s.mo(ringgit(item.monthlyPayment)),
                                    style: theme.textTheme.bodySmall),
                              const SizedBox(height: 10),
                              SizedBox(
                                  width: double.infinity,
                                  child: FilledButton.tonal(
                                      key: ValueKey('pick-${item.id}'),
                                      style: FilledButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 9, horizontal: 5)),
                                      onPressed: () =>
                                          Navigator.pop(context, base),
                                      child: Text(
                                          item.canAddToBasket
                                              ? s.townAdd
                                              : s.shelfDetails,
                                          textAlign: TextAlign.center))),
                            ])));
              }

              return SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(children: [
                              Expanded(
                                  child: Text(s.shelfVersus,
                                      style: theme.textTheme.titleLarge)),
                              IconButton(
                                  tooltip: MaterialLocalizations.of(context)
                                      .closeButtonTooltip,
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.close_rounded))
                            ]),
                            if (alternatives.length > 1)
                              InputDecorator(
                                  decoration: InputDecoration(
                                      labelText: s.shelfOther, isDense: true),
                                  child: DropdownButtonHideUnderline(
                                      child: DropdownButton<ShopItem>(
                                          value: other,
                                          isExpanded: true,
                                          isDense: true,
                                          items: [
                                            for (final candidate
                                                in alternatives)
                                              DropdownMenuItem(
                                                  value: candidate,
                                                  child: AppText(candidate.name,
                                                      maxLines: 1,
                                                      overflow: TextOverflow
                                                          .ellipsis))
                                          ],
                                          onChanged: (value) {
                                            if (value == null) return;
                                            controller.recordCatalogView(value);
                                            refresh(() => other = value);
                                          }))),
                            const SizedBox(height: 12),
                            Text(
                                diff.abs() < .005
                                    ? s.shelfSame
                                    : s.shelfLess(
                                        translate(context, cheap.name),
                                        ringgit(diff.abs())),
                                style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: colors.primary)),
                            if (rice)
                              Text(s.shelfRice,
                                  style: theme.textTheme.bodySmall),
                            const SizedBox(height: 12),
                            LayoutBuilder(builder: (_, c) {
                              final a = option(original, first),
                                  b = option(other, second);
                              if (c.maxWidth <
                                  260 *
                                      MediaQuery.textScalerOf(context)
                                          .scale(12) /
                                      12) {
                                return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      a,
                                      const SizedBox(height: 10),
                                      b
                                    ]);
                              }
                              return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(child: a),
                                    const SizedBox(width: 10),
                                    Expanded(child: b)
                                  ]);
                            }),
                            if (original.canAddToBasket) ...[
                              const SizedBox(height: 10),
                              Text(s.townLimit,
                                  style: theme.textTheme.bodySmall)
                            ]
                          ])));
            }));
    if (picked == null || !mounted) return;
    if (picked.canAddToBasket) {
      _addToBasket(picked, 1);
    } else {
      await _openItem(picked);
    }
  }
}
