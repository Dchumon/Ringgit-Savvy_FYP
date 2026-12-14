import 'dart:convert';
import 'package:rumah_ku_game/src/widgets/shop_product.dart';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shell_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/widgets/shop_street.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const quiet = LifeEvent('Quiet month', '', 0, 'sparkles');
  late GameController c;
  late PlayerState p;
  final engine = GameEngine(random: Random(101));
  ShopItem item(String id) =>
      ShopScreenState.catalog.singleWhere((i) => i.id == id);
  PlayerState reload(PlayerState state) =>
      PlayerState.fromJson(jsonDecode(jsonEncode(state.toJson())));
  setUp(() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in [
      'audioplayers.global',
      'audioplayers.global/events',
      'audioplayers'
    ]) {
      messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/$channel'),
          (call) async {
        if (call.method == 'create') {
          final id = call.arguments['playerId'];
          messenger.setMockMethodCallHandler(
              MethodChannel('xyz.luan/audioplayers/events/$id'),
              (_) async => null);
        }
        return null;
      });
    }
    p = engine.createPlayer('A', 25, HouseholdTier.B40).copyWith(
        bankBalance: 5000,
        monthlyIncome: 3000,
        quests: const [],
        purchaseSpending: const {'Groceries': 130, 'Healthcare': 85});
    c = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true
      ..player = p;
  });
  tearDown(() => c.dispose());

  testWidgets(
      'compare CPI prices on phone and tablet, swap both bags and pay once',
      (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final (width, locale) in [(320.0, 'ms'), (760.0, 'en')]) {
      c.player = p.copyWith(
          bankBalance: 100,
          purchaseSpending: const {},
          cpiFactors: const {'01': 1.10},
          quests: [Quest.priceComparison(false)]);
      await tester.binding.setSurfaceSize(Size(width, 740));
      await tester.pumpWidget(MaterialApp(
          key: ValueKey(locale),
          theme: locale == 'ms' ? ThemeData.dark() : ThemeData.light(),
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: ShopScreen(controller: c))));
      await tester.pumpAndSettle();
      final s = appStrings(tester.element(find.byType(ShopScreen)));
      Future<void> tap(Finder button) async {
        await tester.ensureVisible(button);
        await tester.pumpAndSettle();
        await tester.tap(button);
        await tester.pumpAndSettle();
      }

      await tap(find.text('Seri Pagi'));
      await tap(find.byKey(const ValueKey('compare-rice')));
      expect(find.text(s.shelfVersus), findsOneWidget);
      expect(find.text('RM 5.06 / kg'), findsOneWidget);
      expect(find.text('RM 6.16 / kg'), findsOneWidget);
      expect(c.player!.xp, 40);
      expect(c.player!.bankBalance, 100);
      await tap(find.byKey(const ValueKey('pick-rice')));
      await tap(find.byKey(const ValueKey('add-rice')));
      await tap(find.text(s.shopReviewBasket('RM 61.60')));
      await tap(find.byKey(const ValueKey('swap-rice')));
      expect(find.text(s.shopCheckout('RM 50.60')), findsOneWidget);
      expect(c.player!.purchases, isEmpty);
      await tap(find.text(s.shopCheckout('RM 50.60')));
      expect(c.player!.purchases.single.itemId, 'value_rice');
      expect(c.player!.purchases.single.quantity, 2);
      expect(c.player!.bankBalance, closeTo(49.4, .001));
      expect(c.player!.xp, 40);
      expect(tester.takeException(), isNull);
    }
  });

  test(
      'comparison candidates respect age and never mix purchase prices with rent',
      () {
    for (final age in [15, 25]) {
      final catalog = ShopScreen.catalogForAge(age);
      for (final current in catalog) {
        final candidates = comparisonOptions(current, catalog, c.pricedItem);
        expect(candidates, isNot(contains(current)));
        for (final alternative in candidates) {
          expect(catalog, contains(alternative));
          expect(current.price == 0, alternative.price == 0);
          expect(current.canAddToBasket, alternative.canAddToBasket);
        }
        final prices =
            candidates.map((it) => shelfPrice(c.pricedItem(it))).toList();
        expect(prices, orderedEquals([...prices]..sort()));
      }
    }
  });

  test(
      'each product has one storefront and new items have distinct illustrations',
      () {
    for (final age in [15, 25]) {
      final catalogue = ShopScreen.catalogForAge(age);
      for (final product in catalogue) {
        expect(StreetShop.values.where((shop) => shop.stocks(product)),
            hasLength(1),
            reason: product.id);
      }
      for (final shop in [
        StreetShop.workshop,
        StreetShop.thrift,
        StreetShop.leisure
      ]) {
        expect(catalogue.where(shop.stocks).length, greaterThanOrEqualTo(3));
      }
    }
    expect(townProducts.map((i) => i.imageAsset).toSet(), hasLength(12));
  });

  test('all 5 kg packs satisfy the same need at different CPI-adjusted prices',
      () {
    final prices = <double>[];
    for (final id in ['value_rice', 'rice', 'premium_rice']) {
      c.player = p
          .copyWith(purchaseSpending: const {}, cpiFactors: const {'01': 1.10});
      expect(c.buy(item(id), PaymentPlan.once, quantity: 2), isNull);
      prices.add(c.player!.purchaseTotal);
      expect(engine.essentialCredit(c.player!, ProductType.groceries),
          closeTo(61.6, .001));
    }
    expect(prices, [50.6, 61.6, 92.4]);
  });

  test('wellbeing benefits are bounded, survive reload and follow refunds', () {
    expect(
        c.buyBasket(
            {item('tofu'): 5, item('fresh_fruit'): 1, item('karaoke'): 1}),
        isNull);
    c.player = reload(c.player!);
    expect(c.player!.shopEffect, (health: 2, stress: -2, joy: 4));
    final plain = engine.endMonth(p, resolvedEvent: quiet).player.wellbeing;
    final result = engine.endMonth(c.player!, resolvedEvent: quiet).player;
    expect(result.wellbeing.toJson(),
        plain.adjust(health: 2, stress: -2, joy: 4).toJson());
    expect(result.shopEffect, noChange);
    expect(c.removePurchase(c.player!.purchases.first, 4), isNull);
    expect(c.player!.shopEffect.health, 2);
    expect(c.removePurchase(c.player!.purchases.first, 1), isNull);
    expect(c.player!.shopEffect.health, 1);
    expect(shoppingBenefits(ShopScreenState.catalog.map((i) => i.id)),
        (health: 4, stress: -4, joy: 4));
  });

  test(
      'premium rice counts towards comparison and the third pack gives no extra XP',
      () {
    c.player = p.copyWith(quests: [Quest.priceComparison(false)]);
    c.recordCatalogView(item('premium_rice'));
    c.recordCatalogView(item('premium_rice'));
    expect(c.player!.quests.single.progress, 1);
    c.recordCatalogView(item('value_rice'));
    expect(c.player!.xp, 40);
    c.recordCatalogView(item('rice'));
    expect(c.player!.xp, 40);
  });

  test('a thrift backpack satisfies the school quest until refunded', () {
    c.player = engine
        .createPlayer('Teen', 16, HouseholdTier.B40)
        .copyWith(bankBalance: 100, quests: const [
      Quest(
          id: 'school_ready',
          title: 'School',
          description: '',
          target: 1,
          rewardXp: 50)
    ]);
    expect(c.buy(item('used_backpack'), PaymentPlan.once), isNull);
    expect(engine.currentQuests(c.player!).single.complete, isTrue);
    c.removePurchase(c.player!.purchases.single, 1);
    expect(engine.currentQuests(c.player!).single.complete, isFalse);
  });

  test(
      'laptop quotes match the shop, each follow-up survives reload and expires once',
      () {
    final before = p.copyWith(cpiFactors: const {'08': 1.1});
    c.player = before;
    final event = engine.laptopEvent(before);
    expect(event.choices.map((o) => o.cost), [
      c.pricedItem(item('laptop_repair')).price,
      c.pricedItem(item('used_laptop')).price,
      1980,
      0
    ]);
    for (final (index, effect) in [
      FollowUp.repaired,
      FollowUp.secondHand,
      FollowUp.warranty,
      FollowUp.postponed
    ].indexed) {
      final first =
          engine.endMonth(before, resolvedEvent: event.resolve(index));
      expect(
          first.result.balanceChange,
          closeTo(
              engine.projectedShoppingNet(before) - event.choices[index].cost,
              .01));
      final next = reload(first.player);
      expect(next.pendingEffect, effect);
      final closed = engine.endMonth(next, resolvedEvent: quiet);
      expect(closed.result.balanceChange,
          closeTo(engine.projectedShoppingNet(next), .01));
      expect(closed.player.bankBalance,
          closeTo(next.bankBalance + next.monthlyIncome - effect.cost, .01));
      final history = SpendingMonth.fromResult(next, closed.result);
      expect(history.expenses['Previous event'] ?? 0, effect.cost);
      expect(closed.player.pendingEffect, FollowUp.none);
      expect(
          engine
              .endMonth(closed.player, resolvedEvent: quiet)
              .result
              .actualExpenses,
          isNot(contains('Previous event')));
    }
    expect(PlayerState.fromJson(p.toJson()..remove('pendingEffect')).dueEffect,
        FollowUp.none);
  });

  test(
      'a postponed laptop can be fixed by either shop and a refund restores the callout',
      () {
    final student =
        p.copyWith(education: const Education(path: LifePath.degree));
    expect(
        engine.laptopEvent(student).resolve(3).followUp, FollowUp.studyDelay);
    for (final id in ['used_laptop', 'laptop_repair']) {
      c.player = p.copyWith(pendingEffect: FollowUp.studyDelay);
      expect(engine.projectedShoppingNet(c.player!), 3000 - 215 - 240);
      final forecast = engine.projectedShoppingNet(c.player!,
          basketIds: [id], basketTotal: item(id).price);
      c.buyBasket({item(id): 1});
      c.player = reload(c.player!);
      expect(c.player!.dueEffect, FollowUp.settled);
      expect(
          engine.endMonth(c.player!, resolvedEvent: quiet).result.balanceChange,
          forecast);
      c.removePurchase(c.player!.purchases.single, 1);
      expect(engine.projectedShoppingNet(c.player!), 3000 - 215 - 240);
      expect(c.player!.dueEffect, FollowUp.studyDelay);
    }
  });

  test(
      'a new fridge decision replaces the previous effect only after charging it',
      () {
    final before = p.copyWith(pendingEffect: FollowUp.secondHand);
    final event = Iterable.generate(200, (_) => engine.rollEvent(before))
        .firstWhere((e) => e.title == 'Appliance repair');
    expect(event.resolve(0).followUp, FollowUp.fridgeFixed);
    final close = engine.endMonth(before, resolvedEvent: event.resolve(1));
    expect(close.result.actualExpenses['Previous event'], 60);
    expect(close.player.pendingEffect, FollowUp.fridgeWait);
    expect(engine.projectedShoppingNet(close.player), 2982);
  });

  testWidgets(
      'shop directory, repair and checkout fit Malay phone and English desktop',
      (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final (width, locale) in [(320.0, 'ms'), (1100.0, 'en')]) {
      c.player = p.copyWith(pendingEffect: FollowUp.postponed);
      await tester.binding.setSurfaceSize(Size(width, 740));
      await tester.pumpWidget(MaterialApp(
          key: ValueKey(locale),
          locale: Locale(locale),
          theme: locale == 'ms' ? ThemeData.dark() : ThemeData.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: ShopScreen(controller: c))));
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(ShopScreen));
      final s = appStrings(context);
      for (final product in townProducts) {
        expect(
            translate(context, product.name) == product.name, locale == 'en');
        expect(translate(context, product.description) == product.description,
            locale == 'en');
      }
      await tester.tap(find.byTooltip(s.townDirectory));
      await tester.pumpAndSettle();
      final workshop = find.text('Bengkel Maju').last;
      await tester.ensureVisible(workshop);
      await tester.tap(workshop);
      await tester.pumpAndSettle();
      final add = find.byKey(const ValueKey('add-laptop_repair'));
      await tester.ensureVisible(add);
      await tester.tap(add);
      await tester.pumpAndSettle();
      await tester
          .tap(find.widgetWithIcon(FilledButton, Icons.shopping_cart_outlined));
      await tester.pumpAndSettle();
      expect(find.text(s.townAvoid), findsOneWidget);
      await tester.tap(find.byIcon(Icons.payments_outlined).last);
      await tester.pumpAndSettle();
      expect(c.player!.dueEffect, FollowUp.settled);
      expect(c.player!.bankBalance, 4820);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets(
      'narrow event dialog previews consequences before confirming a choice',
      (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.binding.setSurfaceSize(const Size(340, 740));
    await tester.pumpWidget(MaterialApp(
        home: ShellScreen(
            controller: c,
            practiceEvent: engine.laptopEvent(p),
            onPracticeMonthEnded: (_, result) async {})));
    await tester.pumpAndSettle();
    final end = find.text('End month & calculate results');
    await tester.ensureVisible(end);
    await tester.tap(end);
    await tester.pumpAndSettle();
    final delay = find.byKey(const ValueKey('scenario-choice-3'));
    expect(find.text('Next month'), findsNWidgets(4));
    expect(find.textContaining('Projected monthly net '), findsNWidgets(5));
    await tester.ensureVisible(delay);
    await tester.pumpAndSettle();
    await tester.tap(delay);
    await tester.pumpAndSettle();
    expect(c.player!.pendingEffect, FollowUp.postponed);
    expect(tester.takeException(), isNull);
  });
}
