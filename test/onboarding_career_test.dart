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
import 'package:rumah_ku_game/src/screens/onboarding_screen.dart';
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

  for (final locale in ['en', 'ms']) {
    testWidgets(
        '$locale occupation popup confirms choices and changing tier clears selection',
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
      expect(tester.widget<FilledButton>(startButton).onPressed, isNull);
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
                        tier: HouseholdTier.B40,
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
