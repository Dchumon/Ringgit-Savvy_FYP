import 'package:flutter/material.dart';

import '../app.dart';
import '../localization.dart';
import '../models.dart';
import '../widgets/common.dart';
import 'loans_screen.dart';

class BankScreen extends StatelessWidget {
  const BankScreen({super.key, required this.controller});
  final GameController controller;

  Future<void> _transfer(
      BuildContext context, PlayerState p, bool deposit) async {
    final s = appStrings(context);
    final label = deposit ? s.bankDeposit : s.bankWithdraw;
    final limit = ((deposit ? p.bankBalance : p.savingsBalance) * 100).round();
    int? sen;
    var invalid = false;
    final amount = await showDialog<int>(
        context: context,
        builder: (dialog) => StatefulBuilder(
            builder: (context, update) => AlertDialog(
                  scrollable: true,
                  title: Text(label),
                  content: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(deposit ? s.bankCash : s.bankSave),
                        Text(ringgit(limit / 100),
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 18),
                        TextField(
                            autofocus: true,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: InputDecoration(
                                labelText: s.bankAmount,
                                helperText: deposit ? s.bankMinimum : null,
                                errorMaxLines: 3,
                                errorText: invalid ? s.bankLimit : null),
                            onChanged: (text) => update(() {
                                  final parts =
                                      RegExp(r'^(\d{1,10})(?:[.,](\d{1,2}))?$')
                                          .firstMatch(text.trim());
                                  final value = parts == null
                                      ? 0
                                      : int.parse(parts[1]!) * 100 +
                                          int.parse((parts[2] ?? '')
                                              .padRight(2, '0'));
                                  sen = value >= (deposit ? 1000 : 1) &&
                                          value <= limit
                                      ? value
                                      : null;
                                  invalid = text.isNotEmpty && sen == null;
                                })),
                        if (sen != null) ...[
                          const SizedBox(height: 14),
                          Text(s.bankAfter),
                          Text(
                              ringgit(p.savingsBalance +
                                  (deposit ? sen! : -sen!) / 100),
                              style: Theme.of(context).textTheme.titleMedium),
                        ]
                      ]),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(dialog),
                        child: Text(s.cancel)),
                    FilledButton(
                        onPressed: sen == null
                            ? null
                            : () => Navigator.pop(dialog, sen),
                        child: Text(label)),
                  ],
                )));
    if (amount == null || !context.mounted) return;
    final ok = controller.transferSavings(p, amount, deposit: deposit);
    showMessage(context, ok ? s.bankDone(ringgit(amount / 100)) : s.bankRetry);
  }

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    return Scaffold(
        appBar: AppBar(title: Text(s.bankRelease)),
        body: SafeArea(
            child: ListenableBuilder(
                listenable: controller,
                builder: (context, _) {
                  final p = controller.player;
                  if (p == null) return const SizedBox.shrink();
                  final busy = controller.saving ||
                      controller.loanSaving ||
                      controller.switchingHousehold;
                  final blocked = busy ||
                      controller.canRetrySave ||
                      controller.saveConflict;
                  return Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 640),
                          child: ListView(
                              padding: const EdgeInsets.all(16),
                              children: [
                                Container(
                                    padding: const EdgeInsets.all(22),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(24),
                                        gradient: const LinearGradient(colors: [
                                          Color(0xff074343),
                                          Color(0xff087362)
                                        ], end: Alignment.bottomRight)),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          Row(children: [
                                            const Icon(Icons.savings_outlined,
                                                color: Color(0xffffd577)),
                                            const SizedBox(width: 10),
                                            Expanded(
                                                child: Text(s.bankSave,
                                                    style: t
                                                        .textTheme.titleMedium
                                                        ?.copyWith(
                                                            color:
                                                                Colors.white)))
                                          ]),
                                          const SizedBox(height: 8),
                                          Text(ringgit(p.savingsBalance),
                                              style: t.textTheme.headlineMedium
                                                  ?.copyWith(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w900)),
                                          const Divider(
                                              color: Colors.white30,
                                              height: 30),
                                          Wrap(
                                              alignment:
                                                  WrapAlignment.spaceBetween,
                                              spacing: 10,
                                              children: [
                                                Text(s.bankExpected,
                                                    style: const TextStyle(
                                                        color: Colors.white)),
                                                Text(
                                                    '+ ${ringgit(p.savingsInterest)}',
                                                    style: const TextStyle(
                                                        color:
                                                            Color(0xffffdf95),
                                                        fontWeight:
                                                            FontWeight.bold)),
                                              ])
                                        ])),
                                const SizedBox(height: 14),
                                Card(
                                    margin: EdgeInsets.zero,
                                    child: Padding(
                                        padding: const EdgeInsets.all(18),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              Row(children: [
                                                Icon(Icons.atm_rounded,
                                                    color: c.primary, size: 32),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                    child: Text(s.bankAtm,
                                                        style: t.textTheme
                                                            .titleLarge))
                                              ]),
                                              const SizedBox(height: 12),
                                              Wrap(
                                                  alignment: WrapAlignment
                                                      .spaceBetween,
                                                  spacing: 10,
                                                  children: [
                                                    Text(s.bankCash),
                                                    Text(ringgit(p.bankBalance),
                                                        style: t.textTheme
                                                            .titleMedium)
                                                  ]),
                                              const SizedBox(height: 12),
                                              Wrap(
                                                  spacing: 10,
                                                  runSpacing: 6,
                                                  children: [
                                                    FilledButton.icon(
                                                        onPressed: blocked ||
                                                                p.bankBalance <
                                                                    10
                                                            ? null
                                                            : () => _transfer(
                                                                context,
                                                                p,
                                                                true),
                                                        icon: const Icon(
                                                            Icons.south_west),
                                                        label: Text(
                                                            s.bankDeposit)),
                                                    OutlinedButton.icon(
                                                        onPressed: blocked ||
                                                                p.savingsBalance <=
                                                                    0
                                                            ? null
                                                            : () => _transfer(
                                                                context,
                                                                p,
                                                                false),
                                                        icon: const Icon(
                                                            Icons.north_east),
                                                        label: Text(
                                                            s.bankWithdraw)),
                                                  ]),
                                              if (p.bankBalance < 10)
                                                Text(s.bankMinimum),
                                              const SizedBox(height: 10),
                                              Text(s.bankRules,
                                                  style: t.textTheme.bodySmall
                                                      ?.copyWith(
                                                          color: c
                                                              .onSurfaceVariant)),
                                              if (controller.saving)
                                                const LinearProgressIndicator(),
                                              if (controller.canRetrySave ||
                                                  controller.saveConflict) ...[
                                                AppText(controller.saveError ??
                                                    controller.historyError ??
                                                    s.retryCloudSave),
                                                TextButton(
                                                    onPressed: busy
                                                        ? null
                                                        : controller
                                                                .saveConflict
                                                            ? () {
                                                                Navigator.pop(
                                                                    context);
                                                                controller
                                                                    .useAccount();
                                                              }
                                                            : controller
                                                                .retryCloudSave,
                                                    child: Text(controller
                                                            .saveConflict
                                                        ? s.retryLoading
                                                        : s.retryCloudSave)),
                                              ]
                                            ]))),
                                const SizedBox(height: 14),
                                Card(
                                    margin: EdgeInsets.zero,
                                    child: ListTile(
                                      leading: Icon(
                                          Icons.account_balance_outlined,
                                          color: c.primary),
                                      title: Text(s.personalLoans),
                                      subtitle: p.isMinor
                                          ? const AppText(
                                              'Loans are unavailable to players under 18.')
                                          : Text(s.bankLoans),
                                      trailing: p.isMinor
                                          ? const Icon(Icons.lock_outline)
                                          : const Icon(
                                              Icons.chevron_right_rounded),
                                      onTap: p.isMinor || blocked
                                          ? null
                                          : () {
                                              controller.recordQuestAction(
                                                  'debt_check');
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute<void>(
                                                      builder: (_) =>
                                                          LoansScreen(
                                                              controller:
                                                                  controller)));
                                            },
                                    ))
                              ])));
                })));
  }
}
