import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/cpi_pricing.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/budget_screen.dart';
import 'package:rumah_ku_game/src/screens/inflation_screen.dart';
import 'package:rumah_ku_game/src/widgets/spending_pie.dart';
import 'package:rumah_ku_game/src/widgets/spending_overview.dart';
import 'package:rumah_ku_game/src/widgets/common.dart';

class SpendingController extends Fake implements GameController {
  SpendingController(this.player);

  @override
  final PlayerState player;

  @override
  final GameEngine engine = GameEngine();

  @override
  CpiData? get cpiData => null;
}

void main() {
  testWidgets('under-18 zero targets explain guardian support without progress errors', (tester) async {
    final player = GameEngine().createPlayer('Student', 17, HouseholdTier.B40);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: BudgetScreen(controller: SpendingController(player))),
    ));
    final allowanceBar = find.descendant(
        of: find.byType(SpendingOverview),
        matching: find.byType(LinearProgressIndicator));
    expect(tester.widget<LinearProgressIndicator>(allowanceBar).value, 0.0);
    await tester.scrollUntilVisible(find.text('Groceries'), 200,
        scrollable: find.byType(Scrollable));
    expect(find.textContaining('Covered by parents or guardians'), findsNWidgets(2));
    // Guardian-covered categories must never divide spending by a zero target.
    expect(find.byType(LinearProgressIndicator).evaluate().toSet()
        .difference(allowanceBar.evaluate().toSet()), isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty spending chart and inflation navigation', (tester) async {
    final player = GameEngine().createPlayer('Test', 30, HouseholdTier.B40);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: BudgetScreen(controller: SpendingController(player))),
    ));
    expect(find.byType(SpendingPie), findsOneWidget);
    expect(find.textContaining('No spending yet.'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('View inflation by category').hitTestable(), 100, scrollable: find.byType(Scrollable));
    await tester.tap(find.text('View inflation by category'));
    await tester.pumpAndSettle();
    expect(find.byType(InflationScreen), findsOneWidget);
    expect(find.textContaining('CPI data is unavailable.'), findsOneWidget);
  });

  testWidgets('CPI points and year-on-year change have separate labels',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final data = CpiData.fromRows([
      for (final division in cpiDivisions)
        {'date': cpiBaseMonth, 'division': division, 'index': 161.5},
      {'date': '2025-09-01', 'division': '01', 'index': 158.8},
      {'date': '2025-09-01', 'division': '04', 'index': 164.2},
      {'date': '2025-09-01', 'division': '05', 'index': 161.5},
    ]);
    await tester.pumpWidget(MaterialApp(home: InflationScreen(data: data)));

    expect(find.textContaining('2010 = 100'), findsOneWidget);
    expect(find.textContaining('RM101.70'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Food & beverages'), 100);
    expect(find.textContaining('CPI · 161.5 points'), findsWidgets);
    expect(find.textContaining('Change vs same month last year · +1.7%'),
        findsOneWidget);
    await tester.scrollUntilVisible(find.text('Clothing & footwear'), 100);
    expect(find.text('Year-earlier comparison unavailable'), findsWidgets);
    expect(find.byIcon(Icons.trending_up), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Housing & utilities'), 100);
    expect(find.byIcon(Icons.trending_down), findsOneWidget);
    await tester.scrollUntilVisible(
        find.text('Furnishings & household maintenance'), 100);
    expect(find.byIcon(Icons.trending_flat), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final brightness in Brightness.values) {
    for (final width in [
      320.0,
      1000.0
    ]) {
      testWidgets('spending cards render at $width in ${brightness.name} mode', (tester) async {
        tester.view.physicalSize = Size(width, 1400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final player = GameEngine().createPlayer('Test household', 30, HouseholdTier.B40).copyWith(
          purchaseSpending: const {
            'Groceries': 130,
            'Utilities': 150
          },
        );
        await tester.pumpWidget(MaterialApp(
          theme: ThemeData(brightness: brightness),
          home: Scaffold(body: BudgetScreen(controller: SpendingController(player))),
        ));

        final groceries = find.text('Groceries');
        await tester.scrollUntilVisible(groceries, 200,
            scrollable: find.byType(Scrollable));
        expect(groceries, findsOneWidget);
        expect(find.byIcon(ProductType.groceries.categoryIcon), findsOneWidget);
        expect(find.textContaining('Essential covered'), findsWidgets);
        expect(ProductType.values.map((type) => type.categoryColor).toSet().length, ProductType.values.length);

        for (final type in ProductType.values) {
          final label = find.text(type.label);
          await tester.scrollUntilVisible(label, 200, scrollable: find.byType(Scrollable));
          expect(label, findsOneWidget);
          expect(find.byIcon(type.categoryIcon), findsOneWidget);
        }
        expect(tester.takeException(), isNull);
      });
    }
  }
}
