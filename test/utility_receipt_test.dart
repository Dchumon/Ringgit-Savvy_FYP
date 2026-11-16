import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController controller;
  setUp(() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in ['xyz.luan/audioplayers.global', 'xyz.luan/audioplayers.global/events']) {
      messenger.setMockMethodCallHandler(MethodChannel(channel), (_) async => null);
    }
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers'), (call) async {
      if (call.method == 'create') {
        final id = (call.arguments as Map)['playerId'];
        messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/audioplayers/events/$id'), (_) async => null);
      }
      return null;
    });
    controller = GameController(GameRepository(supabaseEnabled: false));
    controller.guestMode = true;
    controller.player = controller.engine
        .createPlayer('Household', 30, HouseholdTier.b40)
        .copyWith(bankBalance: 500);
  });
  tearDown(() => controller.dispose());

  test('unpaid receipt prevents month advancement', () async {
    await expectLater(controller.endMonth(), throwsStateError);
    expect(controller.player!.month, 1);
    expect(controller.spendingHistory, isEmpty);
  });

  test('partial payments are credited and settling twice charges once', () {
    controller.player = controller.player!.copyWith(
      purchaseSpending: const {'Utilities': 100},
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
    controller.player = controller.engine
        .createPlayer('Teen', 17, HouseholdTier.b40);
    final before = controller.player!.bankBalance;
    controller.payUtilityReceipt();
    expect(controller.utilityBillOutstanding, 0);
    expect(controller.player!.bankBalance, before);
  });
}
