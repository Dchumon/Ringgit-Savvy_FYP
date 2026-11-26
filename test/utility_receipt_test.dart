import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/cpi_pricing.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/widgets/utility_receipt.dart';
import 'home_fixture.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController controller;
  setUp(() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => Directory.systemTemp.path,
    );
    for (final channel in [
      'xyz.luan/audioplayers.global',
      'xyz.luan/audioplayers.global/events'
    ]) {
      messenger.setMockMethodCallHandler(MethodChannel(channel), (_) async => null);
    }
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers'), (call) async {
      if (call.method == 'create') {
        final id = (call.arguments as Map)['playerId'];
        messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/audioplayers/events/$id'), (_) async => null);
      }
      if (call.method == 'setSourceUrl') {
        final id = (call.arguments as Map)['playerId'];
        await messenger.handlePlatformMessage(
          'xyz.luan/audioplayers/events/$id',
          const StandardMethodCodec().encodeSuccessEnvelope({
            'event': 'audio.onPrepared',
            'value': true
          }),
          (_) {},
        );
      }
      return null;
    });
    controller = GameController(GameRepository(supabaseEnabled: false));
    controller.guestMode = true;
    controller.player = controller.engine.createPlayer('Household', 30, HouseholdTier.B40).copyWith(bankBalance: 500, assets: const [testHome]);
  });
  tearDown(() => controller.dispose());

  test('no residence has no bill, target or utility checkout', () async {
    controller.player = controller.player!.copyWith(assets: const [],
        utilityReceiptLines: const {'Electricity': 100, 'Water': 30, 'Cooking gas': 20});
    expect(controller.utilityBillOutstanding, 0);
    expect(controller.engine.essentialTargetsFor(controller.player!),
        isNot(contains(ProductType.utilities)));
    const electricity = ShopItem(id: 'electricity_bill', name: 'Electricity Bill',
        type: ProductType.utilities, price: 100, description: '', icon: '');
    expect(controller.buy(electricity, PaymentPlan.once), isNotNull);
    final balance = controller.player!.bankBalance;
    controller.payUtilityReceipt();
    expect(controller.player!.bankBalance, balance);
    await controller.endMonth();
    expect(controller.player!.month, 2);
  });

  test('renting the RM450 room sets its fees and removing it clears the bill', () {
    controller.player = controller.player!.copyWith(assets: const [], bankBalance: 2000);
    const room = ShopItem(id: 'rental_room', name: 'Rental Room', type: ProductType.home,
        price: 0, monthlyPayment: 450, description: '', icon: 'condo',
        allowedPlans: [PaymentPlan.rent]);
    expect(controller.buy(room, PaymentPlan.rent), isNull);
    expect(controller.player!.utilityLines, {'Electricity': 45, 'Water': 10, 'Cooking gas': 5});
    const electricity = ShopItem(id: 'electricity_bill', name: 'Electricity Bill',
        type: ProductType.utilities, price: 100, description: '', icon: '', cpiDivision: '04');
    expect(controller.pricedItem(electricity).price, 45);
    expect(controller.utilityBillOutstanding, 60);
    controller.payUtilityReceipt();
    expect(controller.player!.bankBalance, 1490);
    controller.payUtilityReceipt();
    expect(controller.player!.bankBalance, 1490);
    controller.player = PlayerState.fromJson(controller.player!.toJson());
    expect(controller.utilityBillOutstanding, 0);
    controller.sellAsset(controller.player!.currentHome!.id);
    expect(controller.player!.utilityLines, isEmpty);
  });

  test('moving uses the current home and frozen CPI with prior payments credited', () {
    controller.player = controller.player!.copyWith(bankBalance: 2000000,
        cpiFactors: const {'04': 1.1},
        purchaseSpending: const {'Utilities': 60},
        utilityReceiptLines: const {'Electricity': 999});
    const home = ShopItem(id: 'bungalow', name: 'Banglo Mewah', type: ProductType.home,
        price: 1450000, description: '', icon: 'bungalow', allowedPlans: [PaymentPlan.full]);
    expect(controller.buy(home, PaymentPlan.full), isNull);
    expect(controller.player!.utilityLines['Electricity'], 275);
    expect(controller.utilityBillTotal, 374);
    expect(controller.utilityBillOutstanding, 314);
    controller.sellAsset(controller.player!.currentHome!.id);
    expect(controller.utilityBillTotal, 165);
  });

  test('unpaid receipt prevents month advancement', () async {
    await expectLater(controller.endMonth(), throwsStateError);
    expect(controller.player!.month, 1);
    expect(controller.spendingHistory, isEmpty);
  });

  test('partial payments are credited and settling twice charges once', () {
    controller.player = controller.player!.copyWith(
      purchaseSpending: const {
        'Utilities': 100
      },
    );
    expect(controller.utilityBillOutstanding, 50);
    controller.payUtilityReceipt();
    controller.payUtilityReceipt();
    expect(controller.player!.bankBalance, 450);
    expect(controller.player!.purchaseSpending['Utilities'], 150);
    expect(controller.utilityBillOutstanding, 0);
    final restored = PlayerState.fromJson(controller.player!.toJson());
    controller.player = restored;
    expect(controller.utilityBillOutstanding, 0);
    controller.player = restored.copyWith(month: 2, purchaseSpending: const {});
    expect(controller.utilityBillOutstanding, 150);
  });

  test('mandatory payment can settle with insufficient funds', () {
    controller.player = controller.player!.copyWith(bankBalance: 20);
    controller.payUtilityReceipt();
    expect(controller.player!.bankBalance, -130);
    expect(controller.utilityBillOutstanding, 0);
  });

  test('minors are exempt', () {
    controller.player = controller.engine.createPlayer('Teen', 17, HouseholdTier.B40);
    final before = controller.player!.bankBalance;
    controller.payUtilityReceipt();
    expect(controller.utilityBillOutstanding, 0);
    expect(controller.player!.bankBalance, before);
  });

  test('checkout charges the same CPI quotation and credits receipt', () {
    controller.player = controller.player!.copyWith(cpiMonth: '2026-10-01', cpiFactors: const {
      '04': 1.05
    });
    const item = ShopItem(id: 'electricity_bill', name: 'Electricity Bill', type: ProductType.utilities, price: 100, description: '', icon: '', cpiDivision: '04');
    expect(controller.pricedItem(item).price, 105);
    expect(controller.buy(item, PaymentPlan.once), isNull);
    expect(controller.player!.bankBalance, 395);
    expect(controller.utilityBillOutstanding, 52.5);
    controller.payUtilityReceipt();
    expect(controller.player!.bankBalance, 342.5);
    expect(controller.player!.purchaseSpending['Utilities'], 157.5);
    expect(controller.utilityBillOutstanding, 0);
  });

  test('monthly close freezes next snapshot without rewriting old spending', () async {
    controller.cpiData = CpiData.fromRows([
      for (final code in cpiDivisions)
        {
          'date': cpiBaseMonth,
          'division': code,
          'index': 100
        },
      for (final code in cpiDivisions)
        {
          'date': '2026-10-01',
          'division': code,
          'index': 110
        },
    ]);
    controller.payUtilityReceipt();
    await controller.endMonth();
    expect(controller.spendingHistory.first.expenses['Utilities'], 150);
    expect(controller.player!.month, 2);
    expect(controller.player!.cpiMonth, '2026-10-01');
    expect(controller.utilityBillOutstanding, 165);
  });

  testWidgets('receipt renders CPI lines and changes to paid after payment', (tester) async {
    tester.view.physicalSize = const Size(360, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    controller.player = controller.player!.copyWith(cpiMonth: '2026-10-01', cpiFactors: const {
      '04': 1.05
    });
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: AnimatedBuilder(
      animation: controller,
      builder: (_, __) => ListView(children: [
        UtilityReceipt(controller: controller)
      ]),
    ))));
    expect(find.textContaining('DOSM CPI: 2026-10'), findsOneWidget);
    expect(find.text('PAYMENT REQUIRED', findRichText: true), findsNothing);
    expect(find.textContaining('PAYMENT REQUIRED'), findsOneWidget);
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    expect(find.text('Paid'), findsOneWidget);
    expect(controller.utilityBillOutstanding, 0);
    expect(tester.takeException(), isNull);
  });
}
