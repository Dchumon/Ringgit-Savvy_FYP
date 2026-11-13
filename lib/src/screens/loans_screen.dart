import 'package:flutter/material.dart';

import '../app.dart';
import '../loans.dart';
import '../widgets/common.dart';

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
          return Scaffold(
            appBar: AppBar(title: const Text('Personal loans')),
            body: player == null
                ? const Center(
                    child: Text('Start or load a household to view loans.'))
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 30),
                    children: [
                      Text('Monthly loan repayments',
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                          '${ringgit(player.loanPaymentDue)} due at the end of month ${player.month}.'),
                      const SizedBox(height: 8),
                      const Text(
                          'Loan proceeds increase your bank balance. Repayments reduce your monthly net and are recorded in spending history.'),
                      if (controller.loanSaveError != null) ...[
                        const SizedBox(height: 12),
                        Text(controller.loanSaveError!,
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.error)),
                        TextButton(
                            onPressed: controller.loanSaving
                                ? null
                                : controller.saveLoanProgress,
                            child: const Text('Retry cloud save')),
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
                                  Text(loan.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w800)),
                                  const SizedBox(height: 8),
                                  Text(loan.active
                                      ? 'Remaining repayments · ${ringgit(loan.remainingBalance)}'
                                      : 'Fully repaid'),
                                  Text(
                                      'Monthly instalment · ${ringgit(loan.monthlyPayment)}'),
                                  Text(
                                      'Original amount · ${ringgit(loan.principal)}'),
                                  Text(
                                      'Flat interest / profit rate · ${loan.annualFlatRate.toStringAsFixed(2)}% p.a.'),
                                  Text(
                                      '${loan.remainingMonths} of ${loan.termMonths} payments remaining'),
                                  if (loan.active &&
                                      player.month < loan.firstRepaymentMonth)
                                    Text(
                                        'First payment due at the end of month ${loan.firstRepaymentMonth}.'),
                                ]),
                          )),
                      ],
                      const SectionTitle('Loan options',
                          subtitle: 'Compare costs before borrowing.'),
                      if (player.isMinor)
                        const Card(
                            child: ListTile(
                          leading: Icon(Icons.lock_outline_rounded),
                          title: Text('Loans unlock at age 18'),
                          subtitle: Text(
                              'Under-18 players cannot take personal loans or finance shop purchases.'),
                        ))
                      else ...[
                        const Text(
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
                                        child: Text(offer.name,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w800))),
                                  ]),
                                  const SizedBox(height: 12),
                                  Text(
                                      'Minimum monthly income · ${ringgit(offer.minimumIncome)}'),
                                  Text(
                                      'From ${offer.annualFlatRate.toStringAsFixed(2)}% p.a. flat'),
                                  Text(
                                      'Amount · ${ringgit(offer.minimumAmount)}–${ringgit(offer.maximumAmount)}'),
                                  Text('Term · 2–${offer.maximumYears} years'),
                                  if (player.monthlyIncome <
                                      offer.minimumIncome)
                                    const Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: Text(
                                            'Your current income is below this loan’s minimum.')),
                                  if (player.loans.any((loan) => loan.active))
                                    const Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: Text(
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
                                    child: const Text('Review loan'),
                                  ),
                                ]),
                          )),
                        const SizedBox(height: 12),
                        const Text(
                            'Quotes use simulated flat rates and exclude fees, insurance and rebates. CIMB’s starting rate is conditional in real applications. The Hong Leong 6.50% rate is a game assumption. Real bank eligibility starts at age 21 and includes further checks.'),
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
              Text(widget.offer.name,
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amount,
                enabled: !_busy,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration:
                    const InputDecoration(labelText: 'Loan amount (RM)'),
                onChanged: (_) => setState(() {}),
                validator: (_) => validAmount
                    ? null
                    : 'Enter ${ringgit(widget.offer.minimumAmount)}–${ringgit(widget.offer.maximumAmount)}',
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _years,
                decoration: const InputDecoration(labelText: 'Repayment term'),
                items: [
                  for (var year = 2; year <= widget.offer.maximumYears; year++)
                    DropdownMenuItem(value: year, child: Text('$year years'))
                ],
                onChanged:
                    _busy ? null : (value) => setState(() => _years = value!),
              ),
              if (quote != null) ...[
                const SizedBox(height: 16),
                Text('Amount received · ${ringgit(quote.principal)}'),
                Text(
                    'Flat rate · ${quote.annualFlatRate.toStringAsFixed(2)}% p.a.'),
                Text(
                    'Total interest / profit · ${ringgit(quote.totalInterest)}'),
                Text('Total repayment · ${ringgit(quote.totalRepayment)}'),
                Text('Monthly instalment · ${ringgit(quote.monthlyPayment)}',
                    style: const TextStyle(fontWeight: FontWeight.w800)),
                Text(
                    'First repayment · end of month ${quote.firstRepaymentMonth}'),
              ],
              const SizedBox(height: 12),
              const Text(
                  'Repayments are deducted automatically at month end. The final instalment is adjusted for rounding.'),
              if (_error != null)
                Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(_error!,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.error))),
              const SizedBox(height: 16),
              FilledButton(
                  onPressed: _busy ? null : _borrow,
                  child: Text(_busy ? 'Saving loan…' : 'Take this loan')),
            ]),
      ),
    ));
  }
}
