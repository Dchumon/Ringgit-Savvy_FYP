import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/screens/quests_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/screens/assets_screen.dart';
import 'package:rumah_ku_game/src/screens/quest_challenge.dart';
import 'home_fixture.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController c;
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
    c.player = c.engine.createPlayer('Home', 25, HouseholdTier.B40);
  });
  tearDown(() => c.dispose());
  void assign(List<String> ids) {
    final p = c.player!.copyWith(quests: [
      for (final id in ids)
        Quest(id: id, title: id, description: '', target: 1, rewardXp: 1)
    ]);
    c.player = p.copyWith(quests: c.engine.restoreQuests(p));
  }

  Quest status(String id) =>
      c.engine.currentQuests(c.player!).firstWhere((q) => q.id == id);
  ShopItem item(String id) =>
      ShopScreen.catalogForAge(c.player!.age).firstWhere((i) => i.id == id);
  test('restaurant comparisons require two venues and survive reload', () {
    assign(['compare_menus', 'read_payslip']);
    c.recordCatalogView(item('roti_canai'));
    c.recordCatalogView(item('mee_goreng'));
    expect(status('compare_menus').progress, 1);
    c.player = PlayerState.fromJson(c.player!.toJson());
    c.recordCatalogView(item('roti_canai'));
    expect(status('compare_menus').progress, 1);
    c.recordCatalogView(item('chicken_chop'));
    expect(status('compare_menus').complete, isTrue);
    c.recordQuestAction('read_payslip');
    expect(status('read_payslip').complete, isTrue);
    expect(c.player!.purchases, isEmpty);
  });

  test('selling the last car ends vehicle cover without stopping medical cover',
      () {
    final car = OwnedAsset.fullyPaid(item('used_compact_car'));
    c.player = c.player!.copyWith(assets: [car]);
    c.updateCover(Cover.values.toSet());
    expect(c.player!.premiums, 55);
    c.sellAsset(car.id);
    expect(c.player!.premiums, 30);
    expect(c.player!.insurance, {Cover.medical});
    c.player = c.player!.copyWith(assets: [car]);
    expect(c.player!.premiums, 30);
  });

  for (final (width, language) in [
    (320.0, 'ms'),
    (390.0, 'en'),
    (1040.0, 'en')
  ]) {
    testWidgets('cover preview, cancellation and quiz at $width',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 740);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final car = OwnedAsset.fullyPaid(item('used_compact_car'));
      c.player = c.player!.copyWith(assets: [car]);
      assign(['cover_quiz']);
      final cash = c.player!.bankBalance;
      await tester.pumpWidget(MaterialApp(
          theme: language == 'ms' ? ThemeData.dark() : ThemeData.light(),
          locale: Locale(language),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: AssetsScreen(controller: c))));
      await tester.pumpAndSettle();
      Future<void> tap(Finder target) async {
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      Finder key(String id) => find.byKey(ValueKey(id));
      await tap(key('manage-cover'));
      final strings = appStrings(tester.element(find.byType(AssetsScreen)));
      expect(find.text(strings.coverGame), findsNothing);
      expect(find.text(strings.coverHealthOnly), findsNothing);
      await tap(find.text(strings.coverDetails));
      expect(find.text(strings.coverGame), findsOneWidget);
      expect(find.text(strings.coverHealthOnly), findsOneWidget);
      expect(find.text(strings.coverVehicleOnly), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(strings.coverGame, contains('Ringgit Savvy'));
      await tap(key('cover-medical'));
      expect(find.text('RM 30.00'), findsOneWidget);
      await tap(find.byType(CloseButton));
      expect(c.player!.premiums, 0);
      await tap(key('manage-cover'));
      await tap(key('cover-medical'));
      await tap(key('cover-vehicle'));
      expect(find.text('RM 55.00'), findsOneWidget);
      await tap(key('save-cover'));
      expect(c.player!.premiums, 55);
      expect(c.player!.bankBalance, cash);
      final dialog = showQuestChallenge(
          tester.element(find.byType(AssetsScreen)), c, status('cover_quiz'));
      await tester.pumpAndSettle();
      await tap(find.text('RM 40'));
      expect(status('cover_quiz').complete, isFalse);
      await tap(find.text('RM 70'));
      expect(status('cover_quiz').complete, isTrue);
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();
      await dialog;
      expect(c.player!.bankBalance, cash);
      expect(tester.takeException(), isNull);
    });
  }
  test(
      'unique views and food versus delivery keep partial progress after reload',
      () {
    assign(['meal_cost', 'fares', 'tech_prices']);
    for (final id in [
      'bus_ticket',
      'bus_ticket',
      'chicken_rice',
      'kuih',
      'usb_drive'
    ]) {
      c.recordCatalogView(item(id));
    }
    expect(status('fares').progress, 1);
    expect(status('meal_cost').progress, 1);
    final p = PlayerState.fromJson(c.player!.toJson());
    c.player = p.copyWith(quests: c.engine.restoreQuests(p));
    for (final id in [
      'bus_ticket',
      'train_fare',
      'delivered_meal',
      'usb_drive',
      'wireless_mouse',
      'earphones'
    ]) {
      c.recordCatalogView(item(id));
    }
    for (final q in c.player!.quests.take(3)) {
      expect(q.complete, isTrue);
    }
    expect(c.player!.xp, 0);
  });
  test(
      'refund revokes school progress, utilities and interview reflect actual actions',
      () {
    final adult = c.player!;
    c.player = adult.copyWith(age: 15);
    assign(['school_lunch']);
    expect(c.buy(item('snack_pack'), PaymentPlan.once), isNull);
    expect(status('school_lunch').complete, isTrue);
    expect(c.removePurchase(c.player!.purchases.single, 1), isNull);
    expect(status('school_lunch').complete, isFalse);
    c.player = adult.copyWith(
        assets: const [testHome],
        employment: const Employment(seekingWork: true));
    assign(['pay_bills', 'interview']);
    expect(status('pay_bills').complete, isFalse);
    c.payUtilityReceipt();
    expect(status('pay_bills').complete, isTrue);
    expect(c.applyForJob(CareerPath.technical, correctAnswers: 0), isFalse);
    expect(status('interview').complete, isTrue);
  });
  testWidgets(
      'practice can retry, pays only at close and cannot change the basket',
      (tester) async {
    assign(['basket_swap']);
    final original = c.player!;
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: ListenableBuilder(
                listenable: c,
                builder: (_, __) => QuestsScreen(controller: c)))));
    await tester.pumpAndSettle();
    final button = find.text('Try this challenge');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('4 kg'));
    await tester.pumpAndSettle();
    expect(status('basket_swap').complete, isFalse);
    await tester.tap(find.textContaining('RM23'));
    await tester.pumpAndSettle();
    expect(status('basket_swap').complete, isTrue);
    expect(c.player!.bankBalance, original.bankBalance);
    expect(c.player!.xp, original.xp);
    expect(c.player!.purchases, isEmpty);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(button, findsNothing);
    final result = c.engine.endMonth(c.player!,
        resolvedEvent: const LifeEvent('Quiet', 'No cost', 0, 'tools'));
    expect(result.result.xpGained, 40);
  });
  testWidgets(
      'board tabs fit phones and desktop and show unlocked badges in both languages',
      (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    c.player = MilestoneProgress.award(c.player!, [Milestone.firstThousand], 1);
    for (final (width, locale) in [(320.0, 'ms'), (1120.0, 'en')]) {
      await tester.binding.setSurfaceSize(Size(width, 700));
      await tester.pumpWidget(MaterialApp(
          key: ValueKey(locale),
          locale: Locale(locale),
          theme: locale == 'ms' ? ThemeData.dark() : ThemeData.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: QuestsScreen(controller: c))));
      await tester.pumpAndSettle();
      final s = appStrings(tester.element(find.byType(QuestsScreen)));
      await tester.tap(find.text(s.badgeCollection));
      await tester.pumpAndSettle();
      expect(find.text('${s.badgeEarned} 1'), findsOneWidget);
      expect(find.byKey(const ValueKey('badge-reserve')), findsOneWidget);
      expect(find.text(s.medalFirstThousand), findsOneWidget);
      await tester.tap(find.text(s.monthlyGoals));
      await tester.pumpAndSettle();
      expect(find.text(s.questTiming), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
