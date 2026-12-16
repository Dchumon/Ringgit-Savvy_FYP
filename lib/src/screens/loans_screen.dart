import 'dart:math' show min;

import '../widgets/feature_guide.dart';
import '../localization.dart';
import '../glossary.dart';
import 'glossary_screen.dart';
import 'package:flutter/material.dart';

import '../app.dart';
import '../loans.dart';
import '../models.dart';
import '../widgets/common.dart';
import '../widgets/debt_settlement.dart';

class LoansScreen extends StatelessWidget {
  const LoansScreen({super.key, required this.controller});
  final GameController controller;

  Future<void> _chooseLoan(
      BuildContext context, PersonalLoanOffer offer) async {
    final taken = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _LoanQuoteSheet(controller: controller, offer: offer),
    );
    if (context.mounted && taken == true) {
      showMessage(context,
          'Loan added to your bank balance. Repayments start next game month.');
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final player = controller.player;
        final s = appStrings(context);
        return Scaffold(
            appBar: AppBar(title: Text(s.personalLoans), actions: [
              if (player != null && !player.isMinor)
                const FeatureGuideButton(FeatureGuide.loans)
            ]),
            body: player == null
                ? Center(child: Text(s.startOrLoadAHouseholdToView))
                : SafeArea(
                    child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                        child: Center(
                            child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1050),
                          child: player.isMinor
                              ? Card(
                                  child: ListTile(
                                  leading:
                                      const Icon(Icons.lock_outline_rounded),
                                  title: Text(s.loansUnlockAtAge18),
                                  subtitle: Text(
                                      s.under18PlayersCannotTakePersonalLoans),
                                ))
                              : _dashboard(context, player),
                        )))));
      });

  Widget _dashboard(BuildContext context, PlayerState p) {
    final s = appStrings(context);
    final theme = Theme.of(context);
    final loans = p.loans.reversed;
    final active = loans.where((loan) => loan.active).toList();
    final financing =
        p.assets.where((a) => a.paymentPlan == PaymentPlan.instalment).toList();
    final assets = financing.where((a) => a.remainingBalance > 0).toList();
    final paidLoans = loans.where((loan) => !loan.active);
    final paidAssets = financing.where((a) => a.remainingBalance <= 0);
    final study = p.education;
    final total = money(active.fold(0.0, (sum, l) => sum + l.remainingBalance) +
        assets.fold(0.0, (sum, a) => sum + a.remainingBalance) +
        study.debt);
    final due = money(p.loanPaymentDue +
        study.repayment +
        assets.fold(
            0.0, (sum, a) => sum + min(a.remainingBalance, a.monthlyPayment)));

    final heading =
        theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800);
    Widget section(String title) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 12),
        child: Text(title, style: heading));
    final offers = _Offers(
        player: p,
        saving: controller.loanSaving,
        onReview: (offer) => _chooseLoan(context, offer));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _LoanSummary(month: p.month, due: due, total: total),
      if (controller.loanSaving) const LinearProgressIndicator(),
      if (controller.loanSaveError case final error?) ...[
        const SizedBox(height: 12),
        AppText(error, style: TextStyle(color: theme.colorScheme.error)),
        TextButton(
            onPressed:
                controller.loanSaving ? null : controller.saveLoanProgress,
            child: Text(s.retryCloudSave)),
      ],
      if (active.isNotEmpty || study.debt > 0) ...[
        section(s.yourLoans),
        for (final loan in active)
          _RepaymentCard(
              title: loan.name,
              icon: Icons.account_balance_rounded,
              balance: loan.remainingBalance,
              monthly: loan.monthlyPayment,
              loan: loan,
              note: p.month < loan.firstRepaymentMonth
                  ? s.firstPaymentDueAtTheEndOf('${loan.firstRepaymentMonth}')
                  : null,
              settlement: DebtSettlementButton(
                  controller: controller,
                  name: loan.name,
                  amount: loan.remainingBalance,
                  instalment: loan.monthlyPayment,
                  settle: () => controller.settleLoan(loan.id))),
        if (study.debt > 0)
          _RepaymentCard(
              title: s.adultStudyPtptn,
              icon: Icons.school_rounded,
              balance: study.debt,
              monthly: study.repayment,
              note: study.repayment == 0 ? s.loanNoStudyDue : null),
      ],
      if (assets.isNotEmpty) ...[
        section(s.debtHomeVehicle),
        for (final asset in assets)
          _RepaymentCard(
              title: asset.name,
              icon: asset.type.categoryIcon,
              balance: asset.remainingBalance,
              monthly: asset.monthlyPayment,
              settlement: DebtSettlementButton(
                  controller: controller,
                  name: asset.name,
                  amount: asset.remainingBalance,
                  instalment: asset.monthlyPayment,
                  settle: () => controller.payAssetInFull(asset.id))),
      ],
      if (paidLoans.isNotEmpty || paidAssets.isNotEmpty) ...[
        section(s.loanClosed),
        Card.outlined(
            margin: EdgeInsets.zero,
            child: Column(children: [
              for (final loan in paidLoans)
                ExpansionTile(
                    leading: Icon(Icons.check_circle_rounded,
                        color: theme.colorScheme.primary),
                    title: AppText(loan.name),
                    subtitle: Text(s.fullyRepaid),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [_LoanTerms(loan)]),
              for (final a in paidAssets)
                ListTile(
                    leading: Icon(a.type.categoryIcon),
                    title: AppText(a.name),
                    subtitle: Text(s.fullyPaid,
                        style: TextStyle(color: theme.colorScheme.primary)),
                    trailing: Icon(Icons.check_circle_rounded,
                        color: theme.colorScheme.primary)),
            ])),
      ],
      if (active.isEmpty) ...[
        section(s.loanOptions),
        offers
      ] else ...[
        const SizedBox(height: 18),
        Card.outlined(
            margin: EdgeInsets.zero,
            child: ExpansionTile(
              leading: const Icon(Icons.compare_arrows_rounded),
              title: Text(s.loanOptions,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800)),
              subtitle: Text(s.repayYourCurrentPersonalLoanToBorrow),
              childrenPadding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              children: [offers],
            )),
      ],
      const SizedBox(height: 12),
      ExpansionTile(
          title: Text(s.loanHow),
          leading: const Icon(Icons.info_outline_rounded),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(s.loanProceedsIncreaseYourBankBalanceRepayments),
            const SizedBox(height: 8),
            Text(s.bankNamesAreFictionalQuotesUseSimulated,
                style: theme.textTheme.bodySmall),
            Wrap(spacing: 12, children: [
              SizedBox(
                  width: 180,
                  child: GlossaryLabel(
                      s.glossaryInstalmentTitle, GlossaryTerm.instalment)),
              SizedBox(
                  width: 220,
                  child: GlossaryLabel(
                      s.glossaryInterestTitle, GlossaryTerm.interest)),
            ]),
          ])
    ]);
  }
}

