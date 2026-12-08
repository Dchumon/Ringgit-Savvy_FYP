import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/screens/quests_screen.dart';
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

  testWidgets('quests adapt to phone and desktop and open the practice scenario',
      (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
    addTearDown(controller.dispose);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final player = controller.engine.createPlayer('Alex', 25, HouseholdTier.B40);
    controller.player = player;
    final quests = controller.engine.currentQuests(player);
    final first = find.text(quests[0].title);
    final second = find.text(quests[1].title);

    for (final width in [360.0, 1200.0]) {
      await tester.binding.setSurfaceSize(Size(width, 800));
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(body: QuestsScreen(controller: controller)),
      ));
      await tester.pumpAndSettle();
      expect(find.text('0 of ${quests.length} completed'), findsOneWidget);
      if (width == 360) {
        expect(tester.getTopLeft(second).dx, tester.getTopLeft(first).dx);
      } else {
        expect(tester.getTopLeft(second).dx, greaterThan(tester.getTopLeft(first).dx));
      }
      final action = find.text('Try shopping quest');
      await tester.ensureVisible(action);
      await tester.pumpAndSettle();
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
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
    await tester.tap(find.text('Seri Pagi'));
    await tester.pumpAndSettle();
    expect(find.text('Seri Pagi'), findsOneWidget);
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
    await tester.ensureVisible(find.text('Try shopping quest'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try shopping quest'));
    await tester.pumpAndSettle();
    final dialog = find.byType(AlertDialog);
    Finder item(String name) => find.descendant(
          of: dialog,
          matching: find.widgetWithText(CheckboxListTile, name),
        );
    Future<void> tap(Finder target) async {
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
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
    expect(next.quests.last.id, ShoppingLesson.allowance.id);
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

    await tester.tap(find.text('Your basket'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add suggested essentials'));
    await tester.pumpAndSettle();
    expect(controller.player!.purchaseTotal, 0);
    expect(controller.player!.bankBalance, 500);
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

    final search = find.byTooltip('Search shop items');
    await tester.ensureVisible(search);
    await tester.pumpAndSettle();
    await tester.tap(search);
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

  testWidgets('station, hospital and dealership open their own inventories with reduced motion', (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false))..guestMode = true;
    addTearDown(controller.dispose);
    controller.player = controller.engine.createPlayer('Traveller', 25, HouseholdTier.B40);
    await tester.pumpWidget(MaterialApp(home: MediaQuery(
      data: const MediaQueryData(disableAnimations: true),
      child: Scaffold(body: ShopScreen(controller: controller)))));
    for (final (building, product) in [
      ('Stesen Merpati', 'Bus Ticket'),
      ('Hospital Seri Bayu', 'First-aid Kit'),
      ('Motor Kenari', 'Used Compact Car'),
    ]) {
      final sign = find.text(building);
      final street = find.byWidgetPredicate((w) => w is Scrollable && w.axisDirection == AxisDirection.right);
      await tester.scrollUntilVisible(sign, 220, scrollable: street);
      await tester.pumpAndSettle();
      await tester.tap(sign);
      await tester.pumpAndSettle();
      expect(find.text(product), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('town comparison pays XP once before checkout and value rice covers the same need', (tester) async {
    final controller = GameController(GameRepository(supabaseEnabled: false))..guestMode = true;
    addTearDown(controller.dispose);
    final start = controller.engine.createPlayer('Shopper', 25, HouseholdTier.B40).copyWith(bankBalance: 500);
    controller.player = start;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: ListenableBuilder(listenable: controller,
      builder: (_, child) => ShopScreen(controller: controller)))));
    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }
    await tap(find.text('Compare prices · 0/2'));
    await tap(find.text('Compare prices · 0/2'));
    expect(find.textContaining('/ kg'), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    await tap(find.text('Compare prices · 1/2'));
    expect(controller.player!.xp, start.xp + 40);
    expect(controller.player!.purchaseTotal, 0);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    await tap(find.text('Value rice'));
    await tap(find.textContaining('Add to basket'));
    await tap(find.textContaining('Review basket'));
    expect(find.text('Groceries needs RM 102.00'), findsOneWidget);
    await tap(find.text('Pay RM 23.00'));
    expect(controller.player!.purchaseTotal, 23);
    expect(controller.player!.xp, start.xp + 40);
    final saved = PlayerState.fromJson(controller.player!.toJson());
    final restored = controller.engine.restoreQuests(saved);
    expect(restored.singleWhere((q) => q.paidOnCompletion).complete, isTrue);
    final closed = controller.engine.endMonth(saved.copyWith(quests: restored),
        resolvedEvent: const LifeEvent('Quiet', '', 0, ''));
    expect(closed.player.xp, saved.xp + closed.result.xpGained);
    final without = controller.engine.endMonth(saved.copyWith(quests: restored.where((q) => !q.paidOnCompletion).toList()),
        resolvedEvent: const LifeEvent('Quiet', '', 0, ''));
    expect(closed.result.xpGained - 2 * closed.result.score, without.result.xpGained - 2 * without.result.score);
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
