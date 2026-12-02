import 'dart:io';
import 'package:rumah_ku_game/src/widgets/part_time_picker.dart';
import 'package:rumah_ku_game/src/widgets/household_neighbourhood.dart';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/career_picker.dart';
import 'package:rumah_ku_game/src/widgets/tutorial_pointer.dart';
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

  testWidgets('players can compare part-time work and cancel or confirm', (tester) async {
    await tester.binding.setSurfaceSize(const Size(640, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final player = controller.engine.createPlayer('Alex', 25, HouseholdTier.B40).copyWith(monthsInRole: 6);
    PartTimeJob? result;
    await tester.pumpWidget(app(child: Scaffold(body: Builder(builder: (context) =>
      Center(child: FilledButton(onPressed: () async { result = await pickPartTime(context,player:player); },child:const Text('Browse')))))));
    for(final confirm in [false,true]) {
      await tester.tap(find.text('Browse')); await tester.pumpAndSettle();
      await tester.tap(find.text('Café crew')); await tester.pumpAndSettle();
      expect(find.text('Switching resets your time toward promotion.'),findsOneWidget);
      if(confirm) await capture(tester,'part-time-comparison');
      await tester.tap(find.text(confirm?'Confirm job choice':'Cancel')); await tester.pumpAndSettle();
      expect(result,confirm?PartTimeJob.cafe:null);
    }
  });
  testWidgets('starting groups display their neighbourhood artwork', (tester) async {
    await tester.binding.setSurfaceSize(const Size(600, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(app(child: Scaffold(body: Column(children:[
      for(final tier in HouseholdTier.values)
        HouseholdNeighbourhood(tier:tier,footer:ListTile(title:Text(tier.label))),
    ]))));
    await tester.pumpAndSettle();
    expect(find.byType(HouseholdNeighbourhood),findsNWidgets(3));
    await capture(tester,'starting-neighbourhoods');
  });

  final nextSetup = find.byKey(const ValueKey('setup-next'));
  final backSetup = find.byKey(const ValueKey('setup-back'));

  Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> nextSteps(WidgetTester tester, int count) async {
    for (var i = 0; i < count; i++) {
      await tapAndSettle(tester, nextSetup);
    }
  }

  testWidgets('exiting the optional tutorial returns to new household setup',
      (tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    final name = find.byType(TextField);
    await tester.enterText(name, 'Practice setup');
    final startingLeft = tester.getTopLeft(name).dx;
    await tester.tap(nextSetup);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(tester.getTopLeft(name).dx, lessThan(startingLeft));
    await tester.pumpAndSettle();
    await nextSteps(tester, 1);
    expect(tester.widget<Slider>(find.byType(Slider)).min, 12);
    await nextSteps(tester, 2);
    final career = find.byKey(const ValueKey('occupation-service'));
    await tester.ensureVisible(career);
    await tester.tap(career);
    await tester.pumpAndSettle();
    final confirm = find.byKey(const ValueKey('confirm-career'));
    await tester.ensureVisible(confirm);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    await nextSteps(tester, 1);
    expect(find.text('Review your household'), findsOneWidget);
    expect(find.text('Practice setup'), findsOneWidget);
    await tapAndSettle(tester, find.text('Play tutorial'));
    expect(find.byIcon(Icons.touch_app_rounded), findsOneWidget);
    final start = find.text('Start practice month');
    await tester.ensureVisible(start);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(find.text('Practice month · 1/6'), findsOneWidget);
    expect(controller.player, isNull);

    await tester.tap(find.text('Exit tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('Review your household'), findsOneWidget);
    expect(find.text('Practice setup'), findsOneWidget);
    expect(controller.player, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'random setup shows the odds and bypasses manual career selection',
      (tester) async {
    if (_writePreviews) {
      await tester.binding.setSurfaceSize(const Size(800, 820));
      addTearDown(() => tester.binding.setSurfaceSize(null));
    }
    await tester.pumpWidget(app());
    final randomMode = find.widgetWithText(ChoiceChip, 'Randomise household');
    expect(find.textContaining('Your chance on each roll'), findsNothing);
    await tester.enterText(find.byType(TextField), 'Keluarga Ceria');
    await tester.ensureVisible(randomMode);
    await tester.tap(randomMode);
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    expect(find.text('Your chance on each roll'),
        findsOneWidget);
    await capture(tester, 'setup-neighbourhood');
    await nextSteps(tester, 2);
    expect(find.byKey(const ValueKey('occupation-service')), findsNothing);
    expect(find.text('Review your household'), findsOneWidget);
    final portrait = find.descendant(
      of: find.widgetWithText(ListTile, 'Keluarga Ceria'),
      matching: find.byType(Image),
    );
    final reviewedAvatar = tester.widget<Image>(portrait).image;
    final reroll = find.widgetWithText(OutlinedButton, 'Reroll household');
    await tester.ensureVisible(reroll);
    await tester.tap(reroll);
    await tester.pump();
    final details = find.byKey(const ValueKey('household-review-details'));
    expect(tester.widget<Opacity>(details).opacity, 0);
    await tester.pumpAndSettle();
    expect(tester.widget<Opacity>(details).opacity, 1);
    expect(tester.widget<Image>(portrait).image, reviewedAvatar);
    final ageLabel = find.byWidgetPredicate((widget) =>
        widget is Text &&
        widget.textSpan?.toPlainText().startsWith('Age: ') == true);
    final reviewedAge = tester.widget<Text>(ageLabel).textSpan!.toPlainText();
    expect(find.descendant(of: find.byType(ExpansionTile), matching: find.byType(LinearProgressIndicator)), findsNothing);
    await tapAndSettle(tester, find.text('Starting career chances'));
    expect(find.descendant(of: find.byType(ExpansionTile), matching: find.byType(LinearProgressIndicator)), findsNWidgets(3));
    await tapAndSettle(tester, backSetup);
    await nextSteps(tester, 1);
    expect(tester.widget<Text>(ageLabel).textSpan!.toPlainText(), reviewedAge);
    expect(tester.widget<FilledButton>(nextSetup).onPressed, isNotNull);
    await tester.runAsync(() async {
      await tester.tap(nextSetup);
      for (var i = 0; i < 100 && controller.player == null; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
    });
    await tester.pumpAndSettle();
    final player = controller.player!;
    expect(player.age, inInclusiveRange(19, 30));
    expect(player.name, 'Keluarga Ceria');
    expect(player.assets.map((asset) => asset.type), [ProductType.home, ProductType.car]);
    final restored = PlayerState.fromJson(player.toJson());
    for (final asset in restored.assets) {
      expect(asset.remainingBalance, 0);
      expect(asset.paymentPlan, PaymentPlan.full);
      expect(find.textContaining(asset.name), findsOneWidget);
    }
    expect(reviewedAge, 'Age: ${player.age}');
    expect([CareerLevel.entry, CareerLevel.experienced, CareerLevel.advanced],
        contains(player.careerLevel));
    expect(tester.takeException(), isNull);
  });

  testWidgets('age 18 skips career and younger players can review school',
      (tester) async {
    await tester.pumpWidget(app());
    await nextSteps(tester, 2);

    void selectAge(double age) =>
        tester.widget<Slider>(find.byType(Slider)).onChanged!(age);

    selectAge(18);
    await tester.pump();
    await nextSteps(tester, 2);
    expect(find.text('Review your household'), findsOneWidget);
    expect(find.text('Your next step at 18'), findsOneWidget);
    expect(find.byKey(const ValueKey('occupation-service')), findsNothing);

    await tapAndSettle(tester, backSetup);
    await tapAndSettle(tester, backSetup);
    selectAge(16);
    await tester.pump();
    await nextSteps(tester, 2);
    await tapAndSettle(tester, find.text('Private school'));
    await nextSteps(tester, 1);
    expect(find.text('Review your household'), findsOneWidget);
    expect(find.text('School: Private institution', findRichText: true),
        findsOneWidget);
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
    final groceryPointer = find.ancestor(
        of: groceries,
        matching: find.byWidgetPredicate(
            (widget) => widget is TutorialPointer && widget.active));
    expect(groceryPointer, findsOneWidget);
    final hand = find.descendant(
        of: groceryPointer, matching: find.byIcon(Icons.touch_app_rounded));
    final categoryStrip = find.ancestor(
      of: groceries,
      matching: find.byWidgetPredicate((widget) =>
          widget is SingleChildScrollView &&
          widget.scrollDirection == Axis.horizontal),
    );
    expect(tester.getRect(hand).top,
        greaterThanOrEqualTo(tester.getRect(categoryStrip).top));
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
      await nextSteps(tester, 4);
      expect(tester.widget<FilledButton>(nextSetup).onPressed, isNull);
      await tester
          .ensureVisible(find.byKey(const ValueKey('occupation-service')));
      await tester.tap(find.byKey(const ValueKey('occupation-service')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('career-picker')), findsOneWidget);
      await tester.ensureVisible(find.byKey(const ValueKey('confirm-career')));
      await tester.tap(find.byKey(const ValueKey('confirm-career')));
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(nextSetup).onPressed, isNotNull);
      await tapAndSettle(tester, backSetup);
      await tapAndSettle(tester, find.byKey(const ValueKey('tier-M40')));
      await nextSteps(tester, 2);
      expect(tester.widget<FilledButton>(nextSetup).onPressed, isNotNull);
      expect(
          find.text(locale == 'en'
              ? 'Review your household'
              : 'Semak isi rumah anda'),
          findsOneWidget);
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