class _LoanSummary extends StatelessWidget {
  const _LoanSummary(
      {required this.month, required this.due, required this.total});
  final int month;
  final double due, total;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    Widget metric(String label, double value) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label,
                  style: t.textTheme.labelLarge?.copyWith(color: c.onPrimary)),
              const SizedBox(height: 3),
              Text(ringgit(value),
                  style: t.textTheme.headlineSmall?.copyWith(
                      color: c.onPrimary, fontWeight: FontWeight.w900))
            ]);
    return DecoratedBox(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(colors: [
              c.primary,
              Color.alphaBlend(Colors.black.withValues(alpha: .12), c.primary)
            ])),
        child: Stack(children: [
          Positioned(
              right: -28,
              bottom: -48,
              child: ExcludeSemantics(
                  child: Transform.rotate(
                      angle: -.22,
                      child: Icon(Icons.account_balance_rounded,
                          color: c.onPrimary.withValues(alpha: .08),
                          size: 192)))),
          Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(children: [
                      Icon(Icons.calendar_today_rounded,
                          color: c.onPrimary, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                          child: Text(s.month2('$month'),
                              style: t.textTheme.titleSmall?.copyWith(
                                  color: c.onPrimary,
                                  fontWeight: FontWeight.bold))),
                    ]),
                    const SizedBox(height: 14),
                    if (total == 0)
                      Text(s.loanNoDebt,
                          style: t.textTheme.titleLarge?.copyWith(
                              color: c.onPrimary, fontWeight: FontWeight.w800))
                    else
                      _Columns(children: [
                        metric(s.loanDueNow, due),
                        metric(s.loanOutstanding, total)
                      ]),
                  ]))
        ]));
  }
}

/// Equal widths where the text fits, natural height for enlarged text.
class _Columns extends StatelessWidget {
  const _Columns({required this.children, this.minWidth = 220});
  final List<Widget> children;
  final double minWidth;
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final wide = box.maxWidth >=
            children.length * minWidth * scale + (children.length - 1) * 14;
        return Wrap(spacing: 14, runSpacing: 12, children: [
          for (final child in children)
            SizedBox(
                width: wide
                    ? (box.maxWidth - (children.length - 1) * 14) /
                        children.length
                    : box.maxWidth,
                child: child)
        ]);
      });
}

