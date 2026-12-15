import 'package:flutter/material.dart';
import '../localization.dart';
import '../models.dart';
import '../glossary.dart';
import '../screens/glossary_screen.dart';
import 'common.dart';

Future<void> showPayslip(BuildContext context, PlayerState player) =>
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      useSafeArea: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 540),
      builder: (_) => PayslipSheet(player: player),
    );

class PayslipSheet extends StatelessWidget {
  const PayslipSheet({super.key, required this.player});
  final PlayerState player;

  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final slip = player.payslip;
    Widget line(String label, double amount, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(children: [
          Expanded(
              child: Text(label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: bold ? FontWeight.w800 : FontWeight.w500))),
          const SizedBox(width: 10),
          Flexible(
              child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(ringgit(amount),
                      textAlign: TextAlign.end,
                      style: theme.textTheme.titleSmall?.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                          fontWeight: bold ? FontWeight.w900 : FontWeight.w600,
                          color: amount < 0 ? scheme.error : null)))),
        ]));
    Widget heading(IconData icon, String text) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Row(children: [
          Icon(icon, size: 20, color: scheme.primary),
          const SizedBox(width: 8),
          Expanded(
              child: Text(text,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800))),
        ]));
    return SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(
                  child: Text(s.paySlip,
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w900))),
              const CloseButton(),
            ]),
            const SizedBox(height: 10),
            DecoratedBox(
                decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(18)),
                child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              '${s.payForecast} · ${s.month2('${player.month}')}',
                              style: theme.textTheme.labelLarge
                                  ?.copyWith(color: scheme.onPrimaryContainer)),
                          Text(ringgit(slip.takeHome),
                              style: theme.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: scheme.onPrimaryContainer)),
                        ]))),
            heading(Icons.account_balance_wallet_outlined, s.income),
            if (slip.salary > 0) line(s.reviewSalary, slip.salary),
            if (slip.shifts > 0) line(s.payShift, slip.shifts),
            if (slip.wages > 0) line(s.payGross, slip.wages, bold: true),
            if (slip.allowance > 0) line(s.allowance, slip.allowance),
            if (slip.wages > 0) ...[
              heading(Icons.receipt_long_outlined, s.payDeduct),
              line(s.payEpf, -slip.epf),
              line(s.paySocso, -slip.socso),
              line(s.payEis, -slip.eis),
              line(s.payPcb, -slip.tax),
              const Divider(),
              line(s.payTotal, -slip.deductions, bold: true),
            ],
            if (slip.allowance > 0)
              Text(s.payAllowance, style: theme.textTheme.bodySmall),
            line(s.payIncome, slip.takeHome, bold: true),
            if (!player.isMinor) ...[
              heading(Icons.savings_outlined, s.paySaved),
              line(s.payEmployer, slip.employerEpf),
              line(s.payCredit, slip.employerEpf + slip.epf, bold: true),
              line(s.payRetirement, player.retirementSavings),
              line(s.payEducation, player.education.epfBalance),
              Text(s.payFundNote,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant)),
              const SizedBox(height: 10),
              ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  shape: const Border(),
                  title: Text(s.payMore, style: theme.textTheme.titleSmall),
                  children: [
                    line(s.payRelief, slip.annualChargeable),
                    Text(s.payNote),
                    Wrap(alignment: WrapAlignment.center, children: [
                      for (final (label, term) in [
                        (s.payEpf, GlossaryTerm.epf),
                        (s.paySocso, GlossaryTerm.socso),
                        (s.payEis, GlossaryTerm.eis),
                        (s.payPcb, GlossaryTerm.pcb),
                      ])
                        TextButton(
                            onPressed: () => showGlossaryTerm(context, term),
                            child: Text(label)),
                    ])
                  ]),
            ]
          ]),
        ));
  }
}
