import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/budget_screen.dart';
import 'package:rumah_ku_game/src/screens/purchases_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/widgets/common.dart';
import 'package:rumah_ku_game/src/widgets/spending_overview.dart';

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

  ShopItem item(String id) =>
      ShopScreenState.catalog.singleWhere((e) => e.id == id);

  for (final (width, lang) in [(320.0, 'ms'), (1080.0, 'en')]) {
    testWidgets('monthly projection and tuition at $width in $lang',
        (tester) async {
      await tester.binding.setSurfaceSize(Size(width, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final s = lookupAppLocalizations(Locale(lang));
      c.player = c.player!.copyWith(
          education: const Education(
              path: LifePath.degree, workStudy: true, refundDue: 120),
          purchaseSpending: const {'Groceries': 3800});
      final p = c.player!;
      final net = c.engine.projectedShoppingNet(p);
      final screen = Scaffold(body: BudgetScreen(controller: c));
      await tester.pumpWidget(app(screen, lang: lang));
      await tester.pumpAndSettle();
      expect(find.text(s.eduMonthlyTuitionYouPay), findsOneWidget);
      expect(find.text(ringgit(p.education.payable(p.age))), findsWidgets);
      expect(find.text(ringgit(p.takeHome + 120)), findsOneWidget);
      expect(find.text(ringgit(net)), findsOneWidget);
      final bar = find.descendant(
          of: find.byType(SpendingOverview),
          matching: find.byType(LinearProgressIndicator));
      expect(tester.widget<LinearProgressIndicator>(bar).value, 1);
      await tap(tester, find.text(s.dashNet));
      expect(find.text(s.dashFinance), findsOneWidget);
      expect(find.text(ringgit(net)), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('zero income and a paid bill without shop items', (tester) async {
    final s = lookupAppLocalizations(const Locale('en'));
    c.player = c.player!
        .copyWith(monthlyIncome: 0, purchaseSpending: const {'Utilities': 85});
    await tester.pumpWidget(app(Scaffold(body: BudgetScreen(controller: c))));
    await tester.pumpAndSettle();
    expect(find.text(s.spendNoIncome), findsOneWidget);
    await tap(tester, find.text(s.monthlyPurchasesTitle));
    expect(find.text(s.emptyPurchaseList), findsOneWidget);
    expect(find.text('RM 85.00'), findsOneWidget);
    expect(find.text(s.purchaseRefund), findsNothing);
  });

  testWidgets(
      'sort, expand, filter and partially refund without changing asset payments',
      (tester) async {
    final s = lookupAppLocalizations(const Locale('en'));
    expect(c.buy(item('used_compact_car'), PaymentPlan.instalment), isNull);
    expect(c.buy(item('rice'), PaymentPlan.once, quantity: 3), isNull);
    final balance = c.player!.bankBalance;
    final spent = c.player!.purchaseTotal;
    await tester.pumpWidget(app(PurchasesScreen(controller: c)));
    await tester.pumpAndSettle();
    expect(find.text('3 × RM 28.00'), findsOneWidget);
    expect(find.text(s.purchaseRefund), findsOneWidget);
    expect(find.text(s.assetPurchaseDetails), findsOneWidget);
    await tap(tester, find.text(s.purchaseNewest));
    await tap(tester, find.text(s.purchaseHighest));
    expect(tester.getTopLeft(find.text('Rice')).dy,
        greaterThan(tester.getTopLeft(find.text('Used Compact Car')).dy));
    await tap(tester, find.text(s.purchaseCategories));
    await tap(tester, find.text('Groceries').last);
    expect(find.text('Used Compact Car'), findsNothing);
    expect(find.text('RM 84.00'), findsNWidgets(2));
    await tap(tester, find.text('Rice'));
    expect(find.text(s.purchaseUnit), findsOneWidget);
    await tap(tester, find.text(s.purchaseRefund));
    await tap(tester, find.text(s.cancel));
    expect(c.player!.bankBalance, balance);
    await tap(tester, find.text(s.purchaseRefund));
    await tap(tester, find.text(s.confirmPurchaseRemoval));
    expect(c.player!.bankBalance, balance + 28);
    expect(c.player!.purchaseTotal, spent - 28);
    expect(find.text('2 × RM 28.00'), findsOneWidget);
    expect(c.player!.assets.single.remainingBalance, 21600);
  });

  testWidgets(
      'expanded dining receipt uses the original charges for both meals',
      (tester) async {
    final s = lookupAppLocalizations(const Locale('en'));
    expect(c.buy(item('chicken_chop'), PaymentPlan.once, quantity: 2), isNull);
    final before = c.player!.bankBalance;
    await tester.pumpWidget(app(PurchasesScreen(controller: c)));
    await tester.pumpAndSettle();
    await tap(tester, find.byType(ExpansionTile));
    expect(find.text(s.dineTax), findsOneWidget);
    expect(find.text(s.dineService), findsOneWidget);
    expect(find.text('RM 44.00'), findsOneWidget);
    expect(find.text('RM 4.40'), findsOneWidget);
    expect(find.text('RM 2.64'), findsOneWidget);
    expect(find.text('RM 51.04'), findsWidgets);
    expect(c.player!.bankBalance, before);
  });

  testWidgets('Malay phone ticket shows the saved cabin and amount',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 660));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const trip = ReturnFlight(FlightRoute.kotaKinabalu, Cabin.business);
    expect(c.buy(trip.ticket, PaymentPlan.once), isNull);
    final s = lookupAppLocalizations(const Locale('ms'));
    await tester.pumpWidget(app(PurchasesScreen(controller: c), lang: 'ms'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Kota Kinabalu'), findsOneWidget);
    expect(find.textContaining(s.airBusiness), findsOneWidget);
    expect(find.text(s.purchaseRefund), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
