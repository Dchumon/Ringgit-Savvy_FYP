import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/budget_screen.dart';
import 'package:rumah_ku_game/src/widgets/common.dart';

class SpendingController extends Fake implements GameController {
  SpendingController(this.player);

  @override
  final PlayerState player;

  @override
  final GameEngine engine = GameEngine();
}

void main() {
  for (final brightness in Brightness.values) {
    for (final width in [320.0, 1000.0]) {
      testWidgets('spending cards render at $width in ${brightness.name} mode',
          (tester) async {
        tester.view.physicalSize = Size(width, 1400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final player = GameEngine()
            .createPlayer('Test household', 30, HouseholdTier.b40)
            .copyWith(
          purchaseSpending: const {'Groceries': 130, 'Utilities': 150},
        );
        await tester.pumpWidget(MaterialApp(
          theme: ThemeData(brightness: brightness),
          home: Scaffold(
              body: BudgetScreen(controller: SpendingController(player))),
        ));

        expect(find.text('Groceries'), findsOneWidget);
        expect(find.byIcon(ProductType.groceries.categoryIcon), findsOneWidget);
        expect(find.textContaining('Essential covered'), findsWidgets);
        expect(
            ProductType.values.map((type) => type.categoryColor).toSet().length,
            ProductType.values.length);

        for (final type in ProductType.values) {
          final label = find.text(type.label);
          await tester.scrollUntilVisible(label, 200,
              scrollable: find.byType(Scrollable));
          expect(label, findsOneWidget);
          expect(find.byIcon(type.categoryIcon), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      });
    }
  }
}
