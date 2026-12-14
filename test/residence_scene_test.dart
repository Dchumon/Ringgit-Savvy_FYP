import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/widgets/residence_scene.dart';

void main() {
  final player = GameEngine()
      .createPlayer('Amira', 25, HouseholdTier.B40)
      .copyWith(assets: const [], staysWithFamily: true);
  final homes = ShopScreenState.catalog
      .where((item) => item.type == ProductType.home)
      .toList();
  final cars = ShopScreenState.catalog
      .where((item) => item.type == ProductType.car)
      .toList();

  Widget app(PlayerState p, {bool active = true, bool reduced = false}) =>
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
            body: MediaQuery(
          data: MediaQueryData(disableAnimations: reduced),
          child: ResidenceScene(
              player: p,
              active: active,
              child: const SizedBox(width: 288, height: 156)),
        )),
      );

  test('automatic lighting switches at local 06, 18 and 20 hours', () {
    expect([0, 5, 6, 17, 18, 19, 20, 23].map(SceneLight.at), [
      SceneLight.night,
      SceneLight.night,
      SceneLight.day,
      SceneLight.day,
      SceneLight.dusk,
      SceneLight.dusk,
      SceneLight.night,
      SceneLight.night
    ]);
  });

  test('old saves, family homes and unstable housing remain distinct', () {
    final old = player.toJson()..remove('staysWithFamily');
    expect(sceneView(PlayerState.fromJson(old)).home, 'family');
    final noHome = player.copyWith(staysWithFamily: false);
    expect(sceneView(noHome).home, 'unsettled');
    expect(sceneView(noHome.copyWith(age: 15)).home, 'family');
    expect(sceneView(noHome).car, isNull);
  });

  testWidgets(
      'starting and restored catalogue assets paint with reduced motion',
      (tester) async {
    expect(homes, hasLength(9));
    expect(cars, hasLength(7));
    for (var i = 0; i < homes.length; i++) {
      final car = cars[i % cars.length];
      final household = player.copyWith(
          assets: [OwnedAsset.fullyPaid(homes[i]), OwnedAsset.fullyPaid(car)]);
      final restored = PlayerState.fromJson(household.toJson());
      expect(sceneView(restored).home, homes[i].id);
      expect(sceneView(restored).car, car.id);
      await tester.pumpWidget(app(restored, reduced: true));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(tester.binding.transientCallbackCount, 0);
    }
  });

  testWidgets('a move while shopping animates on return and then stops',
      (tester) async {
    final moved = player.copyWith(assets: [OwnedAsset.fullyPaid(homes.first)]);
    final layers = find.descendant(
        of: find.byType(ResidenceScene),
        matching: find.byType(SlideTransition));
    await tester.pumpWidget(app(player));
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.binding.transientCallbackCount, greaterThan(0));
    await tester.pumpWidget(app(moved, active: false));
    await tester.pump();
    expect(tester.binding.transientCallbackCount, 0);
    await tester.pumpWidget(app(moved));
    await tester.pump(const Duration(milliseconds: 150));
    expect(layers, findsNWidgets(2));
    await tester.pumpAndSettle();
    expect(layers, findsOneWidget);
    expect(tester.binding.transientCallbackCount, 0);
  });

  testWidgets('previewing lighting works without changing the save',
      (tester) async {
    final before = player.toJson();
    await tester.pumpWidget(app(player, reduced: true));
    for (final (label, icon) in [
      ('Night', Icons.nightlight_round),
      ('Daytime', Icons.wb_sunny_rounded)
    ]) {
      await tester.tap(find.byKey(const ValueKey('scene-lighting')));
      await tester.pumpAndSettle();
      await tester.tapAt(tester.getCenter(find.text(label).last));
      await tester.pumpAndSettle();
      expect(find.byIcon(icon), findsOneWidget);
    }
    expect(player.toJson(), before);
  });
}
