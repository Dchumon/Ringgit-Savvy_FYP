import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/utility_receipt.dart';
import '../widgets/tutorial_pointer.dart';

class PurchasesScreen extends StatelessWidget {
  const PurchasesScreen(
      {super.key, required this.controller, this.guideRefund = false});

  final GameController controller;
  final bool guideRefund;

  @override
  Widget build(BuildContext context) {
    final strings = appStrings(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.monthlyPurchasesTitle)),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final purchases = controller.player?.purchases ?? [];
          if (purchases.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(strings.emptyPurchaseList,
                    textAlign: TextAlign.center),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: purchases.length,
            itemBuilder: (context, index) {
              final purchase = purchases[purchases.length - 1 - index];
              return Card(
                child: TutorialPointer(
                    active: guideRefund &&
                        purchase.canRemove &&
                        purchase.type == ProductType.groceries,
                    child: ListTile(
                      leading: Icon(ReturnFlight.lookup(purchase.itemId) == null ? purchase.type.categoryIcon : Icons.flight_takeoff_rounded),
                      title: Text(purchaseTitle(context, purchase)),
                      subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
                        Text(purchase.canRemove
                          ? strings.purchaseLineDetails(
                              purchase.quantity.toString(),
                              ringgit(purchase.unitPaid),
                              ringgit(purchase.total))
                          : strings.assetPurchaseDetails),
                        if (purchase.menuPrice != null && Restaurant.forId(purchase.itemId) != null)
                          TextButton.icon(onPressed: () => DiningReceipt.showPaid(context,purchase),
                            icon: const Icon(Icons.receipt_long_outlined,size:18),
                            label: Text(strings.dineCheck)),
                      ]),
                      trailing: purchase.canRemove
                          ? IconButton(
                              tooltip: strings.removePurchaseQuantity,
                              onPressed: () => _remove(context, purchase),
                              icon: const Icon(Icons.remove_circle_outline),
                            )
                          : Text(ringgit(purchase.total)),
                      onTap: purchase.canRemove
                          ? () => _remove(context, purchase)
                          : null,
                    )),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _remove(BuildContext context, PurchaseLine purchase) async {
    final strings = appStrings(context);
    var quantity = 1;
    final confirmed = await showDialog<int>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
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
                active: guideRefund && purchase.type == ProductType.groceries,
                child: FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, quantity),
                  child: Text(strings.confirmPurchaseRemoval),
                )),
          ],
        ),
      ),
    );
    if (confirmed == null || !context.mounted) return;
    final error = controller.removePurchase(purchase, confirmed);
    if (error != null) showMessage(context, error);
  }
}
