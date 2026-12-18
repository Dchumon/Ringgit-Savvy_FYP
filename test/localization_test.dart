import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/cpi_pricing.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/l10n/generated/legacy_messages.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/auth_screen.dart';
import 'package:rumah_ku_game/src/screens/help_screen.dart';
import 'package:rumah_ku_game/src/screens/loans_screen.dart';
import 'package:rumah_ku_game/src/screens/onboarding_screen.dart';
import 'package:rumah_ku_game/src/screens/reset_password_screen.dart';
import 'package:rumah_ku_game/src/screens/shell_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/widgets/household_wellbeing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final english = jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
      as Map<String, dynamic>;
  final malay = jsonDecode(File('lib/l10n/app_ms.arb').readAsStringSync())
      as Map<String, dynamic>;
  final malayTranslations = {
    for (final entry
        in english.entries.where((entry) => !entry.key.startsWith('@')))
      (entry.value as String).replaceAll("''", "'"): malay[entry.key] as String,
  };
  final ms = lookupAppLocalizations(const Locale('ms'));
  late GameController controller;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final channel in [
      'xyz.luan/audioplayers.global',
      'xyz.luan/audioplayers.global/events'
    ]) {
      messenger.setMockMethodCallHandler(
          MethodChannel(channel), (_) async => null);
    }
    messenger.setMockMethodCallHandler(
        const MethodChannel('xyz.luan/audioplayers'), (call) async {
      if (call.method == 'create') {
        final id = (call.arguments as Map)['playerId'];
        messenger.setMockMethodCallHandler(
            MethodChannel('xyz.luan/audioplayers/events/$id'),
            (_) async => null);
      }
      return null;
    });
    controller = GameController(GameRepository(supabaseEnabled: false));
  });
  tearDown(() => controller.dispose());

  Widget app(Widget child) => AnimatedBuilder(
        animation: controller,
        builder: (context, unusedChild) => MaterialApp(
          locale: Locale(controller.languageCode),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: child is ShellScreen
              ? ShellScreen(controller: controller)
              : child,
        ),
      );

  test('catalogue, careers, categories and CPI divisions have translations',
      () {
    const localNames = {
      'Bakul Dapur',
      'Rumah Kampung',
      'Flat Bandar',
      'Rumah Teres',
      'Condo Sewa',
      'Banglo Mewah',
      'Kereta Kompak',
      'Sedan Keluarga',
      'EV Bandar',
      'Nasi Lemak',
      'Kuih',
      'Novel'
    };
    for (final age in [17, 25]) {
      for (final item in ShopScreen.catalogForAge(age)) {
        expect(
            malayTranslations.containsKey(item.name) ||
                localNames.contains(item.name),
            isTrue,
            reason: item.name);
        expect(malayTranslations.containsKey(item.description), isTrue,
            reason: item.description);
      }
    }
    for (final type in ProductType.values) {
      expect(malayTranslations.containsKey(type.label), isTrue,
          reason: type.label);
    }
    for (final theme in AppColorTheme.values) {
      expect(malayTranslations.containsKey(theme.label), isTrue,
          reason: theme.label);
    }
    for (final name in cpiDivisionLabels.values) {
      expect(malayTranslations.containsKey(name), isTrue, reason: name);
    }
    for (final tier in HouseholdTier.values) {
      for (final path in CareerPath.values) {
        expect(translateSavedText(ms, path.occupationForLevel(CareerLevel.values[tier.index])),
            isNot(path.occupationForLevel(CareerLevel.values[tier.index])));
      }
      for (final age in [17, 25]) {
        for (var i = 0; i < 40; i++) {
          for (final quest in controller.engine.generateQuests(tier, age)) {
            expect(malayTranslations.containsKey(quest.title), isTrue,
                reason: quest.title);
            expect(malayTranslations.containsKey(quest.description), isTrue,
                reason: quest.description);
          }
        }
      }
    }
  });

  test('both ARB files have matching keys and placeholders', () {
    final slot = RegExp(r'\{arg\d+\}');
    final keys = english.keys.where((key) => !key.startsWith('@')).toSet();
    expect(malay.keys.where((key) => !key.startsWith('@')).toSet(), keys);
    for (final key in keys) {
      final sourceSlots = slot
          .allMatches(english[key] as String)
          .map((m) => m[0])
          .toList()
        ..sort();
      final targetSlots = slot
          .allMatches(malay[key] as String)
          .map((m) => m[0])
          .toList()
        ..sort();
      expect(targetSlots, sourceSlots, reason: key);
    }
  });

  test('generated functions preserve names, amounts, and nested saved text',
      () {
    expect(ms.welcome('Home'), 'Selamat datang, Home');
    expect(ms.message(translateSavedText(ms, 'Groceries'), '25.5'),
        'Barangan dapur · 25.5%');
    expect(
        ms.monthlyEssentialTargetsStillToCover([
          'Groceries',
          'Healthcare',
          'Utilities'
        ].map((s) => translateSavedText(ms, s)).join(', ')),
        'Sasaran keperluan asas bulanan yang belum dipenuhi: Barangan dapur, Penjagaan kesihatan, Utiliti.');
    expect(
        ms.message2(
            translateSavedText(ms, 'Clinic visit'),
            translateSavedText(ms, 'An unexpected household medical bill.'),
            'RM 200.00'),
        'Lawatan klinik: Bil perubatan isi rumah yang tidak dijangka. (RM 200.00)');
    expect(
        ms.careerUpdated(
            ms.promotedToAfter3StrongMonths('M40'), ms.retailFBManager),
        'Naik ke M40 selepas 3 bulan yang cemerlang. Kerjaya dikemas kini: Pengurus peruncitan dan makanan & minuman.');
    expect(ms.uTIL('0001', ms.pAID), 'UTIL-0001 · SUDAH DIBAYAR');
    expect(translateSavedText(ms, 'RM 1,234.56'), 'RM 1,234.56');
    expect(lookupAppLocalizations(const Locale('en')).householdClass,
        'Household class');
  });

  test('language survives restart and reload without modifying the household',
      () async {
    controller.player = controller.engine
        .createPlayer('Home', 25, HouseholdTier.M40)
        .copyWith(purchaseSpending: const {'Groceries': 150});
    final before = controller.player!.toJson();
    await controller.setLanguage('ms');
    expect(controller.player!.toJson(), before);
    await controller.restart();
    expect(controller.languageCode, 'ms');
    final fresh = GameController(GameRepository(supabaseEnabled: false));
    addTearDown(fresh.dispose);
    await fresh.initialize();
    expect(fresh.languageCode, 'ms');
    await fresh.setLanguage('unsupported');
    expect(fresh.languageCode, 'ms');
  });

  testWidgets('switch languages before sign-in and translate setup fields',
      (tester) async {
    await tester.pumpWidget(app(AuthScreen(controller: controller)));
    await tester.tap(find.byIcon(Icons.translate_rounded));
    await tester.pumpAndSettle();
    await tester.tap(
        find.widgetWithText(CheckedPopupMenuItem<String>, 'Bahasa Melayu'));
    await tester.pumpAndSettle();
    expect(find.text('Main sebagai tetamu'), findsOneWidget);
    await tester.pumpWidget(app(OnboardingScreen(controller: controller)));
    await tester.pumpAndSettle();
    expect(find.text('Nama isi rumah'), findsOneWidget);
    expect(find.text('Seterusnya'), findsOneWidget);
    await controller.setLanguage('en');
    await tester.pumpAndSettle();
    expect(find.text('Household name'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Malay navigation, reset dialog and shop work on a narrow screen',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    controller.guestMode = true;
    controller.player =
        controller.engine.createPlayer('Home', 25, HouseholdTier.B40);
    await controller.setLanguage('ms');
    await tester.pumpWidget(app(ShellScreen(controller: controller)));
    await tester.pumpAndSettle();
    expect(find.text('Utama'), findsOneWidget);
    expect(find.text('Selamat datang, Home'), findsOneWidget);
    await tester.tap(find.byTooltip('Tetapan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tetapkan semula kemajuan'));
    await tester.pumpAndSettle();
    expect(find.text('Tetapkan semula kemajuan?'), findsOneWidget);
    await tester.tap(find.text('Batal'));
    await tester.pumpAndSettle();
    expect(controller.player, isNotNull);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Kedai'));
    await tester.pumpAndSettle();
    expect(find.text('Isi semula bekalan dapur'), findsOneWidget);
    final search = find.byTooltip(ms.shopSearchItems);
    await tester.ensureVisible(search);
    await tester.pumpAndSettle();
    await tester.tap(search);
    await tester.pumpAndSettle();
    final wirelessMouse = find.text('Tetikus tanpa wayar');
    final shopScroll = find.descendant(
      of: find.byType(ShopScreen),
      matching: find.byWidgetPredicate((widget) =>
          widget is Scrollable && widget.axisDirection == AxisDirection.down),
    );
    await tester.scrollUntilVisible(wirelessMouse, 150, scrollable: shopScroll);
    await tester.pumpAndSettle();
    await tester.tap(wirelessMouse);
    await tester.pumpAndSettle();
    expect(find.text('Tetikus mudah alih untuk belajar dan bekerja.'),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('wellbeing guide highlights the active band and adapts to width',
      (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    tester.view.physicalSize = const Size(1150, 1000);
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: HouseholdWellbeingPanel(
            wellbeing: HouseholdWellbeing(stress: 88),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('What affects these scores?'));
    await tester.pumpAndSettle();
    expect(
      find.byWidgetPredicate((widget) =>
          widget is Icon &&
          widget.semanticLabel == 'Applies at your current score'),
      findsOneWidget,
    );
    final health = find.text('Health').last;
    final stress = find.text('Stress').last;
    expect(tester.getTopLeft(stress).dx, greaterThan(tester.getTopLeft(health).dx));
    tester.view.physicalSize = const Size(360, 1000);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(stress).dy, greaterThan(tester.getTopLeft(health).dy));
    expect(tester.takeException(), isNull);
  });

  for (final (language, width) in [('ms',320.0),('en',1280.0)]) {
    testWidgets('Help Centre links and expandable guidance in $language', (tester) async {
      await tester.binding.setSurfaceSize(Size(width, 760));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final minor = language == 'ms';
      final s = lookupAppLocalizations(Locale(language));
      controller.player = controller.engine.createPlayer('Test', minor ? 16 : 25, HouseholdTier.B40)
          .copyWith(themeDark: minor);
      await controller.setLanguage(language);
      await tester.pumpWidget(app(Theme(
        data: minor ? ThemeData.dark() : ThemeData.light(),
        child: HelpScreen(controller: controller),
      )));
      await tester.pumpAndSettle();
      Future<void> open(String title) async {
        final target = find.text(title);
        await Scrollable.ensureVisible(tester.element(target), alignment: .5);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      expect(find.text(s.replayTutorial), findsOneWidget);
      await open(s.glossaryTitle);
      expect(find.text('PTPTN'), findsOneWidget);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text(s.centreBankTip),findsNothing);
      await open(s.centreBank);
      expect(find.text(s.centreBankTip),findsOneWidget);
      await open(s.centreWhy);
      expect(find.text(minor ? s.youthRules : s.centreWhyTip), findsOneWidget);
      await open(s.centreInterest);
      expect(find.text(s.centreInterestTip),findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Malay secondary screens and password fields render',
      (tester) async {
    controller.player =
        controller.engine.createPlayer('Home', 25, HouseholdTier.T20);
    await controller.setLanguage('ms');
    for (final screen in [
      HelpScreen(controller: controller),
      LoansScreen(controller: controller),
      ResetPasswordScreen(controller: controller)
    ]) {
      await tester.pumpWidget(app(screen));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
    expect(find.text('Kata laluan baharu'), findsOneWidget);
    expect(find.text('Sahkan kata laluan baharu'), findsOneWidget);
  });
}
