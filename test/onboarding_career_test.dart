import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/career_picker.dart';
import 'package:rumah_ku_game/src/screens/help_screen.dart';
import 'package:rumah_ku_game/src/screens/home_screen.dart';
import 'package:rumah_ku_game/src/screens/onboarding_screen.dart';
import 'package:rumah_ku_game/src/screens/shell_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

const _writePreviews = bool.fromEnvironment('WRITE_SETUP_PREVIEWS');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late GameController controller;
  final previewKey = GlobalKey();

  setUp(() async {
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
    if (_writePreviews) {
      final icons = File(
          'C:/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
      if (icons.existsSync()) {
        final loader = FontLoader('MaterialIcons')
          ..addFont(
              Future.value(ByteData.sublistView(icons.readAsBytesSync())));
        await loader.load();
      }
      final font = File('C:/Windows/Fonts/segoeui.ttf');
      if (font.existsSync()) {
        final loader = FontLoader('Preview UI')
          ..addFont(Future.value(ByteData.sublistView(font.readAsBytesSync())));
        await loader.load();
      }
    }
    controller = GameController(GameRepository(supabaseEnabled: false));
  });
  tearDown(() => controller.dispose());

  Widget app({String locale = 'en', bool dark = false, Widget? child}) =>
      MaterialApp(
        locale: Locale(locale),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: ThemeData(
            useMaterial3: true,
            fontFamily: _writePreviews ? 'Preview UI' : null,
            colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF215DA8),
                brightness: dark ? Brightness.dark : Brightness.light)),
        builder: (context, child) =>
            RepaintBoundary(key: previewKey, child: child!),
        home: child ?? OnboardingScreen(controller: controller),
      );

  Future<void> capture(WidgetTester tester, String name) async {
    if (!_writePreviews) return;
    await tester.runAsync(() async {
      final boundary = previewKey.currentContext!.findRenderObject()!
          as RenderRepaintBoundary;
      final snapshot = await boundary.toImage(pixelRatio: 1);
      final bytes = await snapshot.toByteData(format: ui.ImageByteFormat.png);
      final folder = Directory('output/ui')..createSync(recursive: true);
      await File('${folder.path}/$name.png')
          .writeAsBytes(bytes!.buffer.asUint8List());
      snapshot.dispose();
    });
  }

  testWidgets('exiting the optional tutorial returns to new household setup',
      (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(tester.widget<Slider>(find.byType(Slider)).min, 12);
    final name = find.byType(TextField);
    await tester.enterText(name, 'Practice setup');
    await tester.ensureVisible(find.text('Play tutorial'));
    await tester.tap(find.text('Play tutorial'));
    await tester.pumpAndSettle();
    final career = find.byKey(const ValueKey('occupation-service'));
    await tester.ensureVisible(career);
    await tester.tap(career);
    await tester.pumpAndSettle();
    final confirm = find.byKey(const ValueKey('confirm-career'));
    await tester.ensureVisible(confirm);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    final start = find.text('Start practice month');
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(find.text('Practice month · 1/6'), findsOneWidget);
    expect(controller.player, isNull);

    await tester.tap(find.text('Exit tutorial'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(name).controller!.text, 'Practice setup');
    expect(controller.player, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('random setup shows the odds and bypasses manual career selection',
      (tester) async {
    await tester.pumpWidget(app());
    final randomMode = find.widgetWithText(ChoiceChip, 'Randomise household');
    await tester.ensureVisible(randomMode);
    await tester.tap(randomMode);
    await tester.pumpAndSettle();

    expect(find.text('B40 80%  •  M40 18%  •  T20 2%'), findsOneWidget);
    expect(find.byKey(const ValueKey('occupation-service')), findsNothing);
    final start = find.widgetWithText(FilledButton, 'Start household');
    expect(tester.widget<FilledButton>(start).onPressed, isNotNull);
    await tester.ensureVisible(start);
    await tester.runAsync(() async {
      await tester.tap(start);
      for (var i = 0; i < 100 && controller.player == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    final player = controller.player!;
    expect(player.age, inInclusiveRange(19, 30));
    expect(player.careerLevel, CareerLevel.entry);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the replay walks through real actions without changing the save',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final saved = controller.engine
        .createPlayer('Saved household', 25, HouseholdTier.B40);
    controller.player = saved;
    await tester.pumpWidget(app(child: HelpScreen(controller: controller)));
    await tester.tap(find.text('Replay tutorial'));
    await tester.pumpAndSettle();

    final next = find.widgetWithText(TextButton, 'Next tutorial step');
    Future<void> advance() async {
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    await advance();
    expect(find.text('Practice month · 2/6'), findsOneWidget);
    expect(tester.widget<TextButton>(next).onPressed, isNull);
    final groceries = find.widgetWithText(ChoiceChip, 'Groceries');
    final shopScroll = find.byWidgetPredicate((widget) =>
        widget is Scrollable && widget.axisDirection == AxisDirection.down);
    await tester.scrollUntilVisible(groceries, 140, scrollable: shopScroll);
    await tester.pumpAndSettle();
    await tester.tap(groceries);
    await tester.pumpAndSettle();
    final rice = find.text('Rice');
    await tester.scrollUntilVisible(rice, 140, scrollable: shopScroll);
    await tester.pumpAndSettle();
    await tester.tap(rice);
    await tester.pumpAndSettle();
    final shopStrings = appStrings(tester.element(find.text('Rice').last));
    await tester.tap(find.text(shopStrings.shopAddToBasket('RM 28.00')));
    await tester.pumpAndSettle();
    expect(tester.widget<TextButton>(next).onPressed, isNull);
    await tester.tap(find.text(shopStrings.shopReviewBasket('RM 28.00')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(shopStrings.increasePurchaseQuantity));
    await tester.pumpAndSettle();
    expect(find.text(shopStrings.shopCheckout('RM 56.00')), findsOneWidget);
    await tester.tap(find.byTooltip(shopStrings.decreasePurchaseQuantity));
    await tester.pumpAndSettle();
    await tester.tap(find.text(shopStrings.shopCheckout('RM 28.00')));
    await tester.pumpAndSettle();

    await advance();
    expect(find.text('Practice month · 3/6'), findsOneWidget);
    expect(tester.widget<TextButton>(next).onPressed, isNull);
    final purchases = find.text("This month's purchases");
    await tester.ensureVisible(purchases);
    await tester.tap(purchases);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rice'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove and refund'));
    await tester.pumpAndSettle();
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();

    await advance();
    expect(find.text('Practice month · 4/6'), findsOneWidget);
    await advance();
    expect(find.text('Practice month · 5/6'), findsOneWidget);
    await tester.tap(find.text('Used Compact Car'));
    await tester.pumpAndSettle();
    expect(find.textContaining('RM 350.00'), findsWidgets);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();

    await advance();
    expect(find.text('Practice month · 6/6'), findsOneWidget);
    final practice =
        tester.widget<ShellScreen>(find.byType(ShellScreen)).controller;
    expect(practice.player!.purchases, isEmpty);
    final endMonth = find.text('End month & calculate results');
    await tester.scrollUntilVisible(
      endMonth,
      280,
      scrollable: find
          .descendant(
            of: find.byType(HomeScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await Scrollable.ensureVisible(tester.element(endMonth), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(endMonth);
    await tester.pumpAndSettle();
    final scenario = find.byKey(const ValueKey('scenario-choice-0'));
    if (scenario.evaluate().isNotEmpty) {
      await tester.ensureVisible(scenario);
      await tester.tap(scenario);
      await tester.pumpAndSettle();
    }
    expect(find.text('Budget Score'), findsWidgets);
    expect(find.text('Household Wellbeing'), findsWidgets);
    expect(find.text('Unfinished quests'), findsOneWidget);
    await tester.tap(find.text('Finish tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('Replay tutorial'), findsOneWidget);
    expect(controller.player, same(saved));
    expect(controller.spendingHistory, isEmpty);
    expect(tester.takeException(), isNull);
  });

  for (final locale in ['en', 'ms']) {
    testWidgets(
        '$locale occupation popup confirms choices and changing tier preserves selection',
        (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(app(locale: locale));
      await tester.pumpAndSettle();
      final startButton = find.widgetWithText(FilledButton,
          locale == 'en' ? 'Start household' : 'Mulakan isi rumah');
      expect(tester.widget<FilledButton>(startButton).onPressed, isNull);
      await tester
          .ensureVisible(find.byKey(const ValueKey('occupation-service')));
      await tester.tap(find.byKey(const ValueKey('occupation-service')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('career-picker')), findsOneWidget);
      await tester.ensureVisible(find.byKey(const ValueKey('confirm-career')));
      await tester.tap(find.byKey(const ValueKey('confirm-career')));
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(startButton).onPressed, isNotNull);
      await tester.ensureVisible(find.byKey(const ValueKey('tier-M40')));
      await tester.tap(find.byKey(const ValueKey('tier-M40')));
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(startButton).onPressed, isNotNull);
      await capture(tester, 'setup-$locale');
      expect(tester.takeException(), isNull);
    });
  }

  for (final dark in [false, true]) {
    testWidgets('job grid shows saved Senior statistics, dark=$dark',
        (tester) async {
      tester.view.physicalSize = const Size(1100, 850);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(app(
          dark: dark,
          child: Builder(
              builder: (context) => Scaffold(
                      body: Center(
                          child: FilledButton(
                    onPressed: () => showCareerPicker(context,
                        level: CareerLevel.entry,
                        selected: CareerPath.technical,
                        progress: const {
                          'technical': CareerProgress(
                              completedJobs: 25, totalEarnings: 64000)
                        },
                        readOnly: true),
                    child: const Text('Open'),
                  ))))));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text('Senior'), findsOneWidget);
      expect(find.text('25 completed jobs'), findsOneWidget);
      expect(find.text('Earned RM 64,000.00'), findsOneWidget);
      expect(find.text('100%'), findsOneWidget);
      await capture(tester, dark ? 'career-popup-dark' : 'career-popup');
      expect(tester.takeException(), isNull);
    });
  }
}
