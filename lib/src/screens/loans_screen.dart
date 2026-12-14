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
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final player = controller.player;
          final financing = player?.assets.where(
            (asset) => asset.paymentPlan == PaymentPlan.instalment,
          );
          return Scaffold(
            appBar: AppBar(title: const AppText('Personal loans'), actions: [if (player != null && !player.isMinor) const FeatureGuideButton(FeatureGuide.loans)]),
            body: player == null
                ? const Center(
                    child: AppText('Start or load a household to view loans.'))
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
                    children: [
                      Wrap(children: [
                        SizedBox(
                            width: 180,
                            child: GlossaryLabel(
                                appStrings(context).glossaryInstalmentTitle,
                                GlossaryTerm.instalment)),
                        SizedBox(
                            width: 220,
                            child: GlossaryLabel(
                                appStrings(context).glossaryInterestTitle,
                                GlossaryTerm.interest))
                      ]),
                      AppText('Monthly loan repayments',
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      AppText(appStrings(context).dueAtTheEndOfMonth(
                          translate(context,
                              (ringgit(player.loanPaymentDue)).toString()),
                          translate(context, (player.month).toString()))),
                      const SizedBox(height: 8),
                      const AppText(
                          'Loan proceeds increase your bank balance. Repayments reduce your monthly net and are recorded in spending history.'),
                      if (controller.loanSaveError != null) ...[
                        const SizedBox(height: 12),
                        AppText(controller.loanSaveError!,
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.error)),
                        TextButton(
                            onPressed: controller.loanSaving
                                ? null
                                : controller.saveLoanProgress,
                            child: const AppText('Retry cloud save')),
                      ],
                      if (controller.loanSaving)
                        const LinearProgressIndicator(),
                      if (player.loans.isNotEmpty) ...[
                        const SectionTitle('Your loans'),
                        for (final loan in player.loans.reversed)
                          Card(
                              child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(loan.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w800)),
                                  const SizedBox(height: 8),
                                  AppText(loan.active
                                      ? appStrings(context).remainingRepayments(
                                          translate(
                                              context,
                                              (ringgit(loan.remainingBalance))
                                                  .toString()))
                                      : 'Fully repaid'),
                                  if (loan.active)
                                    AppText(appStrings(context)
                                        .monthlyInstalment(translate(
                                            context,
                                            (ringgit(loan.monthlyPayment))
                                                .toString()))),
                                  AppText(appStrings(context).originalAmount(
                                      translate(
                                          context,
                                          (ringgit(loan.principal))
                                              .toString()))),
                                  AppText(appStrings(context)
                                      .flatInterestProfitRatePA(translate(
                                          context,
                                          (loan.annualFlatRate
                                                  .toStringAsFixed(2))
                                              .toString()))),
                                  AppText(appStrings(context)
                                      .ofPaymentsRemaining(
                                          translate(
                                              context,
                                              (loan.remainingMonths)
                                                  .toString()),
                                          translate(context,
                                              (loan.termMonths).toString()))),
                                  if (loan.active &&
                                      player.month < loan.firstRepaymentMonth)
                                    AppText(appStrings(context)
                                        .firstPaymentDueAtTheEndOf(translate(
                                            context,
                                            (loan.firstRepaymentMonth)
                                                .toString()))),
                                  if (loan.active) ...[
                                    const SizedBox(height: 12),
                                    DebtSettlementButton(
                                      controller: controller,
                                      name: loan.name,
                                      amount: loan.remainingBalance,
                                      instalment: loan.monthlyPayment,
                                      settle: () =>
                                          controller.settleLoan(loan.id),
                                    ),
                                  ],
                                ]),
                          )),
                      ],
                      if (financing != null && financing.isNotEmpty) ...[
                        const SectionTitle('Home and vehicle financing'),
                        for (final asset in financing)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(asset.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium),
                                  if (asset.remainingBalance <= 0)
                                    const AppText('Fully paid')
                                  else ...[
                                    Text(appStrings(context).remaining(
                                        ringgit(asset.remainingBalance))),
                                    Text(appStrings(context).monthlyInstalment(
                                        ringgit(asset.monthlyPayment))),
                                    const SizedBox(height: 8),
                                    DebtSettlementButton(
                                      controller: controller,
                                      name: asset.name,
                                      amount: asset.remainingBalance,
                                      instalment: asset.monthlyPayment,
                                      settle: () =>
                                          controller.payAssetInFull(asset.id),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                      ],
                      const SectionTitle('Loan options',
                          subtitle: 'Compare costs before borrowing.'),
                      if (player.isMinor)
                        const Card(
                            child: ListTile(
                          leading: Icon(Icons.lock_outline_rounded),
                          title: AppText('Loans unlock at age 18'),
                          subtitle: AppText(
                              'Under-18 players cannot take personal loans or finance shop purchases.'),
                        ))
                      else ...[
                        const AppText(
                            'Game eligibility uses your household’s current monthly income. One active personal loan is available at a time.'),
                        const SizedBox(height: 8),
                        for (final offer in personalLoanOffers)
                          Card(
                              child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(children: [
                                    const Icon(Icons.account_balance_rounded),
                                    const SizedBox(width: 10),
                                    Expanded(
                                        child: AppText(offer.name,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w800))),
                                  ]),
                                  const SizedBox(height: 12),
                                  AppText(appStrings(context)
                                      .minimumMonthlyIncome(translate(
                                          context,
                                          (ringgit(offer.minimumIncome))
                                              .toString()))),
                                  AppText(appStrings(context).fromPAFlat(
                                      translate(
                                          context,
                                          (offer.annualFlatRate
                                                  .toStringAsFixed(2))
                                              .toString()))),
                                  AppText(appStrings(context).amount(
                                      translate(
                                          context,
                                          (ringgit(offer.minimumAmount))
                                              .toString()),
                                      translate(
                                          context,
                                          (ringgit(offer.maximumAmount))
                                              .toString()))),
                                  AppText(appStrings(context).term2Years(
                                      translate(context,
                                          (offer.maximumYears).toString()))),
                                  if (player.monthlyIncome <
                                      offer.minimumIncome)
                                    const Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: AppText(
                                            'Your current income is below this loan’s minimum.')),
                                  if (player.loans.any((loan) => loan.active))
                                    const Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: AppText(
                                            'Repay your current personal loan to borrow again.')),
                                  const SizedBox(height: 12),
                                  OutlinedButton(
                                    onPressed: controller.loanSaving ||
                                            player.monthlyIncome <
                                                offer.minimumIncome ||
                                            player.loans
                                                .any((loan) => loan.active)
                                        ? null
                                        : () => _chooseLoan(context, offer),
                                    child: const AppText('Review loan'),
                                  ),
                                ]),
                          )),
                        const SizedBox(height: 12),
                        const AppText(
                            'Bank names are fictional. Quotes use simulated flat rates and exclude fees, insurance and rebates. Rates and eligibility are game assumptions. Real lenders have their own eligibility criteria and approval checks.'),
                      ],
                    ],
                  ),
          );
        },
      );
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
