import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/loans_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController c;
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
    c = GameController(GameRepository(supabaseEnabled: false))..playAsGuest();
    c.player = c.engine
        .createPlayer('Example', 25, HouseholdTier.B40)
        .copyWith(bankBalance: 5000, monthlyIncome: 3000, quests: const []);
  });
  tearDown(() => c.dispose());

  Widget app(Widget screen, {String lang = 'en'}) => MaterialApp(
        locale: Locale(lang),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: lang == 'ms' ? ThemeData.dark() : ThemeData.light(),
        home: screen,
      );
  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  const quiet = LifeEvent('Quiet', '', 0, 'sun');
  test('older saves start empty and monthly interest compounds once per close',
      () {
    final legacy = c.player!.toJson()..remove('savingsBalance');
    expect(PlayerState.fromJson(legacy).savingsBalance, 0);
    var p = c.player!.copyWith(savingsBalance: 5000);
    expect(p.savingsInterest, 8.33);
    final baseline = c.engine.endMonth(c.player!, resolvedEvent: quiet);
    for (var i = 0; i < 12; i++) {
      final outcome = c.engine.endMonth(p, resolvedEvent: quiet);
      final next = PlayerState.fromJson(outcome.player.toJson());
      if (i == 0) {
        expect(next.savingsBalance, 5008.33);
        expect(next.bankBalance, baseline.player.bankBalance);
        expect(outcome.result.score, baseline.result.score);
        expect(SpendingMonth.fromResult(p, outcome.result).income,
            p.availableIncome);
      }
      expect(
          money(next.bankBalance +
              next.savingsBalance -
              p.bankBalance -
              p.savingsBalance),
          outcome.result.balanceChange);
      p = next;
    }
    expect(p.savingsBalance, closeTo(5100.92, .03));
  });

  test(
      'automatic savings cover precedes bankruptcy, including an exact zero finish',
      () {
    final p = c.player!
        .copyWith(bankBalance: 0, monthlyIncome: 0, savingsBalance: 60);
    for (final cost in [20.0, 60.10, 60.11]) {
      final outcome = c.engine
          .endMonth(p, resolvedEvent: LifeEvent('Emergency', '', cost, 'bill'));
      expect(outcome.player.isBankrupt, cost > 60.10);
      expect(outcome.player.savingsBalance, cost == 20 ? 40.10 : 0);
      expect(outcome.player.bankBalance, cost > 60.10 ? -.01 : 0);
      expect(outcome.result.savingsUsed, cost == 20 ? 20 : 60.10);
      expect(outcome.result.balanceChange, money(.10 - cost));
    }
  });

  for (final lang in ['en', 'ms']) {
    testWidgets('Shopping street to ATM and back, $lang', (tester) async {
      await tester.binding.setSurfaceSize(Size(lang == 'ms' ? 320 : 980, 750));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final s = lookupAppLocalizations(Locale(lang));
      await tester.pumpWidget(
          app(Scaffold(body: ShopScreen(controller: c)), lang: lang));
      await tester.pumpAndSettle();
      await tap(tester, find.byTooltip(s.townDirectory));
      await tap(tester, find.text(s.bankRelease).last);
      expect(find.text(s.bankSave), findsOneWidget);
      await tap(tester, find.text(s.bankDeposit));
      await tester.enterText(find.byType(TextField), '9.99');
      await tester.pumpAndSettle();
      expect(find.text(s.bankLimit), findsOneWidget);
      await tester.enterText(find.byType(TextField), '120.50');
      await tester.pumpAndSettle();
      await tap(tester, find.text(s.bankDeposit).last);
      expect(c.player!.savingsBalance, 120.50);
      expect(c.player!.bankBalance, 4879.50);
      await tap(tester, find.text(s.bankWithdraw));
      await tester.enterText(find.byType(TextField), '20.50');
      await tester.pumpAndSettle();
      await tap(tester, find.text(s.bankWithdraw).last);
      expect(c.player!.savingsBalance, 100);
      expect(c.player!.bankBalance, 4900);
      expect(c.player!.purchases, isEmpty);
      await tap(tester, find.text(s.personalLoans));
      expect(find.byType(LoansScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
