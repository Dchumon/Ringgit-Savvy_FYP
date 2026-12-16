import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/widgets/common.dart' show ringgit;
import 'package:rumah_ku_game/src/widgets/month_recap.dart';

void main() {
  final player =
      GameEngine().createPlayer('Family', 30, HouseholdTier.M40).copyWith(
    monthlyIncome: 8040,
    purchaseSpending: const {
      'Groceries': 1628.83,
      earlyDebtSettlementsLabel: 200
    },
  );
  for (final (lang, net, goal) in [
    ('en', 861.53, 329.56),
    ('ms', 80.0, 200.0),
    ('en', -35.0, 0.0),
    ('ms', 0.0, 0.0)
  ]) {
    testWidgets('recap with net $net and goal $goal in $lang', (tester) async {
      final locale = Locale(lang);
      final s = lookupAppLocalizations(locale);
      await tester.binding.setSurfaceSize(Size(lang == 'ms' ? 320 : 480, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final result = MonthResult(
          score: 92,
          xpGained: 345,
          questsCompleted: 3,
          event: const LifeEvent('Clinic', '', 964.80, 'medical'),
          actualExpenses: const {'Insurance premiums': 25},
          balanceChange: net,
          assetPayments: 0,
          loanPayments: 3110.96,
          tierMessage: null,
          unmetEssentials: const []);
      await tester.pumpWidget(MaterialApp(
          locale: locale,
          theme: lang == 'ms' ? ThemeData.dark() : ThemeData.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: MediaQuery(
                  data: MediaQueryData(
                      textScaler: TextScaler.linear(lang == 'ms' ? 1.3 : 1)),
                  child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      child: RecapMoney(
                          player: player,
                          result: result,
                          shoppingGoal: goal,
                          featuredSpending: 28.21))))));
      expect(find.text(ringgit(player.takeHome)), findsOneWidget);
      expect(find.text(ringgit(1628.83)), findsOneWidget);
      expect(find.text(ringgit(200)), findsOneWidget);
      expect(find.textContaining(ringgit(28.21)), findsOneWidget);
      expect(find.text(ringgit(3110.96)), findsOneWidget);
      expect(find.text(ringgit(25)), findsOneWidget);
      if (goal > 0) {
        expect(find.text(net >= goal ? s.recapReached : s.recapRemaining),
            findsOneWidget);
        expect(
            tester
                .widget<LinearProgressIndicator>(
                    find.byType(LinearProgressIndicator))
                .value,
            net >= goal ? 1.0 : net / goal);
        expect(find.text(ringgit(net >= goal ? goal : goal - net)),
            findsOneWidget);
      } else {
        expect(find.byType(LinearProgressIndicator), findsNothing);
        expect(find.text(s.recapSavingsUsed),
            net < 0 ? findsOneWidget : findsNothing);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
