import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/shopping_lessons.dart';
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

  testWidgets('shop search, category and price order work together', (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
    addTearDown(controller.dispose);
    controller.player = controller.engine.createPlayer('Shopper', 25, HouseholdTier.B40);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: ShopScreen(controller: controller)),
    ));
    final groceries = find.widgetWithText(ChoiceChip, 'Groceries');
    await tester.ensureVisible(groceries);
    await tester.pumpAndSettle();
    await tester.tap(groceries);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Catalogue order'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Price: high to low').last);
    await tester.pumpAndSettle();
    final grid = find.byType(SliverGrid);
    final pricedItems = find.descendant(of: grid, matching: find.textContaining('RM '));
    final prices = tester.widgetList<Text>(pricedItems)
        .map((text) => double.parse(text.data!.substring(3).replaceAll(',', '')))
        .toList();
    expect(prices.length, greaterThan(1));
    expect(prices, [...prices]..sort((a, b) => b.compareTo(a)));
    await tester.enterText(find.byType(TextField), '  RICE  ');
    await tester.pumpAndSettle();
    expect(find.descendant(of: grid, matching: find.text('Rice')), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'museum');
    await tester.pumpAndSettle();
    expect(find.text('No matching items. Try another search or category.'), findsOneWidget);
    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('No matching items. Try another search or category.'), findsNothing);
  });

  testWidgets('practice basket protects the reserve and never charges the player',
      (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
    addTearDown(controller.dispose);
    final initial =
        controller.engine.createPlayer('Student', 12, HouseholdTier.B40);
    controller.player = initial.copyWith(
      month: 3,
      quests: controller.engine.generateQuests(initial.tier, 12, month: 3),
    );
    bool completed() => controller.player!.quests
        .singleWhere((quest) => quest.id == ShoppingLesson.needs.id)
        .complete;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: ShopScreen(controller: controller)),
    ));
    await tester.tap(find.text('Try shopping quest'));
    await tester.pumpAndSettle();
    final dialog = find.byType(AlertDialog);
    Finder item(String name) => find.descendant(
          of: dialog,
          matching: find.widgetWithText(CheckboxListTile, name),
        );
    Future<void> tap(Finder target) async {
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    for (final name in [
      'School Stationery Set',
      'Packed Lunch Ingredients',
      'School Snack Pack',
    ]) {
      await tap(item(name));
    }
    await tap(find.text('Check answer'));
    expect(completed(), isFalse);
    await tap(item('School Snack Pack'));
    await tap(find.text('Check answer'));
    expect(completed(), isTrue);
    expect(controller.player!.bankBalance, initial.bankBalance);
    expect(controller.player!.purchases, isEmpty);
    final restored = PlayerState.fromJson(controller.player!.toJson());
    expect(controller.engine.restoreQuests(restored).last.progress, 1);
    final next = controller.engine.endMonth(restored).player;
    expect(next.quests.last.id, ShoppingLesson.unitPrice.id);
    expect(next.quests.last.complete, isFalse);
  });

  testWidgets('planning essentials previews spending before checkout',
      (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
    addTearDown(controller.dispose);
    controller.player = controller.engine
        .createPlayer('Player', 25, HouseholdTier.B40)
        .copyWith(bankBalance: 500, monthlyIncome: 400, cpiFactors: {'01': 1.1});
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: ShopScreen(controller: controller)),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Compare choices'));
    await tester.pumpAndSettle();
    expect(find.text('RM 30.80 this month · RM 28.00 base game price'),
        findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add suggested essentials'));
    await tester.pumpAndSettle();
    expect(controller.player!.purchaseTotal, 0);
    expect(controller.player!.bankBalance, 500);
    await tester.tap(find.text('Review basket · RM 228.00'));
    await tester.pumpAndSettle();
    expect(find.text('Groceries covered'), findsOneWidget);
    expect(find.text('Healthcare covered'), findsOneWidget);
    final forecast =
        find.text('Projected monthly net after scheduled bills: RM 172.00');
    final basketScroll = find.descendant(
      of: find.byType(BottomSheet),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(forecast, 100, scrollable: basketScroll);
    await tester.pumpAndSettle();
    expect(tester.getRect(basketScroll).contains(tester.getCenter(forecast)),
        isTrue);

    final checkout = find.text('Pay RM 228.00').hitTestable();
    expect(checkout, findsOneWidget);
    await tester.tap(checkout);
    await tester.pumpAndSettle();
    expect(controller.player!.bankBalance, 272);
    expect(controller.player!.purchases.map((line) => line.itemId),
        containsAll(['basket', 'clinic']));
    expect(find.text('Review basket · RM 228.00'), findsNothing);
  });

  test('an unaffordable basket leaves spending and purchases untouched', () {
    final controller = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
    addTearDown(controller.dispose);
    final before = controller.engine
        .createPlayer('Player', 25, HouseholdTier.B40)
        .copyWith(bankBalance: 150);
    controller.player = before;
    final catalogue = ShopScreen.catalogForAge(before.age);
    final groceries = catalogue.firstWhere((item) => item.id == 'basket');
    final clinic = catalogue.firstWhere((item) => item.id == 'clinic');

    expect(controller.buyBasket({groceries: 1, clinic: 1}),
        'Not enough bank balance for this payment.');
    expect(controller.player, same(before));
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