class _RepaymentCard extends StatelessWidget {
  const _RepaymentCard(
      {required this.title,
      required this.icon,
      required this.balance,
      required this.monthly,
      this.loan,
      this.note,
      this.settlement});
  final String title;
  final IconData icon;
  final double balance, monthly;
  final PersonalLoan? loan;
  final String? note;
  final Widget? settlement;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    final t = Theme.of(context);
    final c = t.colorScheme;
    final account = loan;
    Widget value(String label, double amount) =>
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              style:
                  t.textTheme.bodySmall?.copyWith(color: c.onSurfaceVariant)),
          Text(ringgit(amount),
              style: t.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800)),
        ]);
    return Card.outlined(
        margin: const EdgeInsets.only(bottom: 8),
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(children: [
                    CircleAvatar(
                        backgroundColor: c.primaryContainer,
                        foregroundColor: c.onPrimaryContainer,
                        child: Icon(icon, size: 21)),
                    const SizedBox(width: 12),
                    Expanded(
                        child: AppText(title,
                            style: t.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w800))),
                  ]),
                  const SizedBox(height: 14),
                  _Columns(minWidth: 190, children: [
                    value(s.loanBalance, balance),
                    value(s.loanInstalment, monthly)
                  ]),
                  if (account != null && account.termMonths > 0) ...[
                    const SizedBox(height: 16),
                    _Progress(account),
                  ],
                  if (note != null)
                    Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(note!,
                            style: t.textTheme.bodyMedium
                                ?.copyWith(color: c.primary))),
                  if (settlement != null) ...[
                    const SizedBox(height: 12),
                    Align(alignment: Alignment.centerLeft, child: settlement)
                  ],
                  if (account != null)
                    ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        shape: const Border(),
                        dense: true,
                        title: Text(s.loanBreakdown,
                            style: t.textTheme.labelLarge),
                        children: [_LoanTerms(account)]),
                ])));
  }
}

class _Progress extends StatelessWidget {
  const _Progress(this.loan);
  final PersonalLoan loan;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final s = appStrings(context);
    final completed =
        (loan.termMonths - loan.remainingMonths).clamp(0, loan.termMonths);
    final label =
        s.ofPaymentsRemaining('${loan.remainingMonths}', '${loan.termMonths}');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      LinearProgressIndicator(
          value: completed / loan.termMonths,
          minHeight: 9,
          borderRadius: BorderRadius.circular(8),
          semanticsLabel: label),
      const SizedBox(height: 7),
      Wrap(
          spacing: 10,
          runSpacing: 5,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Text(label, style: t.textTheme.bodySmall),
            Text(
                '${s.loanRepaidLabel} · ${completed * 100 ~/ loan.termMonths}%',
                style: t.textTheme.labelLarge?.copyWith(
                    color: t.colorScheme.primary, fontWeight: FontWeight.w800)),
          ])
    ]);
  }
}

class _LoanTerms extends StatelessWidget {
  const _LoanTerms(this.loan);
  final PersonalLoan loan;
  @override
  Widget build(BuildContext context) {
    final s = appStrings(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _Figure(s.loanOriginal, ringgit(loan.principal)),
      _Figure(s.loanDetailRate, '${loan.annualFlatRate.toStringAsFixed(2)}%'),
      _Figure(s.loanTotalCost, ringgit(loan.totalRepayment)),
    ]);
  }
}

class _Figure extends StatelessWidget {
  const _Figure(this.label, this.value);
  final String label, value;
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 8,
          runSpacing: 2,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            Text(value,
                style: Theme.of(context)
                    .textTheme
                    .labelLarge
                    ?.copyWith(fontWeight: FontWeight.w800))
          ]));
}

class _Offers extends StatelessWidget {
  const _Offers(
      {required this.player, required this.saving, required this.onReview});
  final PlayerState player;
  final bool saving;
  final ValueChanged<PersonalLoanOffer> onReview;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final s = appStrings(context);
    final active = player.loans.any((loan) => loan.active);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(
          active
              ? s.compareCostsBeforeBorrowing
              : s.gameEligibilityUsesYourHouseholdSCurrent,
          style: t.textTheme.bodyMedium
              ?.copyWith(color: t.colorScheme.onSurfaceVariant)),
      const SizedBox(height: 12),
      _Columns(minWidth: 264, children: [
        for (final offer in personalLoanOffers)
          _OfferCard(
              offer: offer,
              income: player.monthlyIncome,
              locked: active,
              onTap: saving ? null : () => onReview(offer))
      ]),
    ]);
  }
}

