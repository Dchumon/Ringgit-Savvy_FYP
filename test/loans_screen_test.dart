import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/budget_screen.dart';
import 'package:rumah_ku_game/src/screens/loans_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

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

  testWidgets('Spending opens the loan comparison and accepts a quoted loan', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: BudgetScreen(controller: controller))));
    await tester.scrollUntilVisible(find.text('View loans').hitTestable(), 150, scrollable: find.byType(Scrollable));
    await tester.pumpAndSettle();
    await tester.tap(find.text('View loans'));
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
