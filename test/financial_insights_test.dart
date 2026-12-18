import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/shopping_lessons.dart';
import 'package:rumah_ku_game/src/widgets/financial_insights.dart';

void main() {
  final engine = GameEngine();
  final student = engine
      .createPlayer('Student', 16, HouseholdTier.B40)
      .copyWith(monthlyIncome: 100);
  final s = lookupAppLocalizations(const Locale('en'));
  MonthResult close(PlayerState p) => engine
      .endMonth(p, resolvedEvent: const LifeEvent('Quiet', '', 0, 'sun'))
      .result;
  final completed = student.copyWith(
      quests: [for (final q in student.quests) q.copyWith(progress: q.target)]);
  test(
      'student scoring rewards decisions without spending and does not count automatic quests twice',
      () {
    expect(close(student).score, 55);
    final restored = PlayerState.fromJson(completed.toJson());
    expect(close(restored).score, 100);
    expect(close(restored).youthScore,
        (allowance: 30, savings: 25, decision: 25, learning: 20));
    expect(
        close(student.copyWith(purchaseSpending: const {'Food & Snacks': 90}))
            .score,
        42);
    expect(
        close(student.copyWith(purchaseSpending: const {'Food & Snacks': 101}))
            .score,
        0);
    expect(close(student.copyWith(age: 18)).youthScore, isNull);
  });
  test('nine distinct lessons rotate and saved progress survives restore', () {
    final ids = <String>{};
    for (var month = 1; month <= 9; month++) {
      final lesson = ShoppingLesson.forMonth(month, minor: true);
      ids.add(lesson.id);
      final p = student
          .copyWith(month: month, quests: [lesson.quest.copyWith(progress: 1)]);
      expect(engine.restoreQuests(p).last.complete, isTrue);
      expect(close(p).youthScore!.decision, 25);
    }
    expect(ids.length, 9);
    expect(ShoppingLesson.forMonth(10, minor: true), ShoppingLesson.unitPrice);
    expect(ShoppingLesson.forMonth(6), ShoppingLesson.unitPrice);
  });
  final p = student.copyWith(month: 3);
  final loss = p.copyWith(purchaseSpending: const {'Food & Snacks': 120});
  SpendingMonth prior(int month) =>
      SpendingMonth.fromResult(loss.copyWith(month: month), close(loss));
  test(
      'deficit and recovery require contiguous history and never cross a reset',
      () {
    final history = [prior(2), prior(1)];
    expect(monthlyInsights(s, loss, close(loss), history),
        contains(s.insightsRun));
    expect(monthlyInsights(s, loss, close(loss), [prior(2), prior(8)]),
        isNot(contains(s.insightsRun)));
    expect(monthlyInsights(s, p, close(p), history),
        contains(s.insightsRecovered));
    expect(monthlyInsights(s, student, close(student), history),
        isNot(contains(s.insightsRecovered)));
  });
  test('dining uses paid amounts and no-income months skip ratios', () {
    final meal = p.copyWith(purchases: const [
      PurchaseLine(
          itemId: 'chicken_chop',
          name: 'Chicken Chop',
          type: ProductType.food,
          plan: PaymentPlan.once,
          unitPaid: 25.52,
          menuPrice: 22,
          quantity: 1)
    ], purchaseSpending: const {
      'Food & Snacks': 25.52
    });
    final tips = monthlyInsights(s, meal, close(meal), []);
    expect(tips, contains(s.insightsDining('25.5')));
    expect(tips.length, lessThanOrEqualTo(3));
    final zero = meal.copyWith(monthlyIncome: 0);
    expect(
        monthlyInsights(s, zero, close(zero), []).join(), isNot(contains('%')));
  });
  testWidgets('a deficit recap links to both glossary explanations', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: FinancialInsights(
        player: loss, result: close(loss), previous: const [])),
    ));
    for (final (title, meaning) in [
      (s.shortfallTitle, s.shortfallMeaning),
      (s.deficitTitle, s.deficitMeaning),
    ]) {
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.text(meaning), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('Malay recap fits a narrow screen', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 680));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
        locale: const Locale('ms'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
            body: SingleChildScrollView(
                child: FinancialInsights(
                    player: p, result: close(p), previous: const [])))));
    await tester.pumpAndSettle();
    expect(find.text('Panduan kewangan'), findsOneWidget);
    expect(find.text('0/25'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
