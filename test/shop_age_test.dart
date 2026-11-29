import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final name in ['xyz.luan/audioplayers.global', 'xyz.luan/audioplayers.global/events']) {
      messenger.setMockMethodCallHandler(MethodChannel(name), (_) async => null);
    }
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers'), (call) async {
      if (call.method == 'create') {
        final id = (call.arguments as Map)['playerId'];
        messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/audioplayers/events/$id'), (_) async => null);
      }
      return null;
    });
  });

  test('under-18 catalog offers student purchases without household assets', () {
    final items = ShopScreen.catalogForAge(17);
    expect(items.any((item) => item.type == ProductType.home), isFalse);
    expect(items.any((item) => item.type == ProductType.car), isFalse);
    expect(items.any((item) => item.type == ProductType.utilities), isFalse);
    expect(
        items.map((item) => item.id),
        containsAll([
          'school_stationery',
          'school_backpack',
          'snack_pack',
          'mobile_data',
        ]));
    expect(items.map((item) => item.id).toSet().length, items.length);
  });

  test('homes and cars become available at 18', () {
    final items = ShopScreen.catalogForAge(18);
    expect(items.any((item) => item.type == ProductType.home), isTrue);
    expect(items.any((item) => item.type == ProductType.car), isTrue);
  });

  testWidgets('shop categories expose a draggable horizontal scrollbar',
      (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false));
    addTearDown(controller.dispose);
    controller.player =
        controller.engine.createPlayer('Player', 18, HouseholdTier.B40);
    await tester.pumpWidget(MaterialApp(home: Scaffold(
      body: ShopScreen(controller: controller),
    )));
    await tester.pumpAndSettle();

    final bar = find.byWidgetPredicate((widget) =>
        widget is Scrollbar &&
        widget.scrollbarOrientation == ScrollbarOrientation.bottom);
    final scroll = tester.widget<Scrollbar>(bar).controller!;
    expect(scroll.position.maxScrollExtent, greaterThan(0));
    final bounds = tester.getRect(bar);
    await tester.dragFrom(
        Offset(bounds.left + 35, bounds.bottom - 3), const Offset(500, 0));
    await tester.pumpAndSettle();
    expect(scroll.offset, greaterThan(0));

    scroll.jumpTo(scroll.position.maxScrollExtent);
    await tester.pumpAndSettle();
    final healthcare = find.widgetWithText(ChoiceChip, 'Healthcare');
    await tester.tap(healthcare);
    await tester.pumpAndSettle();
    expect(tester.widget<ChoiceChip>(healthcare).selected, isTrue);
  });

  test('minor cannot purchase or rent assets through the controller', () {
    final controller = GameController(GameRepository(supabaseEnabled: false));
    addTearDown(controller.dispose);
    controller.player = controller.engine.createPlayer('Student', 17, HouseholdTier.B40).copyWith(bankBalance: 2000000);
    final before = controller.player!;
    final assets = ShopScreen.catalogForAge(18).where((item) => item.type == ProductType.home || item.type == ProductType.car);
    for (final item in assets) {
      for (final plan in item.allowedPlans) {
        expect(controller.buy(item, plan), 'Homes and cars are available from age 18.');
        expect(identical(controller.player, before), isTrue);
      }
    }
  });
}
