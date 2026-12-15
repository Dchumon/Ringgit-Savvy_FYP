part of 'utility_receipt.dart';

typedef MealLine = ({String name, MealPrice price, int quantity});

class DiningReceipt extends StatelessWidget {
  const DiningReceipt({super.key, required this.lines});
  final List<MealLine> lines;

  static Future<void> showPaid(BuildContext context, PurchaseLine purchase) {
    final meal = (
      name: purchase.name,
      quantity: purchase.quantity,
      price: MealPrice(Restaurant.forId(purchase.itemId)!, purchase.menuPrice!)
    );
    return showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        useSafeArea: true,
        constraints: const BoxConstraints(maxWidth: 480),
        builder: (context) => SafeArea(
            child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Column(children: [
                  const Align(
                      alignment: Alignment.centerRight, child: CloseButton()),
                  DiningReceipt(lines: [meal]),
                ]))));
  }

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    Widget row(String label, int cents, {bool total = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Expanded(
              flex: 3,
              child: Text(label,
                  style: TextStyle(
                      fontWeight: total ? FontWeight.w900 : FontWeight.w500))),
          const SizedBox(width: 8),
          Expanded(
              flex: 2,
              child: Align(
                  alignment: Alignment.centerRight,
                  child: _DotPrint(ringgit(cents / 100),
                      height: total ? 16 : 13))),
        ]));
    Widget ticket(Restaurant restaurant, List<MealLine> orders) {
      int sum(int Function(MealPrice) amount) =>
          orders.fold(0, (n, o) => n + o.quantity * amount(o.price));
      return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: PhysicalShape(
              clipper: const _PaperEdge(),
              color: const Color(0xfffffcf1),
              elevation: 3,
              shadowColor: Colors.black38,
              child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 22, 14, 22),
                  child: DefaultTextStyle(
                      style: theme.textTheme.bodyMedium!
                          .copyWith(color: UtilityReceipt.ink, fontSize: 13),
                      child: Column(children: [
                        Text(restaurant.title.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.1,
                                fontSize: 16)),
                        const _Rule(),
                        for (final order in orders)
                          row('${order.quantity} × ${translate(context, order.name)}',
                              order.price.menuSen * order.quantity),
                        if (orders.length > 1)
                          row(s.dineMenu, sum((p) => p.menuSen)),
                        if (restaurant.serviceRate > 0)
                          row(s.dineService, sum((p) => p.serviceSen)),
                        if (restaurant.taxRate > 0)
                          row(s.dineTax, sum((p) => p.taxSen))
                        else
                          Text(s.dineNone, textAlign: TextAlign.center),
                        const _Rule(),
                        row(s.dineFinal, sum((p) => p.totalSen), total: true),
                      ])))));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final venue in Restaurant.values)
        if (lines.any((line) => line.price.venue == venue))
          ticket(
              venue, lines.where((line) => line.price.venue == venue).toList()),
      if (lines.any((line) => line.price.venue.taxRate > 0))
        Row(children: [
          Expanded(
              child: Text(
                  lines.any((line) => line.price.venue == Restaurant.seri)
                      ? s.dineRates
                      : s.expressRates,
                  style: theme.textTheme.bodySmall)),
          const GlossaryInfoButton(GlossaryTerm.sst),
        ]),
    ]);
  }
}
