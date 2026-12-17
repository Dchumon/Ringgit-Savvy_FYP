import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

/// A terminal route for the active household, including restored saves.
class BankruptcyScreen extends StatelessWidget {
  const BankruptcyScreen(
      {super.key, required this.controller, required this.player});
  final GameController controller;
  final PlayerState player;

  Future<void> _confirm(BuildContext context, String name) async {
    final s = appStrings(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        scrollable: true,
        title: Text(s.resetProgress2),
        content:
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(name, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(controller.guestMode ? s.bankruptGuest : s.bankruptConfirm),
        ]),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialog), child: Text(s.cancel)),
          FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError),
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(s.resetProgress)),
        ],
      ),
    );
    if (confirmed != true ||
        !context.mounted ||
        !identical(player, controller.player)) {
      return;
    }
    try {
      await controller.restart();
    } catch (_) {
      if (context.mounted) showMessage(context, s.bankruptError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final month = player.month > 1 ? player.month - 1 : 1;
    final name = controller.guestMode
        ? player.name
        : '${s.bankruptSlot((controller.householdSlot.index + 1).toString())} · ${player.name}';
    final end = player.bankruptcy;
    final last = controller.spendingHistory.firstOrNull;
    final history =
        last?.month == month && last?.score == player.healthScore ? last : null;
    final income = end?.income ?? history?.income;
    final net = end?.net ?? history?.balanceChange;
    final w = player.wellbeing;
    final busy = controller.saving ||
        controller.switchingHousehold ||
        controller.loanSaving;
    final blocked = controller.saveConflict || controller.canRetrySave;

    Widget metric(String label, String amount) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            children: [
              Text(label),
              Text(amount,
                  style: t.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold))
            ]));

    Widget stat(IconData icon, MaterialColor tone, String label, int value) {
      final color =
          t.brightness == Brightness.dark ? tone.shade200 : tone.shade800;
      return DecoratedBox(
          decoration: BoxDecoration(
              color: color.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(14)),
          child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 9),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 6),
                Flexible(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(label, style: t.textTheme.labelMedium),
                      Text('$value',
                          style: t.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold)),
                    ]))
              ])));
    }

    return Scaffold(
        body: SafeArea(
            child: Center(
                child: SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Card(
          clipBehavior: Clip.antiAlias,
          margin: EdgeInsets.zero,
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ColoredBox(
                color: c.errorContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.account_balance_wallet_outlined,
                              color: c.onErrorContainer),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(s.gameOverBankrupt,
                                  style: t.textTheme.titleLarge?.copyWith(
                                      color: c.onErrorContainer,
                                      fontWeight: FontWeight.w800))),
                        ]),
                        const SizedBox(height: 6),
                        Text('$name · ${s.month2(month.toString())}',
                            style: TextStyle(color: c.onErrorContainer)),
                        const SizedBox(height: 18),
                        Text(s.airWallet,
                            style: TextStyle(color: c.onErrorContainer)),
                        Text(ringgit(player.bankBalance),
                            style: t.textTheme.headlineMedium?.copyWith(
                                color: c.onErrorContainer,
                                fontWeight: FontWeight.w800)),
                      ]),
                )),
            Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (income != null) metric(s.payIncome, ringgit(income)),
                      if (net != null) metric(s.netForTheMonth, ringgit(net)),
                      metric(s.budgetScore, '${player.healthScore}/100'),
                      Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          alignment: WrapAlignment.spaceBetween,
                          children: [
                            stat(Icons.favorite_rounded, Colors.teal, s.health,
                                w.health),
                            stat(Icons.bolt_rounded, Colors.orange,
                                s.wellbeingStress, w.stress),
                            stat(Icons.wb_sunny_rounded, Colors.purple,
                                s.wellbeingJoy, w.joy),
                          ]),
                      const SizedBox(height: 16),
                      DecoratedBox(
                          decoration: BoxDecoration(
                              color: c.primaryContainer.withValues(alpha: .45),
                              borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(Icons.lightbulb_outline,
                                        color: c.primary),
                                    const SizedBox(width: 10),
                                    Expanded(
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                          Text(income == 0
                                              ? s.bankruptNoIncome
                                              : net != null && net < 0
                                                  ? s.bankruptTip
                                                  : s.yourBankBalanceFellBelowRM0),
                                          if (end != null &&
                                              end.missing.isNotEmpty) ...[
                                            const SizedBox(height: 8),
                                            Text(s.recapEssentials,
                                                style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold)),
                                            Text(end.missing
                                                .map((label) =>
                                                    translate(context, label))
                                                .join(', ')),
                                          ],
                                        ])),
                                  ]))),
                      TextButton.icon(
                          onPressed: busy
                              ? null
                              : () => Navigator.push(
                                  context,
                                  MaterialPageRoute<void>(
                                      builder: (_) => HistoryScreen(
                                          controller: controller))),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: Text(s.viewSpendingHistory)),
                      if (blocked) ...[
                        AppText(controller.saveError ??
                            controller.historyError ??
                            s.retryCloudSave),
                        FilledButton(
                            onPressed: busy
                                ? null
                                : controller.saveConflict
                                    ? controller.useAccount
                                    : controller.retryCloudSave,
                            child: Text(controller.saveConflict
                                ? s.retryLoading
                                : s.retryCloudSave)),
                      ] else
                        FilledButton.icon(
                            onPressed:
                                busy ? null : () => _confirm(context, name),
                            icon: const Icon(Icons.restart_alt),
                            label: Text(controller.saving
                                ? s.savingProgress
                                : s.startAgain)),
                    ])),
            if (controller.canUseHouseholdProfiles) ...[
              const Divider(height: 1),
              HouseholdSwitchTile(controller: controller, enabled: !blocked),
            ],
            TextButton(
              onPressed: busy ? null : controller.leaveSession,
              child:
                  AppText(controller.guestMode ? 'Exit guest game' : 'Log out'),
            ),
          ]),
        ),
      ),
    ))));
  }
}
