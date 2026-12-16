import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

void main() {
  late GameController c;
  TestWidgetsFlutterBinding.ensureInitialized();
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
  });
  tearDown(() => c.dispose());
  Quest active() => c.player!.quests.singleWhere((q) => q.paidOnCompletion);
  void reload() {
    final saved =
        PlayerState.fromJson(jsonDecode(jsonEncode(c.player!.toJson())));
    c.player = saved.copyWith(quests: c.engine.restoreQuests(saved));
  }

  for (final age in [16, 26]) {
    test('age $age sees every price challenge once per cycle and earns XP once',
        () {
      final catalog = ShopScreen.catalogForAge(age);
      final base = c.engine.createPlayer('Player', age, HouseholdTier.M40);
      final seen = <String>[];
      var previous = <String>{};
      for (int m = 1; m <= 21; m++) {
        c.player = c.engine
            .startQuestMonth(base.copyWith(month: m), previous: previous);
        final q = active();
        final spec = PriceChallenge.lookup(q.id)!;
        expect(
            c.player!.quests
                .map((e) => e.id)
                .toSet()
                .intersection(spec.conflicts),
            isEmpty);
        if (m > 10) expect(q.id, seen[m - 11]);
        seen.add(q.id);
        expect(
            seen.skip(m > 10 ? m - 10 : 0).toSet(), hasLength(m > 10 ? 10 : m));
        final choices =
            catalog.where((i) => q.priceItems.contains(i.id)).toList();
        expect(choices.length, q.priceItems.length, reason: q.id);
        c.recordCatalogView(choices.first);
        reload();
        c.recordCatalogView(choices.first);
        expect(active().id, q.id);
        expect(active().progress, 1);
        expect(c.player!.xp, base.xp);
        c.recordCatalogView(choices.last);
        reload();
        for (final item in choices) {
          c.recordCatalogView(item);
        }
        expect(active().complete, isTrue);
        expect(c.player!.xp, base.xp + 40);
        expect(c.player!.bankBalance, base.bankBalance);
        expect(c.player!.purchases, isEmpty);
        for (final other in c.player!.quests
            .where((e) => {'compare', 'minor_compare'}.contains(e.id))) {
          expect(other.progress, 0);
        }
        previous = c.player!.quests.map((e) => e.id).toSet();
      }
    });
  }

  test('an older save keeps its rice progress and rotates after month-end', () {
    final base = c.engine.createPlayer('Player', 26, HouseholdTier.B40);
    c.player = base.copyWith(month: 10);
    c.recordCatalogView(
        ShopScreenState.catalog.singleWhere((i) => i.id == 'rice'));
    reload();
    expect(active().id, 'compare_pantry');
    expect(active().progress, 1);
    c.player = c.engine
        .endMonth(c.player!, resolvedEvent: const LifeEvent('Quiet', '', 0, ''))
        .player;
    expect(active().id, 'price_breakfast');
    expect(active().progress, 0);
  });

  testWidgets('comparison shortcut opens both breakfast options across stores',
      (tester) async {
    final base = c.engine.createPlayer('Player', 27, HouseholdTier.B40);
    c.player = c.engine.startQuestMonth(base.copyWith(month: 2));
    await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: ShopScreen(controller: c))));
    await tester.pumpAndSettle();
    final shortcut = find.textContaining('Compare prices');
    await tester.ensureVisible(shortcut.first);
    await tester.pumpAndSettle();
    await tester.tap(shortcut.first);
    await tester.pumpAndSettle();
    for (final id in ['roti_canai', 'nasi_lemak']) {
      expect(find.byKey(ValueKey('add-$id')), findsOneWidget);
    }
    expect(find.byKey(const ValueKey('add-rice')), findsNothing);
  });
}
