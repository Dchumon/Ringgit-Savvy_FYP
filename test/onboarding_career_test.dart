import 'dart:io';
import 'package:rumah_ku_game/src/widgets/part_time_picker.dart';
import 'package:rumah_ku_game/src/widgets/household_neighbourhood.dart';
import 'package:rumah_ku_game/src/widgets/household_review.dart';
import 'package:rumah_ku_game/src/widgets/common.dart' show ringgit;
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
import 'package:rumah_ku_game/src/screens/settings_screen.dart';
import 'package:rumah_ku_game/src/screens/shell_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

const _writePreviews = bool.fromEnvironment('WRITE_SETUP_PREVIEWS');

class _OnboardingController extends GameController {
  _OnboardingController() : super(GameRepository(supabaseEnabled: false));

  ({String name, List<OwnedAsset> assets})? householdRequest;

  @override
  Future<void> createPlayer(
    String name,
    int age,
    HouseholdTier tier, {
    CareerPath careerPath = CareerPath.service,
    bool privateSchool = false,
    bool chooseAt18 = false,
    CareerLevel careerLevel = CareerLevel.entry,
    List<OwnedAsset> startingAssets = const [],
    PlayerState? startingProfile, PartTimeJob? partTimeJob,
    String avatarId = 'malay_male',
  }) async {
    householdRequest = (name: name, assets: startingAssets);
  }
}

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
      expect(find.text('+4 Stress'),findsOneWidget);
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

  for (final (width, height, locale) in [
    (320, 640, 'ms'), (390, 844, 'en'), (1280, 820, 'en')
  ]) {
    testWidgets('review shows costs and edits avatar without reroll at $width',
        (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width.toDouble(), height.toDouble());
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(app(locale: locale, dark: locale == 'ms'));
      final s = appStrings(tester.element(find.byType(OnboardingScreen)));
      await tester.enterText(find.byType(TextField), 'Keluarga Ceria');
      await tapAndSettle(tester, find.text(s.setupRandomise));
      await nextSteps(tester, 2);
      final review = find.byType(HouseholdReview);
      final original = tester.widget<HouseholdReview>(review);
      final p = original.profile;
      expect(find.byKey(const ValueKey('review-edit-tier')), findsNothing);
      expect(find.byKey(const ValueKey('review-edit-work')), findsNothing);
      final left = controller.engine.afterEssentialTargets(p);
      expect(find.text(left < 0 ? s.reviewShort : s.reviewAvailable), findsOneWidget);
      expect(find.text(ringgit(left.abs())), findsWidgets);
      expect(find.text(ringgit(p.bankBalance)), findsWidgets);
      final budget = tester.getTopLeft(find.text(s.reviewMoney));
      final work = tester.getTopLeft(find.text(s.reviewWork));
      if (width >= 1000) {
        expect(work.dx, greaterThan(budget.dx));
        expect(work.dy, closeTo(budget.dy, 1));
      } else {
        expect(work.dy, greaterThan(budget.dy));
      }
      await tapAndSettle(tester, find.byTooltip(s.reviewEdit));
      expect(find.text(s.avatarPick), findsOneWidget);
      expect(find.byType(Slider), findsNothing);
      final other = original.avatarId == 'malay_male';
      await tapAndSettle(tester, find.text(other ? s.avatarMalayF : s.avatarMalayM));
      await nextSteps(tester, 1);
      final edited = tester.widget<HouseholdReview>(review);
      expect(edited.avatarId, isNot(original.avatarId));
      expect(edited.profile.toJson(), p.toJson());
      await tester.ensureVisible(find.text(s.startingCareerChances));
      await tester.pumpAndSettle();
      expect(nextSetup.hitTestable(), findsOneWidget);
      expect(find.text(s.playTutorial).hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('custom review edits, cancels and routes age changes safely', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 680));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(app(dark: true));
    final review = find.byType(HouseholdReview);
    Future<void> edit(String field) =>
        tapAndSettle(tester, find.byKey(ValueKey('review-edit-$field')));
    Future<void> age(double value) async {
      tester.widget<Slider>(find.byType(Slider)).onChanged!(value);
      await tester.pumpAndSettle();
    }

    expect(find.text('Recommended'), findsOneWidget);
    await nextSteps(tester, 1);
    expect(find.text('Create your character'), findsOneWidget);
    await age(18);
    await nextSteps(tester, 2);
    expect(find.byKey(const ValueKey('review-edit-work')), findsNothing);
    await edit('name');
    await tester.enterText(find.byType(TextFormField), 'Sunrise');
    await tapAndSettle(tester, find.text('Save'));
    expect(tester.widget<HouseholdReview>(review).name, 'Sunrise');
    await edit('tier');
    await tapAndSettle(tester, find.byKey(const ValueKey('tier-T20')));
    await tapAndSettle(tester, backSetup);
    expect(tester.widget<HouseholdReview>(review).tier, HouseholdTier.B40);
    await edit('tier');
    await tapAndSettle(tester, find.byKey(const ValueKey('tier-M40')));
    await nextSteps(tester, 1);
    expect(tester.widget<HouseholdReview>(review).tier, HouseholdTier.M40);
    await edit('age');
    await age(25);
    await nextSteps(tester, 1);
    expect(tester.widget<FilledButton>(nextSetup).onPressed, isNull);
    await tapAndSettle(tester, backSetup);
    expect(tester.widget<HouseholdReview>(review).age, 18);
    await edit('age');
    await age(15);
    await nextSteps(tester, 1);
    await tapAndSettle(tester, find.text('Private school'));
    await nextSteps(tester, 1);
    expect(tester.widget<HouseholdReview>(review).privateSchool, isTrue);
    await edit('work');
    await tapAndSettle(tester, find.text('Private school'));
    await nextSteps(tester, 1);
    expect(tester.widget<HouseholdReview>(review).privateSchool, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard and bill fit narrow and wide windows', (tester) async {
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    controller.guestMode = true;
    controller.player = controller.engine.createPlayer('Amira', 25, HouseholdTier.B40).copyWith(avatarId: 'malay_female', assets: [
      const OwnedAsset(id:'terrace_home_1',name:'Rumah Teres',type:ProductType.home,purchasePrice:0,resaleValue:0,remainingBalance:0,monthlyPayment:450,paymentPlan:PaymentPlan.rent,icon:'condo')
    ]);
    for(final (width,height,locale) in [(1280,800,'en'),(390,844,'en'),(320,640,'ms')]){
      tester.view.physicalSize=Size(width.toDouble(),height.toDouble());
      await tester.pumpWidget(app(locale:locale,dark:locale=='ms',child:ShellScreen(controller:controller)));
      await tester.pumpAndSettle();
      final strings=appStrings(tester.element(find.byType(HomeScreen)));
      expect(find.text(strings.dashDue),findsOneWidget);
      expect(find.text(strings.dashCareer),findsOneWidget);
      if(_writePreviews){
        await tester.runAsync(()=> Future<void>.delayed(const Duration(milliseconds:400)));
        await tester.pumpAndSettle();
      }
      await capture(tester,'dashboard-$width');
      await tapAndSettle(tester,find.text(strings.dashCareer));
      await tapAndSettle(tester,find.byTooltip('${strings.howToPlay} · ${strings.dashCareer}'));
      expect(find.text(strings.guideShifts),findsOneWidget);
      await tapAndSettle(tester,find.text(strings.closeCareerPopup));
      await tapAndSettle(tester,find.byType(CloseButton));
      await tapAndSettle(tester,find.text(strings.dashBills));
      await capture(tester,'receipt-$width');
      await tapAndSettle(tester,find.byType(CloseButton));
      expect(tester.takeException(),isNull);
    }
  });

  testWidgets('exiting the optional tutorial starts the real household',
      (tester) async {
    final onboarding = _OnboardingController();
    addTearDown(onboarding.dispose);
    await tester.pumpWidget(app(child: OnboardingScreen(controller: onboarding)));
    await tester.pumpAndSettle();
    final name = find.byType(TextField);
    await tester.enterText(name, 'Practice setup');
    final startingLeft = tester.getTopLeft(name).dx;
    await tester.tap(nextSetup);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
    expect(tester.getTopLeft(name).dx, lessThan(startingLeft));
    await tester.pumpAndSettle();
    expect(find.text('Create your character'), findsOneWidget);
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
    expect(find.textContaining('Step 1 of 10'), findsOneWidget);
    expect(onboarding.householdRequest, isNull);

    await tester.tap(find.text('Exit tutorial'));
    await tester.pumpAndSettle();
    expect(find.text('Exit tutorial'), findsNothing);
    expect(tester.takeException(), isNull);
    expect(onboarding.householdRequest?.name, 'Practice setup');
    expect(onboarding.householdRequest?.assets, isEmpty);
  });

  testWidgets(
      'random setup shows the odds and bypasses manual career selection',
      (tester) async {
    if (_writePreviews) {
      await tester.binding.setSurfaceSize(const Size(800, 820));
      addTearDown(() => tester.binding.setSurfaceSize(null));
    }
    await tester.pumpWidget(app());
    final randomMode = find.byKey(const ValueKey('setup-random'));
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
    expect(player.age, inInclusiveRange(18, 45));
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
    await nextSteps(tester, 1);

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

  testWidgets('the practice card adapts to desktop and mobile from Settings',
      (tester) async {
    tester.view.physicalSize = const Size(1120, 760);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final saved = controller.engine
        .createPlayer('Saved household', 16, HouseholdTier.B40)
        .copyWith(month: 4);
    controller.player = saved;
    final settings = find.byType(SettingsScreen);
    await tester.pumpWidget(app(child: SettingsScreen(controller: controller)));
    await tapAndSettle(tester, find.text('Replay tutorial'));

    final practice =
        tester.widget<ShellScreen>(find.byType(ShellScreen)).controller;
    expect(practice.player!.age, 16);
    expect(practice.player!.month, 1);
    final title = find.text('Plan your month');
    final balance = find.textContaining('Monthly net before event ·');
    expect(tester.getTopLeft(balance).dx,
        greaterThan(tester.getTopRight(title).dx));
    expect(find.text('Go to Home'), findsNothing);

    tester.view.physicalSize = const Size(390, 844);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(balance).dy,
        greaterThan(tester.getBottomLeft(title).dy));
    expect(tester.getBottomLeft(find.byType(HomeScreen)).dy,
        closeTo(tester.getTopLeft(find.byType(NavigationBar)).dy, 1));
    await tapAndSettle(
        tester, find.widgetWithText(NavigationDestination, 'Shop'));
    await tapAndSettle(tester, find.text('Go to Home'));
    expect(practice.selectedTab, 0);
    expect(find.text('Go to Home'), findsNothing);
    await tapAndSettle(tester, find.text('Skip step'));
    expect(find.text('Shop with your allowance'), findsOneWidget);
    await tapAndSettle(tester, find.text('Back'));
    expect(title, findsOneWidget);
    await tapAndSettle(tester, find.text('Exit tutorial'));

    expect(settings, findsOneWidget);
    expect(controller.player, same(saved));
    expect(controller.spendingHistory, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('practice retries compare real choices without changing the save',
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

    final next = find.text('Skip step');


    await capture(tester,'coach-mobile');
    await tapAndSettle(tester,find.byKey(const ValueKey('monthly-plan')));
    expect(find.text('Monthly plan'), findsOneWidget);
    await tapAndSettle(tester,find.byType(CloseButton));
    expect(find.text('Step 2 of 10'), findsOneWidget);
    await tapAndSettle(tester,find.byKey(const ValueKey('home-payslip')));
    expect(find.text('Available income'), findsOneWidget);
    await tapAndSettle(tester,find.byType(CloseButton));
    expect(find.text('Step 3 of 10'), findsOneWidget);
    await capture(tester,'coach-bills');
    await tapAndSettle(tester,find.text('Utilities due'));
    await tapAndSettle(tester,find.text('Pay RM 60.00'));
    expect(find.text('PAID'), findsOneWidget);
    await tapAndSettle(tester,find.text('Continue'));
    expect(find.text('Step 4 of 10'), findsOneWidget);
    expect(find.text('Cover essentials'), findsOneWidget);
    expect(find.textContaining('Still needed'), findsOneWidget);
    final groceries = find.text('Seri Pagi');
    final shopScroll = find.descendant(
      of: find.byType(ShopScreen),
      matching: find.byWidgetPredicate((widget) =>
          widget is Scrollable && widget.axisDirection == AxisDirection.down),
    );
    await tester.scrollUntilVisible(groceries, 140, scrollable: shopScroll);
    await tester.pumpAndSettle();
    final groceryPointer = find.ancestor(
        of: groceries,
        matching: find.byWidgetPredicate(
            (widget) => widget is TutorialPointer && widget.active));
    expect(groceryPointer, findsOneWidget);
    final hand = find.descendant(
        of: groceryPointer, matching: find.byIcon(Icons.touch_app_rounded));
    expect(hand, findsOneWidget);
    await tester.tap(groceries);
    await tester.pumpAndSettle();
    await capture(tester,'coach-shop');
    final rice = find.text('Rice');
    await tester.scrollUntilVisible(rice, 140, scrollable: shopScroll);
    await tester.pumpAndSettle();
    await tester.tap(rice);
    await tester.pumpAndSettle();
    final shopStrings = appStrings(tester.element(find.text('Rice').last));
    await tester.tap(find.text(shopStrings.shopAddToBasket('RM 28.00')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(shopStrings.shopReviewBasket('RM 28.00')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(shopStrings.increasePurchaseQuantity));
    await tester.pumpAndSettle();
    expect(find.text(shopStrings.shopCheckout('RM 56.00')), findsOneWidget);
    await tester.tap(find.byTooltip(shopStrings.decreasePurchaseQuantity));
    await tester.pumpAndSettle();
    await tester.tap(find.text(shopStrings.shopCheckout('RM 28.00')));
    await tester.pumpAndSettle();
    ScaffoldMessenger.of(tester.element(next)).hideCurrentSnackBar();
    await tester.pumpAndSettle();

    expect(find.text('Step 5 of 10'), findsOneWidget);
    final purchases = find.text("This month's purchases");
    await Scrollable.ensureVisible(tester.element(purchases), alignment: .5);
    await tester.pumpAndSettle();
    await tapAndSettle(tester, purchases);
    await tester.tap(find.text('Rice'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove and refund'));
    await tester.pumpAndSettle();
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();

    expect(find.text('Step 6 of 10'), findsOneWidget);
    await tapAndSettle(tester,find.text('Lower stress is better.'));
    await tapAndSettle(tester,find.byType(CloseButton));
    expect(find.text('Step 7 of 10'), findsOneWidget);
    await tapAndSettle(tester,find.text('Try shopping quest'));
    await tapAndSettle(tester,find.byType(ChoiceChip).last);
    await tapAndSettle(tester,find.text('Check answer'));
    expect(find.text('Correct'),findsOneWidget);
    await tapAndSettle(tester,find.text('Close'));
    expect(find.text('Step 8 of 10'), findsOneWidget);
    final practiceCar = find.text('Used Compact Car');
    await Scrollable.ensureVisible(tester.element(practiceCar), alignment: .5);
    await tester.pumpAndSettle();
    await tapAndSettle(tester, practiceCar);
    expect(find.textContaining('RM 350.00'), findsWidgets);
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();

    expect(find.text('Step 9 of 10'), findsOneWidget);
    await tapAndSettle(tester,find.byKey(const ValueKey('manage-cover')));
    await tapAndSettle(tester,find.byKey(const ValueKey('cover-medical')));
    await tapAndSettle(tester,find.byKey(const ValueKey('save-cover')));
    expect(find.text('Step 10 of 10'), findsOneWidget);
    final practice =
        tester.widget<ShellScreen>(find.byType(ShellScreen)).controller;
    expect(practice.player!.premiums, 30);
    final income = practice.player!.monthlyIncome;
    expect(practice.player!.purchases, isEmpty);
    Future<void> finishMonth(int choice) async {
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
      expect(find.text('Festive season'), findsOneWidget);
      expect(find.textContaining('Projected monthly net ·'), findsNWidgets(2));
      await tapAndSettle(tester,
          find.byKey(ValueKey('scenario-choice-$choice')));
    }
    await finishMonth(0);
    expect(find.text('Budget Score'), findsWidgets);
    expect(find.textContaining('You were short on'), findsOneWidget);
    final firstScore = practice.player!.healthScore;
    final firstWellbeing = practice.player!.wellbeing;
    await tapAndSettle(tester, find.text('Try again'));
    expect(practice.player!.month, 1);
    expect(practice.player!.monthlyIncome, income);
    expect(practice.player!.premiums, 0);
    expect(practice.player!.bankBalance, 2000);
    expect(practice.player!.purchases, isEmpty);
    expect(practice.spendingHistory, isEmpty);
    expect(practice.player!.wellbeing.health, 70);
    final riceItem = ShopScreenState.catalog.singleWhere((item) => item.id == 'value_rice');
    final clinic = ShopScreenState.catalog.singleWhere((item) => item.id == 'clinic');
    expect(practice.buyBasket({riceItem: 5, clinic: 1}), isNull);
    await tester.pumpAndSettle();
    practice.payUtilityReceipt();
    await tester.pumpAndSettle();
    await finishMonth(1);
    expect(find.text('Change from your last attempt'), findsOneWidget);
    expect(practice.player!.healthScore, greaterThan(firstScore));
    expect(practice.player!.wellbeing.health, greaterThan(firstWellbeing.health));
    expect(practice.player!.wellbeing.stress, lessThan(firstWellbeing.stress));
    expect(practice.player!.wellbeing.joy, lessThan(firstWellbeing.joy));
    await tapAndSettle(tester, find.text('Return to my game'));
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
      await nextSteps(tester, 3);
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
      final strings = appStrings(tester.element(find.byType(HouseholdReview)));
      expect(find.text(strings.reviewRange), findsOneWidget);
      expect(find.text(strings.reviewAvailable), findsOneWidget);
      expect(find.text(strings.reviewStarting), findsNothing);
      expect(find.textContaining('RM 1,503.35'), findsOneWidget);
      expect(find.textContaining('RM 1,890.85'), findsOneWidget);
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
