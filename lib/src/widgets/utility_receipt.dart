import '../localization.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import 'common.dart';

class UtilityReceipt extends StatelessWidget {
  const UtilityReceipt({super.key, required this.controller});

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final player = controller.player!;
    final due = controller.utilityBillOutstanding;
    final paid = due <= 0;
    Widget line(String label, double amount) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(children: [
            Expanded(child: AppText(label)),
            AppText(ringgit(amount)),
          ]),
        );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.receipt_long_rounded),
              const SizedBox(height: 8),
              AppText(appStrings(context).utilityReceiptMonth(translate(context, (player.month).toString())),
                  style: Theme.of(context).textTheme.titleMedium),
              AppText(
                  appStrings(context).uTIL(translate(context, (player.month.toString().padLeft(4, '0')).toString()), translate(context, (paid ? 'PAID' : 'PAYMENT REQUIRED').toString()))),
              const Divider(),
              AppText(player.currentHome == null
                  ? 'No home owned or rented. No utility fees apply.'
                  : appStrings(context).monthlyUtilitiesForFeesUpdateWhenYou(translate(context, (player.currentHome!.name).toString()))),
              AppText(pricingText(context, controller.player?.cpiMonth)),
              ...player.utilityLines.entries
                  .map((entry) => line(entry.key, entry.value)),
              const Divider(),
              line('Total', controller.utilityBillTotal),
              line('Payments credited', controller.utilityBillPaid),
              line('Outstanding', due),
              const SizedBox(height: 10),
              AppText(paid
                  ? 'Utilities settled for this month.'
                  : 'Settle this receipt before ending the month. Utility purchases count towards this bill.'),
              if (!paid && player.bankBalance < due)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: AppText(
                      'Insufficient funds: paying will make your bank balance negative.'),
                ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: paid
                    ? null
                    : () {
                        controller.payUtilityReceipt();
                        showMessage(context, 'Utility receipt paid.');
                      },
                icon: Icon(paid ? Icons.check_circle : Icons.payments_outlined),
                label: AppText(paid ? 'Paid' : appStrings(context).pay(translate(context, (ringgit(due)).toString()))),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
