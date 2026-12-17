import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/loans.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/assets_screen.dart';
import 'package:rumah_ku_game/src/screens/budget_screen.dart';
import 'package:rumah_ku_game/src/screens/bank_screen.dart';
import 'package:rumah_ku_game/src/screens/loans_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/widgets/common.dart' show ringgit;

class LoanRepository extends GameRepository {
  LoanRepository() : super(supabaseEnabled: false);
  bool failSave = false;
  Completer<void>? saveBarrier;
  PlayerState? saved;

  @override
  Future<void> save(PlayerState state) async {
    await saveBarrier?.future;
    if (failSave) throw StateError('Offline');
    saved = state;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController controller;
  late LoanRepository repository;

  setUp(() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers.global'), (_) async => null);
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers.global/events'), (_) async => null);
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers'), (call) async {
      if (call.method == 'create') {
        final id = (call.arguments as Map)['playerId'];
        messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/audioplayers/events/$id'), (_) async => null);
      }
      return null;
    });
    repository = LoanRepository();
    controller = GameController(repository);
    controller.player = controller.engine.createPlayer('Test household', 30, HouseholdTier.B40).copyWith(monthlyIncome: 4000);
  });

  tearDown(() => controller.dispose());

  for (final lang in ['en', 'ms']) {
    final locale = Locale(lang);
    final s = lookupAppLocalizations(locale);
    final narrow = lang == 'ms';
    Future<void> showScreen(WidgetTester tester, Widget screen) async {
      await tester.binding.setSurfaceSize(Size(narrow ? 320 : 1150, 850));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: narrow ? ThemeData.dark() : ThemeData.light(),
        builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(narrow ? 1.3 : 1)),
            child: child!),
        home: screen,
      ));
      await tester.pumpAndSettle();
    }

    testWidgets('family housing description follows the switch in $lang', (tester) async {
      controller.player = controller.player!.copyWith(assets: const [], staysWithFamily: true);
      await showScreen(tester, Scaffold(body: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => AssetsScreen(controller: controller))));
      await tester.tap(find.text(s.householdArrangements));
      await tester.pumpAndSettle();
      expect(find.text(s.familyShelterHint), findsOneWidget);
      for (final staying in [false, true]) {
        await tester.ensureVisible(find.text(s.familyShelter));
        await tester.tap(find.text(s.familyShelter));
        await tester.pumpAndSettle();
        expect(controller.player!.lacksShelter, !staying);
        expect(find.text(s.familyShelterHint), staying ? findsOneWidget : findsNothing);
        expect(find.text(s.familyShelterOff), staying ? findsNothing : findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('loan totals include PTPTN and final car payment, exclude rent in $lang', (tester) async {
      var loan = personalLoanOffers[1].quote(200000, 7, 1);
      for (var i = 2; i <= 70; i++) {
        loan = loan.afterMonth(i);
      }
      controller.player = controller.player!.copyWith(
        month: 71, loans: [loan], education: const Education(debt: 500),
        assets: const [
          OwnedAsset(
            id: 'car', name: 'Kereta Kompak', type: ProductType.car,
            purchasePrice: 4000, resaleValue: 2000, remainingBalance: 90,
            monthlyPayment: 350, paymentPlan: PaymentPlan.instalment, icon: 'sedan',
          ),
          OwnedAsset(
            id: 'home', name: 'Test home', type: ProductType.home,
            purchasePrice: 0, resaleValue: 0, remainingBalance: 0,
            monthlyPayment: 600, paymentPlan: PaymentPlan.rent, icon: 'flat',
          ),
        ],
      );
      await showScreen(tester, LoansScreen(controller: controller));
      expect(find.text(ringgit(loan.paymentDue(71) + 150 + 90)), findsOneWidget);
      expect(find.text(ringgit(loan.remainingBalance + 500 + 90)), findsOneWidget);
      expect(find.text(s.ofPaymentsRemaining('15', '84')), findsOneWidget);
      expect(find.textContaining('82%'), findsOneWidget);
      expect(find.text(s.loanClosed), findsNothing);
      await tester.ensureVisible(find.text(s.loanBreakdown));
      await tester.tap(find.text(s.loanBreakdown));
      await tester.pumpAndSettle();
      expect(find.text(ringgit(200000)), findsOneWidget);
      await tester.ensureVisible(find.text(s.loanOptions));
      await tester.tap(find.text(s.loanOptions));
      await tester.pumpAndSettle();
      expect(find.text(s.reviewLoan), findsNothing);
      expect(find.text(s.loanMinIncome), findsNWidgets(personalLoanOffers.length));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('new loan shows the balance before its first payment is due', (tester) async {
    final loan = personalLoanOffers.first.quote(5000, 2, 1);
    controller.player = controller.player!.copyWith(month: 1, loans: [loan], assets: const []);
    await tester.pumpWidget(MaterialApp(home: LoansScreen(controller: controller)));
    final s = lookupAppLocalizations(const Locale('en'));
    expect(find.text(ringgit(0)), findsOneWidget);
    expect(find.text(ringgit(loan.remainingBalance)), findsNWidgets(2));
    expect(find.text(s.firstPaymentDueAtTheEndOf('2')), findsOneWidget);
  });

  testWidgets('Bank opens loan comparison and accepts a quoted loan without a Spending shortcut', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: BudgetScreen(controller: controller))));
    await tester.scrollUntilVisible(find.text('Groceries'), 150, scrollable: find.byType(Scrollable));
    expect(find.text('View loans'), findsNothing);
    expect(find.text('Loans'), findsNothing);
    await tester.pumpWidget(MaterialApp(home: BankScreen(controller: controller)));
    await tester.ensureVisible(find.text('Personal loans'));
    await tester.tap(find.text('Personal loans'));
    await tester.pumpAndSettle();
    expect(find.text('Personal loans'), findsOneWidget);
    await tester.ensureVisible(find.text('Review loan').first);
    await tester.tap(find.text('Review loan').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Flat rate · 8.00%'), findsOneWidget);
    expect(find.textContaining('Total repayment · RM 5,800.00'), findsOneWidget);
    final balance = controller.player!.bankBalance;
    await tester.ensureVisible(find.text('Take this loan'));
    await tester.tap(find.text('Take this loan'));
    await tester.pumpAndSettle();
    expect(controller.player!.bankBalance, money(balance + 5000));
    expect(controller.player!.loans.length, 1);
    expect(repository.saved!.loans.length, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('under-18 loan options are locked', (tester) async {
    controller.player = controller.engine.createPlayer('Teen', 17, HouseholdTier.B40);
    await tester.pumpWidget(MaterialApp(home: LoansScreen(controller: controller)));
    expect(find.text('Loans unlock at age 18'), findsOneWidget);
    expect(find.text('Review loan'), findsNothing);
    expect(await controller.takeLoan('cimb', 5000, 2), isNotNull);
    expect(controller.player!.loans, isEmpty);
  });

  testWidgets('financing payoff requires confirmation and preserves the home', (tester) async {
    controller.player = controller.player!.copyWith(
      bankBalance: 1000,
      assets: const [
        OwnedAsset(
          id: 'home', name: 'Test home', type: ProductType.home,
          purchasePrice: 8000, resaleValue: 6000, remainingBalance: 900,
          monthlyPayment: 250, paymentPlan: PaymentPlan.instalment, icon: 'flat',
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp(home: LoansScreen(controller: controller)));
    await tester.tap(find.text('Settle debt early'));
    await tester.pumpAndSettle();
    expect(find.text('Bank balance after settlement: RM 100.00'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(controller.player!.bankBalance, 1000);

    await tester.tap(find.text('Settle debt early'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pay RM 900.00'));
    await tester.pumpAndSettle();
    expect(repository.saved!.bankBalance, 100);
    expect(repository.saved!.currentHome!.remainingBalance, 0);
    expect(repository.saved!.earlyDebtSettlements, 900);
    expect(controller.engine.endMonth(repository.saved!).result.assetPayments, 0);
    expect(find.text('Fully paid'), findsOneWidget);
  });

  test('under-18 asset financing is rejected through the purchase API', () {
    controller.player = controller.engine.createPlayer('Teen', 17, HouseholdTier.B40).copyWith(bankBalance: 10000);
    const car = ShopItem(id: 'car', name: 'Car', type: ProductType.car, price: 5000, monthlyPayment: 100, description: '', icon: 'sedan', allowedPlans: [
      PaymentPlan.instalment
    ]);
    final balance = controller.player!.bankBalance;
    expect(controller.buy(car, PaymentPlan.instalment), isNotNull);
    expect(controller.player!.bankBalance, balance);
    expect(controller.player!.assets, isEmpty);
  });

  test('a repeated request while saving cannot credit the proceeds twice', () async {
    repository.saveBarrier = Completer<void>();
    final balance = controller.player!.bankBalance;
    final first = controller.takeLoan('cimb', 5000, 2);
    expect(controller.loanSaving, isTrue);
    expect(await controller.takeLoan('hlb', 5000, 2), isNotNull);
    repository.saveBarrier!.complete();
    expect(await first, isNull);
    expect(controller.player!.bankBalance, money(balance + 5000));
    expect(controller.player!.loans.length, 1);
  });

  test('retrying a failed save preserves one loan and one credit', () async {
    repository.failSave = true;
    final balance = controller.player!.bankBalance;
    await controller.takeLoan('cimb', 5000, 2);
    expect(controller.loanSaveError, isNotNull);
    expect(controller.player!.bankBalance, money(balance + 5000));
    repository.failSave = false;
    await controller.saveLoanProgress();
    expect(controller.loanSaveError, isNull);
    expect(repository.saved!.loans.length, 1);
    expect(repository.saved!.bankBalance, money(balance + 5000));
  });

  testWidgets('loan comparison wraps at a narrow screen width', (tester) async {
    tester.view.physicalSize = const Size(320, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(home: LoansScreen(controller: controller)));
    await tester.scrollUntilVisible(find.text('Harmoni Bank Personal Loan / Financing-i'), 200);
    expect(tester.takeException(), isNull);
  });
}
