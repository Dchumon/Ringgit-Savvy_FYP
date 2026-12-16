import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/airport_screen.dart';
import 'package:rumah_ku_game/src/screens/quests_screen.dart';
import 'package:rumah_ku_game/src/screens/quest_challenge.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController c;
  const flight = ReturnFlight(FlightRoute.langkawi, Cabin.economy);
  PlayerState reload(PlayerState p) =>
      PlayerState.fromJson(jsonDecode(jsonEncode(p.toJson())));
  Quest quest(String id) => c.player!.quests.firstWhere((q) => q.id == id);
  setUp(() {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final suffix in ['.global', '.global/events', '']) {
      messenger.setMockMethodCallHandler(
          MethodChannel('xyz.luan/audioplayers$suffix'), (call) async {
        if (call.method == 'create') {
          final id = (call.arguments as Map)['playerId'];
          messenger.setMockMethodCallHandler(
              MethodChannel('xyz.luan/audioplayers/events/$id'),
              (_) async => null);
        }
        return null;
      });
    }
    c = GameController(GameRepository(supabaseEnabled: false))
      ..guestMode = true;
    final player = c.engine
        .createPlayer('Travel', 29, HouseholdTier.B40)
        .copyWith(
            householdSize: 3,
            monthlyIncome: 5500,
            bankBalance: 5000,
            quests: [
          for (final id in ['compare_flights', 'travel_budget', 'transit_plan'])
            Quest(id: id, title: id, description: '', target: 1, rewardXp: 0)
        ]);
    c.player = player.copyWith(quests: c.engine.restoreQuests(player));
  });
  tearDown(() => c.dispose());
  test('all nine return fares use the current CPI and stable ticket IDs', () {
    final ids = <String>{};
    c.player = c.player!.copyWith(cpiFactors: const {'07': 1.07123});
    for (final r in FlightRoute.values) {
      for (final cabin in Cabin.values) {
        final f = ReturnFlight(r, cabin);
        expect(ids.add(f.id), isTrue);
        expect(ReturnFlight.lookup(f.id)!.route, r);
        expect(f.price(c.player!, 3), money(c.pricedItem(f.ticket).price * 3));
      }
    }
    expect(ids.length, 9);
    expect(flight.price(c.player!, 3), 771.3);
  });
  test(
      'purchase, save and partial refund retain the original fare and one wellbeing benefit',
      () {
    final before = c.player!;
    expect(c.buy(flight.ticket, PaymentPlan.once, quantity: 3), isNull);
    expect(c.player!.bankBalance, 4280);
    expect(c.player!.purchaseSpending['Services'], 720);
    expect(quest('transit_plan').progress, 0);
    expect(c.player!.shopEffect, flight.benefit);
    c.player = reload(c.player!).copyWith(cpiFactors: const {'07': 2.0});
    expect(c.removePurchase(c.player!.bookedTrip!, 1), isNull);
    expect(c.player!.bankBalance, 4520);
    expect(c.player!.purchaseTotal, 480);
    expect(c.player!.shopEffect, flight.benefit);
    expect(c.removePurchase(c.player!.bookedTrip!, 2), isNull);
    expect(c.player!.bankBalance, before.bankBalance);
    expect(c.player!.purchaseTotal, 0);
    expect(c.player!.bookedTrip, isNull);
    expect(c.player!.shopEffect, noChange);
  });
  test('invalid, duplicate, underage and unaffordable bookings never charge',
      () {
    final original = c.player!;
    for (final qty in [-1, 0, 4]) {
      expect(c.buy(flight.ticket, PaymentPlan.once, quantity: qty), isNotNull);
    }
    expect(c.buy(flight.ticket, PaymentPlan.instalment), isNotNull);
    expect(c.player, same(original));
    c.player = original.copyWith(age: 17);
    expect(c.buy(flight.ticket, PaymentPlan.once), isNotNull);
    c.player = original.copyWith(bankBalance: 239.99);
    expect(c.buy(flight.ticket, PaymentPlan.once), isNotNull);
    expect(c.player!.purchases, isEmpty);
    c.player = original;
    expect(c.buy(flight.ticket, PaymentPlan.once), isNull);
    expect(
        c.buy(const ReturnFlight(FlightRoute.tokyo, Cabin.business).ticket,
            PaymentPlan.once),
        isNotNull);
    expect(c.player!.bankBalance, 4760);
  });
  test('closing the month includes the fare once and clears the itinerary', () {
    const quiet = LifeEvent('Quiet', '', 0, '');
    final before = c.player!;
    final baseline = c.engine.endMonth(before, resolvedEvent: quiet);
    expect(c.buy(flight.ticket, PaymentPlan.once), isNull);
    final paid = c.engine.endMonth(c.player!, resolvedEvent: quiet);
    expect(paid.result.actualExpenses['Services'], 240);
    expect(paid.result.balanceChange,
        closeTo(baseline.result.balanceChange - 240, .001));
    expect(paid.player.bankBalance,
        closeTo(baseline.player.bankBalance - 240, .001));
    expect(paid.player.bookedTrip, isNull);
    expect(paid.player.shopEffect, noChange);
  });
  test(
      'travel quest needs different routes, restores progress and costs nothing',
      () {
    final before = c.player!;
    c.reviewFlight(FlightRoute.tokyo);
    c.player = reload(c.player!);
    c.reviewFlight(FlightRoute.tokyo);
    expect(quest('compare_flights').progress, 1);
    c.reviewFlight(FlightRoute.kotaKinabalu);
    c.reviewFlight(FlightRoute.langkawi);
    expect(quest('compare_flights').progress, 2);
    expect(c.player!.bankBalance, before.bankBalance);
    expect(c.player!.purchases, isEmpty);
    expect(c.player!.xp, before.xp);
  });
  test('preview respects the remaining monthly shopping caps', () {
    final p = c.player!.copyWith(purchases: [
      for (final id in ['cinema_ticket', 'karaoke'])
        PurchaseLine(
            itemId: id,
            name: id,
            type: ProductType.entertainment,
            plan: PaymentPlan.once,
            unitPaid: 20,
            quantity: 1)
    ]);
    expect(flight.additionalEffect(p), noChange);
  });
  Future<void> tap(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await tester.pumpAndSettle();
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  for (final width in [320.0, 1024.0]) {
    testWidgets('Shop to airport, change ticket, cancel and confirm at $width',
        (tester) async {
      final narrow = width == 320;
      final locale = Locale(narrow ? 'ms' : 'en');
      final s = lookupAppLocalizations(locale);
      await tester.binding.setSurfaceSize(Size(width, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: narrow ? ThemeData.dark() : ThemeData.light(),
          builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(narrow ? 1.3 : 1)),
              child: child!),
          home: Scaffold(body: ShopScreen(controller: c))));
      await tester.pumpAndSettle();
      await tap(tester, find.byTooltip(s.townDirectory));
      await tap(tester, find.text(s.airTitle).last);
      expect(find.byType(AirportScreen), findsOneWidget);
      await tap(tester, find.text('Tokyo'));
      await tap(tester, find.text(s.airFirst));
      await tap(tester, find.text(s.airReview));
      expect(find.byKey(const ValueKey('confirm-flight')), findsNothing);
      await tap(tester, find.text(s.airBack));
      await tap(tester, find.text('Langkawi'));
      await tap(tester, find.text(s.airBusiness));
      await tap(tester, find.byTooltip(s.increasePurchaseQuantity));
      await tap(tester, find.text(s.airReview));
      await tap(tester, find.text(s.airBack));
      expect(c.player!.bankBalance, 5000);
      expect(quest('compare_flights').complete, isTrue);
      await tap(tester, find.text(s.airReview));
      await tap(tester, find.byKey(const ValueKey('confirm-flight')));
      expect(c.player!.bankBalance, 3640);
      expect(c.player!.bookedTrip!.quantity, 2);
      expect(c.player!.bookedTrip!.unitPaid, 680);
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets(
      'quest board opens airport and practice allows retry without payment',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: QuestsScreen(controller: c))));
    await tester.pumpAndSettle();
    await tap(tester, find.text('Open airport'));
    expect(find.byType(AirportScreen), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    showQuestChallenge(
        tester.element(find.byType(QuestsScreen)), c, quest('travel_budget'));
    await tester.pumpAndSettle();
    await tap(tester, find.text('RM 680'));
    expect(quest('travel_budget').complete, isFalse);
    await tap(tester, find.text('RM 240'));
    expect(quest('travel_budget').complete, isTrue);
    expect(c.player!.purchaseTotal, 0);
  });
}
