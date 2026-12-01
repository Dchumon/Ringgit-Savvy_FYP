import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import 'common.dart';

class DebtSettlementButton extends StatelessWidget {
  const DebtSettlementButton({
    super.key,
    required this.controller,
    required this.name,
    required this.amount,
    required this.instalment,
    required this.settle,
    this.onSettled,
  });

  final GameController controller;
  final String name;
  final double amount;
  final double instalment;
  final Future<String?> Function() settle;
  final VoidCallback? onSettled;

  Future<void> _confirm(BuildContext context) async {
    final player = controller.player!;
    final cashAfter = player.bankBalance - amount;
    final canPay = cashAfter >= -1e-8;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final strings = appStrings(context);
        return AlertDialog(
          scrollable: true,
          icon: const Icon(Icons.account_balance_wallet_outlined),
          title: Text(strings.debtSettleEarly),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              Text(strings.debtPayoffAmount(ringgit(amount))),
              const SizedBox(height: 4),
              Text(canPay
                  ? strings.debtCashAfterSettlement(
                      ringgit(cashAfter < 0 ? 0 : cashAfter))
                  : strings.debtSettlementShortfall(ringgit(-cashAfter))),
              const SizedBox(height: 4),
              Text(strings.debtInstalmentRemoved(ringgit(instalment))),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const AppText('Cancel'),
            ),
            FilledButton(
              onPressed: canPay ? () => Navigator.pop(context, true) : null,
              child: Text(strings.shopCheckout(ringgit(amount))),
            ),
          ],
        );
      },
    );
    if (!context.mounted ||
        confirmed != true ||
        !identical(controller.player, player)) {
      return;
    }
    final messenger = ScaffoldMessenger.of(context);
    final paid = appStrings(context).isNowPaidInFull(translate(context, name));
    final error = await settle();
    if (messenger.mounted) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: AppText(error ?? controller.loanSaveError ?? paid),
          behavior: SnackBarBehavior.floating,
        ));
    }
    if (context.mounted && error == null) onSettled?.call();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: controller,
        builder: (context, _) => FilledButton.tonalIcon(
          onPressed: controller.loanSaving ? null : () => _confirm(context),
          icon: const Icon(Icons.account_balance_wallet_outlined),
          label: Text(appStrings(context).debtSettleEarly),
        ),
      );
}
