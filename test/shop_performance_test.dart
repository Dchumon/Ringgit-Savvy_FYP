import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

class _CountPrices extends GameController {
  _CountPrices() : super(GameRepository(supabaseEnabled: false));
  int calls = 0;
  @override
  ShopItem pricedItem(ShopItem item) {
    calls++;
    return super.pricedItem(item);
  }
}

void main() {
  testWidgets('town rebuilds avoid pricing hidden products', (tester) async {
    final controller = _CountPrices()..guestMode = true;
    addTearDown(controller.dispose);
    final adult =
        controller.engine.createPlayer('Profile', 32, HouseholdTier.B40);
    controller.player = adult;
    Widget screen() =>
        MaterialApp(home: Scaffold(body: ShopScreen(controller: controller)));
    await tester.pumpWidget(screen());
    await tester.pumpAndSettle();
    controller.calls = 0;
    final timer = Stopwatch()..start();
    for (var i = 0; i < 40; i++) {
      controller.player = adult.copyWith(bankBalance: 5000.0 + i);
      await tester.pumpWidget(screen());
    }
    timer.stop();
    debugPrint(
        '40 town rebuilds: ${controller.calls} price requests, ${timer.elapsedMilliseconds} ms');
    expect(controller.calls, 0);
    await tester.tap(find.text('Seri Pagi').first);
    await tester.pumpAndSettle();
    expect(controller.calls, greaterThan(0));
    final priced = controller.calls;
    controller.player = adult.copyWith(bankBalance: 999);
    await tester.pumpWidget(screen());
    await tester.pumpAndSettle();
    expect(controller.calls, priced);
    controller.player = adult.copyWith(cpiFactors: const {'01': 1.20});
    await tester.pumpWidget(screen());
    await tester.pumpAndSettle();
    expect(controller.calls, greaterThan(priced));
    expect(find.text('RM 33.60'), findsWidgets);
  });
}