class _OfferCard extends StatelessWidget {
  const _OfferCard(
      {required this.offer,
      required this.income,
      required this.locked,
      required this.onTap});
  final PersonalLoanOffer offer;
  final bool locked;
  final double income;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    final c = t.colorScheme;
    final s = appStrings(context);
    final eligible = income >= offer.minimumIncome;
    return Card.outlined(
        margin: EdgeInsets.zero,
        child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ConstrainedBox(
                      constraints: BoxConstraints(
                          minHeight:
                              MediaQuery.textScalerOf(context).scale(42)),
                      child: Row(children: [
                        Icon(Icons.account_balance_rounded,
                            size: 22, color: c.primary),
                        const SizedBox(width: 10),
                        Expanded(
                            child: AppText(offer.name,
                                style: t.textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w800))),
                      ])),
                  const SizedBox(height: 12),
                  Text(s.fromPAFlat(offer.annualFlatRate.toStringAsFixed(2)),
                      style: t.textTheme.titleMedium?.copyWith(
                          color: c.primary, fontWeight: FontWeight.w800)),
                  const Divider(height: 22),
                  _Figure(s.loanRange,
                      '${ringgit(offer.minimumAmount)} – ${ringgit(offer.maximumAmount)}'),
                  _Figure(s.loanTerm, s.loanYearsRange(offer.maximumYears)),
                  _Figure(s.loanMinIncome, ringgit(offer.minimumIncome)),
                  if (!locked) ...[
                    const SizedBox(height: 12),
                    if (!eligible)
                      Row(children: [
                        Icon(Icons.lock_outline_rounded,
                            size: 16, color: c.onSurfaceVariant),
                        const SizedBox(width: 6),
                        Expanded(
                            child: Text(s.loanLowIncome,
                                style: t.textTheme.labelLarge)),
                      ])
                    else
                      OutlinedButton.icon(
                          onPressed: onTap,
                          label: Text(s.reviewLoan),
                          iconAlignment: IconAlignment.end,
                          icon: const Icon(Icons.arrow_forward_rounded,
                              size: 18)),
                  ]
                ])));
  }
}

class _LoanQuoteSheet extends StatefulWidget {
  const _LoanQuoteSheet({required this.controller, required this.offer});
  final GameController controller;
  final PersonalLoanOffer offer;

  @override
  State<_LoanQuoteSheet> createState() => _LoanQuoteSheetState();
}

class _LoanQuoteSheetState extends State<_LoanQuoteSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _amount = TextEditingController(
      text: widget.offer.minimumAmount.toStringAsFixed(0));
  int _years = 2;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _borrow() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    final error = await widget.controller
        .takeLoan(widget.offer.id, double.parse(_amount.text.trim()), _years);
    if (!mounted) return;
    if (error == null) {
      Navigator.pop(context, true);
    } else {
      setState(() {
        _error = error;
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final amount = double.tryParse(_amount.text.trim());
    final validAmount = amount != null &&
        amount.isFinite &&
        amount >= widget.offer.minimumAmount &&
        amount <= widget.offer.maximumAmount;
    final quote = validAmount
        ? widget.offer.quote(amount, _years, widget.controller.player!.month)
        : null;
    return SafeArea(
        child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
          24, 8, 24, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _formKey,
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(widget.offer.name,
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amount,
                enabled: !_busy,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                    labelText: translate(context, 'Loan amount (RM)')),
                onChanged: (_) => setState(() {}),
                validator: (_) => validAmount
                    ? null
                    : translate(
                        context,
                        appStrings(context).enter(
                            translate(
                                context,
                                (ringgit(widget.offer.minimumAmount))
                                    .toString()),
                            translate(
                                context,
                                (ringgit(widget.offer.maximumAmount))
                                    .toString()))),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _years,
                decoration: InputDecoration(
                    labelText: translate(context, 'Repayment term')),
                items: [
                  for (var year = 2; year <= widget.offer.maximumYears; year++)
                    DropdownMenuItem(
                        value: year,
                        child: AppText(appStrings(context)
                            .years(translate(context, (year).toString()))))
                ],
                onChanged:
                    _busy ? null : (value) => setState(() => _years = value!),
              ),
              if (quote != null) ...[
                const SizedBox(height: 16),
                AppText(appStrings(context).amountReceived(
                    translate(context, (ringgit(quote.principal)).toString()))),
                AppText(appStrings(context).flatRatePA(translate(context,
                    (quote.annualFlatRate.toStringAsFixed(2)).toString()))),
                AppText(appStrings(context).totalInterestProfit(translate(
                    context, (ringgit(quote.totalInterest)).toString()))),
                AppText(appStrings(context).totalRepayment(translate(
                    context, (ringgit(quote.totalRepayment)).toString()))),
                AppText(
                    appStrings(context).monthlyInstalment(translate(
                        context, (ringgit(quote.monthlyPayment)).toString())),
                    style: const TextStyle(fontWeight: FontWeight.w800)),
                AppText(appStrings(context).firstRepaymentEndOfMonth(translate(
                    context, (quote.firstRepaymentMonth).toString()))),
              ],
              const SizedBox(height: 12),
              const AppText(
                  'Repayments are deducted automatically at month end. The final instalment is adjusted for rounding.'),
              if (_error != null)
                Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: AppText(_error!,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error))),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: _busy ? null : _borrow,
                  child: AppText(_busy ? 'Saving loan…' : 'Take this loan')),
            ]),
      ),
    ));
  }
}
