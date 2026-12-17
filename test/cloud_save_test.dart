import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/widgets/residence_scene.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/localization.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/screens/cloud_restore_screen.dart';
import 'package:rumah_ku_game/src/screens/shell_screen.dart';
import 'package:rumah_ku_game/src/screens/home_screen.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/screens/settings_screen.dart';
import 'package:rumah_ku_game/src/screens/onboarding_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SaveRepository extends GameRepository {
  SaveRepository() : super(supabaseEnabled: false);
  PlayerState? stored;
  bool failLoad = false;
  bool failSave = false;
  bool conflict = false;
  int loads = 0;
  int saves = 0;
  Completer<void>? loadBarrier;
  Completer<void>? historyBarrier;
  bool failHistory = false;

  @override
  User get currentUser => User(id: 'test-account', appMetadata: const {},
      userMetadata: const {}, aud: 'authenticated', createdAt: '');

  @override
  Future<PlayerState?> initialize() async {
    loads++;
    await loadBarrier?.future;
    loadError = failLoad ? 'Could not load your saved game. Retry loading.' : null;
    cloudConnected = !failLoad;
    return failLoad || stored == null ? null : PlayerState.fromJson(stored!.toJson());
  }

  @override
  Future<void> save(PlayerState state) async {
    if (conflict) throw SaveConflict();
    if (failSave) throw StateError('Offline');
    saves++;
    stored = PlayerState.fromJson(state.toJson());
  }

  @override
  Future<List<SpendingMonth>> loadHistory() async => [];

  @override
  Future<void> recordMonth(SpendingMonth month, HouseholdTier tier, int xpGained, {required String createdAt}) async {
    await historyBarrier?.future;
    if (failHistory) throw StateError('History unavailable');
  }
}

class ProfileRepository extends SaveRepository {
  final profiles = <HouseholdSlot, PlayerState>{};
  final histories = <HouseholdSlot, List<SpendingMonth>>{};
  bool otherProfileUnavailable = false;

  @override
  Future<void> clearBankruptSlot() async {
    if (failSave) throw StateError('Offline');
    if (conflict) throw SaveConflict();
    profiles.remove(activeHousehold);
  }

  @override
  Future<PlayerState?> initialize() async {
    cloudConnected = true;
    return loadHousehold(activeHousehold);
  }

  @override
  Future<PlayerState?> loadHousehold(HouseholdSlot slot) async {
    if (slot == HouseholdSlot.secondary && otherProfileUnavailable) {
      throw StateError('Unavailable');
    }
    return profiles[slot];
  }

  @override
  Future<void> save(PlayerState state) async {
    profiles[activeHousehold] = PlayerState.fromJson(state.toJson());
  }

  @override
  Future<List<SpendingMonth>> loadHistory() => loadHouseholdHistory(activeHousehold);

  @override
  Future<List<SpendingMonth>> loadHouseholdHistory(HouseholdSlot slot) async =>
      List.of(histories[slot] ?? []);

  @override
  Future<void> recordMonth(SpendingMonth month, HouseholdTier tier, int xpGained, {required String createdAt}) async {
    (histories[activeHousehold] ??= []).insert(0, month);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    for (final name in ['xyz.luan/audioplayers.global', 'xyz.luan/audioplayers.global/events']) {
      messenger.setMockMethodCallHandler(MethodChannel(name), (_) async => null);
    }
    messenger.setMockMethodCallHandler(const MethodChannel('xyz.luan/audioplayers'), (call) async {
      if (call.method == 'create') {
        final id = (call.arguments as Map)['playerId'];
        messenger.setMockMethodCallHandler(MethodChannel('xyz.luan/audioplayers/events/$id'), (_) async => null);
      }
      return null;
    });
  });

  SaveRepository savedRepository() => SaveRepository()
    ..stored = GameEngine().createPlayer('Saved family', 30, HouseholdTier.B40)
        .copyWith(month: 6, bankBalance: 2345, purchaseSpending: const {'Groceries': 50});

  test('ATM changes persist only in the selected household and stale taps are rejected', () async {
    final base = GameEngine().createPlayer('Family', 25, HouseholdTier.B40)
        .copyWith(bankBalance: 100);
    final repo = ProfileRepository()
      ..profiles[HouseholdSlot.primary] = base
      ..profiles[HouseholdSlot.secondary] = base;
    final c = GameController(repo);
    addTearDown(c.dispose);
    await c.initialize();
    final before = c.player!;
    expect(c.transferSavings(before, 999, deposit: true), isFalse);
    expect(c.transferSavings(before, 10001, deposit: true), isFalse);
    expect(c.transferSavings(before, 1250, deposit: true), isTrue);
    expect(c.transferSavings(before, 1250, deposit: true), isFalse);
    await c.retryCloudSave();
    await c.switchHousehold();
    expect(c.player!.savingsBalance, 0);
    await c.switchHousehold();
    expect(c.player!.savingsBalance, 12.50);
    expect(c.player!.bankBalance, 87.50);
    expect(c.transferSavings(c.player!, 1251, deposit: false), isFalse);
    expect(c.transferSavings(c.player!, 1250, deposit: false), isTrue);
    await c.retryCloudSave();
    expect(c.player!.bankBalance, 100);
    expect(c.player!.purchaseTotal, 0);
  });

  test('a stale cloud save explains why retry cannot replace it', () async {
    final repository = savedRepository()..conflict = true;
    final controller = GameController(repository)..player = repository.stored;
    addTearDown(controller.dispose);
    await controller.retryCloudSave();
    expect(controller.saveError, contains('Reload'));
    expect(controller.canRetrySave, isFalse);
    expect(repository.saves, 0);
  });

  test('a late history error cannot follow a player into guest mode', () async {
    final repository = savedRepository()
      ..historyBarrier = Completer<void>()
      ..failHistory = true;
    final controller = GameController(repository)..player = repository.stored;
    addTearDown(controller.dispose);
    await controller.endMonth();
    await controller.leaveSession();
    controller.playAsGuest();
    repository.historyBarrier!.complete();
    await Future<void>.delayed(Duration.zero);
    expect(controller.historyError, isNull);
    expect(controller.canRetrySave, isFalse);
    expect(controller.saving, isFalse);
  });

  test('a sign-in palette survives an auth redirect and updates the restored save', () async {
    const key = 'ringgit_savvy_pending_color_theme';
    SharedPreferences.setMockInitialValues({key: 'blue'});
    final repository = savedRepository();
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    await controller.initialize();

    expect(controller.colorTheme, AppColorTheme.blue);
    expect(repository.stored!.colorTheme, AppColorTheme.blue);
    expect(repository.stored!.bankBalance, 2345);
    expect((await SharedPreferences.getInstance()).getString(key), isNull);
    expect(repository.saves, 1);
  });

  test('two account households keep separate progress and monthly history', () async {
    final repository = ProfileRepository()
      ..profiles[HouseholdSlot.primary] =
          GameEngine().createPlayer('First family', 25, HouseholdTier.B40)
              .copyWith(month: 6, bankBalance: 2345);
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    await controller.initialize();
    await controller.endMonth();
    await controller.retryCloudSave();
    repository.otherProfileUnavailable = true;
    expect(await controller.switchHousehold(), isNotNull);
    expect(controller.householdSlot, HouseholdSlot.primary);
    expect(controller.player!.name, 'First family');
    repository.otherProfileUnavailable = false;

    expect(await controller.switchHousehold(), isNull);
    expect(controller.player, isNull);
    expect(controller.spendingHistory, isEmpty);
    await controller.createPlayer('Second family', 35, HouseholdTier.M40);
    await controller.endMonth();
    await controller.retryCloudSave();
    expect(controller.spendingHistory.single.month, 1);
    expect(await controller.switchHousehold(), isNull);
    expect(controller.player!.name, 'First family');
    expect(controller.player!.month, 7);
    expect(controller.spendingHistory.single.month, 6);
    expect(await controller.switchHousehold(), isNull);
    expect(controller.player!.name, 'Second family');
    expect(controller.spendingHistory.single.month, 1);
  });

  testWidgets('the Settings icon opens language, appearance and reset controls',
      (tester) async {
    final controller = GameController(savedRepository())
      ..player = GameEngine().createPlayer('Family', 25, HouseholdTier.B40)
      ..guestMode = true;
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(home: ShellScreen(controller: controller)));
    await tester.tap(find.byType(SettingsButton));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Open household 2'), findsNothing);
    await tester.tap(find.text('Dark mode'));
    await tester.pumpAndSettle();
    expect(controller.player!.themeDark, isTrue);
    final updates = lookupAppLocalizations(const Locale('en')).releaseTitle;
    await tester.ensureVisible(find.text(updates));
    await tester.tap(find.text(updates));
    await tester.pumpAndSettle();
    expect(find.text('Version 6.5'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Reset progress'));
    await tester.tap(find.text('Reset progress'));
    await tester.pumpAndSettle();
    expect(find.text('Reset progress?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(controller.player!.name, 'Family');
  });

  testWidgets('Home avatar saves per household and Settings can cancel an edit',
      (tester) async {
    final first = GameEngine().createPlayer('Family', 25, HouseholdTier.B40)
        .copyWith(avatarId: 'malay_male');
    final repo = ProfileRepository()
      ..cloudConnected = true
      ..profiles[HouseholdSlot.primary] = first
      ..profiles[HouseholdSlot.secondary] = first;
    final controller = GameController(repo)
      ..sessionSelected = true
      ..player = first;
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(home: ListenableBuilder(
      listenable: controller,
      builder: (_, __) => ShellScreen(controller: controller),
    )));
    Future<void> tap(Finder target) async {
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    final edit = find.byTooltip('Change avatar');
    expect(find.descendant(of: edit, matching: find.byIcon(Icons.edit_rounded)), findsOneWidget);
    await tap(edit);
    await tap(find.text('Malay female'));
    await tap(find.text('Save'));
    expect(controller.player!.avatarId, 'malay_female');
    expect((await repo.initialize())!.avatarId, 'malay_female');
    expect(repo.profiles[HouseholdSlot.secondary]!.avatarId, 'malay_male');
    await tap(find.byType(SettingsButton));
    await tap(find.text('Change avatar'));
    await tap(find.text('Malay male'));
    await tap(find.text('Cancel'));
    expect(controller.player!.avatarId, 'malay_female');
    expect(controller.player!.bankBalance, first.bankBalance);
  });

  testWidgets('signed-in players can return from an empty second household slot',
      (tester) async {
    final first = GameEngine().createPlayer('Primary family', 25, HouseholdTier.B40);
    final repository = ProfileRepository()
      ..cloudConnected = true
      ..profiles[HouseholdSlot.primary] = first;
    final controller = GameController(repository)
      ..player = first
      ..sessionSelected = true;
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(
      home: AnimatedBuilder(
        animation: controller,
        builder: (_, __) => controller.player == null
            ? OnboardingScreen(controller: controller)
            : ShellScreen(controller: controller),
      ),
    ));
    await tester.tap(find.byType(SettingsButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open household 2'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsNothing);
    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tester.tap(find.text('Open household 1'));
    await tester.pumpAndSettle();
    expect(controller.player!.name, 'Primary family');
    expect(find.byType(ShellScreen), findsOneWidget);
  });

  testWidgets('bankruptcy survives switching, confirmed restart leaves setup empty',
      (tester) async {
    final first = GameEngine().createPlayer('Primary family', 25, HouseholdTier.B40);
    final second = GameEngine().createPlayer('Second family', 30, HouseholdTier.B40)
        .copyWith(month: 9, bankBalance: 100, monthlyIncome: 0,
            employment: const Employment(seekingWork: true));
    final repo = ProfileRepository()
      ..profiles[HouseholdSlot.primary] = first
      ..profiles[HouseholdSlot.secondary] = second;
    final c = GameController(repo);
    addTearDown(c.dispose);
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(c.initialize);
    expect(await c.switchHousehold(), isNull);
    final result = await c.endMonth(resolvedEvent: const LifeEvent('Bill', '', 405.20, 'bill'));
    await tester.pumpAndSettle();
    expect(c.player!.isBankrupt, isTrue);
    expect(c.player!.bankruptcy!.net, result.balanceChange);
    await expectLater(c.endMonth(), throwsStateError);
    await tester.runAsync(c.useAccount);
    expect(c.player!.bankruptcy!.missing, result.unmetEssentials);
    await tester.pumpWidget(MaterialApp(home: AnimatedBuilder(
      animation: c,
      builder: (_, __) => c.player == null
          ? OnboardingScreen(controller: c)
          : ShellScreen(key: ValueKey(c.householdSlot), controller: c),
    )));
    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    final gameOver = find.text('Game over: bankrupt');
    final start = find.text('Start again');
    expect(gameOver, findsOneWidget);
    expect(find.textContaining('Month 9'), findsOneWidget);
    expect(find.byType(HomeScreen), findsNothing);
    await tap(find.text('View spending history'));
    expect(find.text('Spending history'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tap(start);
    await tap(find.text('Cancel'));
    await tap(find.text('Open household 1'));
    expect(c.player!.name, first.name);
    Future<void> reopen() async {
      await tap(find.byType(SettingsButton));
      await tap(find.text('Open household 2'));
    }

    await reopen();
    expect(gameOver, findsOneWidget);
    repo.failSave = true;
    await tap(start);
    await tap(find.text('Reset progress'));
    expect(gameOver, findsOneWidget);
    expect(repo.profiles[HouseholdSlot.secondary]!.isBankrupt, isTrue);
    repo.failSave = false;
    await tap(start);
    await tap(find.text('Reset progress'));
    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tap(find.text('Open household 1'));
    await reopen();
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(c.player, isNull);
    expect(repo.profiles[HouseholdSlot.primary], same(first));
    expect(c.spendingHistory.single.month, 9);
  });

  test('older saves lock at a negative closing balance, not when paying utilities', () {
    final base = GameEngine().createPlayer('Family', 30, HouseholdTier.B40);
    PlayerState reload(PlayerState p) => PlayerState.fromJson(p.toJson());
    expect(reload(base.copyWith(bankBalance: 0)).isBankrupt, isFalse);
    expect(reload(base.copyWith(bankBalance: -0.01, month: 10)).isBankrupt, isTrue);
    final paid = base.copyWith(bankBalance: -30,
        purchaseSpending: const {'Utilities': 40});
    expect(reload(paid).isBankrupt, isFalse);
  });

  testWidgets('guest can restart from the Malay final screen at 320px', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final c = GameController(ProfileRepository())..playAsGuest();
    addTearDown(c.dispose);
    c.player = GameEngine().createPlayer('Family', 30, HouseholdTier.B40)
        .copyWith(month: 10, bankBalance: -305.2,
            bankruptcy: (net: -3954.67, income: 0.0, missing: ['Groceries', 'Healthcare']));
    final s = lookupAppLocalizations(const Locale('ms'));
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('ms'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: ThemeData.dark(),
      home: ShellScreen(controller: c),
    ));
    await tester.pumpAndSettle();
    expect(find.text(s.gameOverBankrupt), findsOneWidget);
    expect(find.byType(HouseholdSwitchTile), findsNothing);
    await tester.ensureVisible(find.text(s.startAgain));
    await tester.tap(find.text(s.startAgain));
    await tester.pumpAndSettle();
    expect(find.text(s.bankruptGuest), findsOneWidget);
    await tester.tap(find.text(s.resetProgress));
    await tester.pumpAndSettle();
    expect(c.player, isNull);
    expect(tester.takeException(), isNull);
  });

  test('youth price checks count different items across account reloads', () async {
    final repository = SaveRepository()
      ..stored = GameEngine().createPlayer('Student', 16, HouseholdTier.B40);
    final controller = GameController(repository);
    final reloaded = GameController(repository);
    addTearDown(controller.dispose);
    addTearDown(reloaded.dispose);
    final items = ShopScreen.catalogForAge(16).take(2).toList();

    await controller.initialize();
    controller.recordCatalogView(items.first);
    await controller.retryCloudSave();

    await reloaded.initialize();
    reloaded.recordCatalogView(items.first);
    Quest comparison() => reloaded.player!.quests
        .singleWhere((quest) => quest.id == 'minor_compare');
    expect(comparison().progress, 1);
    reloaded.recordCatalogView(items.last);
    expect(comparison().complete, isTrue);
    expect(reloaded.player!.purchaseTotal, 0);
    await reloaded.endMonth();
    expect(comparison().progress, 0);
    reloaded.recordCatalogView(items.first);
    expect(comparison().progress, 1);
  });

  test('a new rental and vehicle sale survive a cloud save and reload', () async {
    final repository = savedRepository();
    ShopItem item(String id) =>
        ShopScreenState.catalog.firstWhere((entry) => entry.id == id);
    final original = OwnedAsset.fullyPaid(item('compact'));
    repository.stored = repository.stored!
        .copyWith(assets: [original], bankBalance: 150000);
    final controller = GameController(repository);
    final reloaded = GameController(repository);
    addTearDown(controller.dispose);
    addTearDown(reloaded.dispose);
    await controller.initialize();
    expect(controller.buy(item('rental_room'), PaymentPlan.rent), isNull);
    expect(controller.buy(item('studio_apartment'), PaymentPlan.rent), isNull);
    expect(controller.buy(item('used_compact_car'), PaymentPlan.full), isNull);
    expect(sceneView(controller.player!).car, 'used_compact_car');
    await controller.retryCloudSave();

    await reloaded.initialize();
    expect(sceneView(reloaded.player!).home, 'studio_apartment');
    expect(sceneView(reloaded.player!).car, 'used_compact_car');
    reloaded.sellAsset(reloaded.player!.assets.last.id);
    expect(sceneView(reloaded.player!).car, 'compact');
    reloaded.sellAsset(original.id);
    await reloaded.retryCloudSave();
    final saved = await repository.initialize();
    expect(sceneView(saved!).car, isNull);
    expect(sceneView(saved).home, 'studio_apartment');
  });

  test('itemized purchases reload and refund the selected quantity once',
      () async {
    final repository = savedRepository();
    final controller = GameController(repository);
    final reloaded = GameController(repository);
    addTearDown(controller.dispose);
    addTearDown(reloaded.dispose);
    const item = ShopItem(
      id: 'rice',
      name: 'Rice',
      type: ProductType.groceries,
      price: 10,
      description: '',
      icon: '',
    );

    await controller.initialize();
    expect(controller.buy(item, PaymentPlan.once, quantity: 2), isNull);
    expect(controller.buy(item, PaymentPlan.once), isNull);
    expect(controller.buy(item, PaymentPlan.once, quantity: 0), isNotNull);
    await controller.retryCloudSave();

    await reloaded.initialize();
    final line = reloaded.player!.purchases.single;
    expect(line.quantity, 3);
    expect(line.unitPaid, 10);
    expect(reloaded.player!.bankBalance, 2315);
    expect(reloaded.removePurchase(line, 4), isNotNull);
    expect(reloaded.removePurchase(line, 2), isNull);
    expect(reloaded.removePurchase(line, 1), isNotNull);
    expect(reloaded.player!.purchases.single.quantity, 1);
    expect(reloaded.player!.purchaseTotal, 60);
    expect(reloaded.player!.bankBalance, 2335);
    expect(reloaded.removePurchase(reloaded.player!.purchases.single, 1), isNull);
    expect(reloaded.player!.purchases, isEmpty);
    expect(reloaded.player!.purchaseTotal, 50);
    expect(reloaded.player!.bankBalance, 2345);

    expect(reloaded.buy(item, PaymentPlan.once), isNull);
    await reloaded.endMonth();
    expect(reloaded.player!.purchases, isEmpty);
  });

  test('older lowercase household tiers restore without losing progress', () {
    for (final tier in HouseholdTier.values) {
      final state = GameEngine().createPlayer('Legacy', 30, tier).copyWith(month: 6);
      final json = state.toJson()..['tier'] = tier.name.toLowerCase();
      final restored = PlayerState.fromJson(json);
      expect(restored.tier, tier);
      expect(restored.month, 6);
    }
  });

  test('reload restores account progress without writing a fresh save', () async {
    final repository = savedRepository();
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    await controller.initialize();
    expect(controller.player!.month, 6);
    expect(controller.player!.bankBalance, 2345);
    expect(controller.player!.purchaseSpending['Groceries'], 50);
    expect(repository.saves, 0);
    expect(controller.sessionSelected, isTrue);
  });

  testWidgets('failed restore displays retry instead of new-game setup', (tester) async {
    final repository = savedRepository()..failLoad = true;
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    await tester.runAsync(controller.initialize);
    await tester.pumpWidget(MaterialApp(home: CloudRestoreScreen(controller: controller)));
    await tester.pumpAndSettle();
    expect(find.text('Could not restore your game'), findsOneWidget);
    expect(find.text('Retry loading'), findsOneWidget);
    expect(find.text('Household name'), findsNothing);
    expect(repository.saves, 0);
    expect(repository.stored!.month, 6);
    expect(repository.saves, 0);
  });

  test('failed load prevents replacement and retry restores existing progress', () async {
    final repository = savedRepository()..failLoad = true;
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    await controller.initialize();
    expect(controller.restoreError, isNotNull);
    await expectLater(controller.createPlayer('Replacement', 30, HouseholdTier.B40), throwsStateError);
    expect(repository.saves, 0);
    repository.failLoad = false;
    await controller.useAccount();
    expect(controller.restoreError, isNull);
    expect(controller.player!.month, 6);
  });

  test('save failure is visible and retry preserves the latest changes', () async {
    final repository = savedRepository()..failSave = true;
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    await controller.initialize();
    controller.setTheme(true);
    await Future<void>.delayed(Duration.zero);
    expect(controller.saveError, isNotNull);
    expect(repository.stored!.themeDark, isFalse);
    repository.failSave = false;
    await controller.retryCloudSave();
    expect(controller.saveError, isNull);
    expect(repository.stored!.themeDark, isTrue);
    expect(repository.stored!.month, 6);
  });

  test('overlapping authentication loads share one request', () async {
    final repository = savedRepository()..loadBarrier = Completer<void>();
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    final first = controller.useAccount();
    final second = controller.useAccount();
    await Future<void>.delayed(Duration.zero);
    expect(repository.loads, 1);
    repository.loadBarrier!.complete();
    await Future.wait([first, second]);
    expect(controller.player!.month, 6);
  });

  test('120 months of interrupted study, shifts, rehiring and annual flights survive saves', () async {
    final engine = GameEngine(random: Random(62));
    final repo = savedRepository();
    final controller = GameController(repo);
    addTearDown(controller.dispose);
    PlayerState reload(PlayerState p) =>
        PlayerState.fromJson(jsonDecode(jsonEncode(p.toJson())));
    final worker = engine.createPlayer('Returning student', 28, HouseholdTier.B40)
        .copyWith(monthlyIncome: 3600, bankBalance: 30000,
          education: const Education(credential: LifePath.diploma,
            credentialField: StudyField.business));
    var p = engine.startAdultStudy(worker, LifePath.degree, privateInstitution: false,
        requestEpf: false, employer: EmployerAid.reimbursement, requestLoan: false);
    final total = p.education.programmeTotal;
    var fees = 0.0;
    var flights = 0;
    for (var m = 0; m < 120; m++) {
      final opening = p.bankBalance;
      if (m == 4) {
        expect(p.employment.seekingWork, isTrue);
        expect(p.education.paused, isTrue);
        expect(p.education.monthsStudied, 4);
        expect(p.education.employer, EmployerAid.none);
        controller.player = p;
        controller.setStudyPaused(false);
        p = reload(controller.player!);
        expect(p.education.studying, isTrue);
        expect(p.workloadStress, 0);
        expect(p.monthlyIncome, 0);
      }
      if (m == 5) {
        p = engine.setPartTime(p, PartTimeJob.retail);
        expect(p.monthlyIncome, PartTimeJob.retail.monthlyPay);
        expect(p.workloadStress, 2);
      }
      if (m == 9) {
        p = engine.setPartTime(p, null);
        expect(p.education.monthsStudied, 9);
        expect(p.education.studying, isTrue);
        expect(p.workloadStress, 0);
        expect(p.monthlyIncome, 0);
      }
      if (m >= 10 && p.employment.seekingWork) {
        p = engine.applyForJob(p, CareerPath.values[m % CareerPath.values.length],
            correctAnswers: Employment.interviewQuestionCount).player;
      }
      if (m >= 4) {
        final needs = {for (final e in engine.essentialTargetsFor(p).entries) e.key.label: e.value};
        p = p.copyWith(purchaseSpending: needs,
            bankBalance: money(opening - needs.values.fold<double>(0, (a, b) => a + b)));
      }
      if (m % 12 == 11) {
        final trip = ReturnFlight(FlightRoute.values[flights % FlightRoute.values.length],
            Cabin.values[(flights ~/ FlightRoute.values.length) % Cabin.values.length]);
        controller.player = p;
        final price = trip.price(p, 1);
        expect(controller.buy(trip.ticket, PaymentPlan.once), isNull);
        final booked = reload(controller.player!);
        expect(booked.bankBalance, money(p.bankBalance - price));
        expect(booked.bookedTrip, isNotNull);
        p = booked;
        flights++;
      }
      fees = money(fees + p.education.monthlyFee(p.age));
      final close = engine.endMonth(p, resolvedEvent: const LifeEvent('Quiet', '', 0, 'quiet'));
      p = reload(close.player);
      expect(p.bankBalance, money(opening + close.result.balanceChange), reason: 'Month ${m + 1}');
      expect(p.bookedTrip, isNull);
      if (m == 23) {
        expect(close.result.graduated, isTrue);
        expect(p.education.credential, LifePath.degree);
      }
    }
    expect(flights, 10);
    expect(fees, total);
    expect(p.salaried, isTrue);
    await Future<void>.delayed(Duration.zero);
  });

  test('job seekers and shift workers cannot claim employer aid through direct enrolment', () {
    final e = GameEngine(random: Random(62));
    final seeker = e.createPlayer('Student', 26, HouseholdTier.B40).copyWith(
      monthlyIncome: 0, employment: const Employment(seekingWork: true),
      education: const Education(credential: LifePath.degree, epfBalance: 5400));
    for (final p in [seeker, e.setPartTime(seeker, PartTimeJob.cafe)]) {
      final plan = e.startAdultStudy(p, LifePath.masters, privateInstitution: false,
          requestEpf: true, employer: EmployerAid.sponsorship, requestLoan: true);
      expect(plan.education.applications, ['epf', 'ptptn']);
      expect(plan.education.employer, EmployerAid.none);
      expect(plan.education.credential, LifePath.degree);
      expect(plan.monthlyIncome, p.monthlyIncome);
      expect(plan.workloadStress, p.partTimeJob == null ? 0 : 2);
    }
  });

  for (final lang in ['en', 'ms']) {
    testWidgets('job seeker can enrol, pause and resume from Home in $lang', (tester) async {
      final locale = Locale(lang);
      final s = lookupAppLocalizations(locale);
      await tester.binding.setSurfaceSize(Size(lang == 'ms' ? 320 : 1100, 880));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final repo = savedRepository();
      final controller = GameController(repo)..player = repo.stored!.copyWith(
          monthlyIncome: 0, employment: const Employment(seekingWork: true),
          education: const Education(credential: LifePath.diploma,
              credentialField: StudyField.business, epfBalance: 7632));
      addTearDown(controller.dispose);
      await tester.pumpWidget(MaterialApp(
        locale: locale, supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: lang == 'ms' ? ThemeData.dark() : ThemeData.light(),
        builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(lang == 'ms' ? 1.3 : 1)),
            child: child!),
        home: Scaffold(body: HomeScreen(controller: controller, onEndMonth: () async {})),
      ));
      await tester.pumpAndSettle();
      Future<void> tap(String label) async {
        final target = find.text(label).first;
        await tester.ensureVisible(target);
        await tester.pumpAndSettle();
        await tester.tap(target);
        await tester.pumpAndSettle();
      }
      await tap(s.education);
      await tap(s.pursueTertiaryStudies);
      expect(find.text(s.studySeeking), findsOneWidget);
      expect(find.text(s.studyWork), findsNothing);
      await tap(s.studyToFunding);
      expect(find.text(s.studyEmployerLocked), findsOneWidget);
      expect(find.text(s.adultStudySponsorship), findsNothing);
      expect(find.text(s.adultKWSPEducationWithdrawal), findsWidgets);
      await tap(s.adultStudyPtptn);
      await tap(s.adultStudyEnrol);
      expect(controller.player!.education.duration, 24);
      expect(controller.player!.education.applications, ['ptptn']);
      await tap(s.adultPauseStudies);
      expect(controller.player!.education.paused, isTrue);
      await tap(s.adultResumeStudies);
      expect(controller.player!.education.studying, isTrue);
      expect(controller.player!.employment.seekingWork, isTrue);
      expect(controller.player!.monthlyIncome, 0);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('working adult enrols from Home and can pause and resume', (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = savedRepository();
    final controller = GameController(repository)..player = repository.stored;
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(home: AnimatedBuilder(
      animation: controller,
      builder: (_, __) => ShellScreen(controller: controller),
    )));
    Future<Finder> revealLabel(String label) async {
      final target = find.text(label);
      if (target.evaluate().isEmpty && find.byType(HomeScreen).evaluate().isNotEmpty) {
        final scroll = find.descendant(of: find.byType(HomeScreen), matching: find.byType(Scrollable)).first;
        tester.state<ScrollableState>(scroll).position.jumpTo(0);
        await tester.pump();
        await tester.scrollUntilVisible(target, 180, scrollable: scroll);
      }
      await tester.ensureVisible(target);
      return target;
    }
    Future<void> tapLabel(String label) async {
      final target = await revealLabel(label);
      await tester.tap(target);
      await tester.pumpAndSettle();
    }
    await tapLabel('Education');
    await tapLabel('Pursue tertiary studies');
    expect(find.widgetWithText(ChoiceChip, 'University degree'), findsNothing);
    expect(find.widgetWithText(ChoiceChip, 'Master’s degree'), findsNothing);
    expect(find.text('Enrol'), findsNothing);
    await tapLabel('Entry requirements');
    expect(find.textContaining('Unlock a degree'), findsOneWidget);
    await tapLabel('Choose funding');
    expect(controller.player!.education.path, LifePath.working);
    await tapLabel('Sponsorship');
    await tapLabel('PTPTN loan');
    await tapLabel('Enrol');
    final plan = controller.player!.education;
    expect(plan.path, LifePath.diploma);
    expect(plan.applications, containsAll(['sponsorship', 'ptptn']));
    await tapLabel('Pause studies');
    expect(controller.player!.education.paused, isTrue);
    await tapLabel('Resume studies');
    expect(controller.player!.education.studying, isTrue);
    expect(controller.player!.education.employer, plan.employer);
    expect(controller.player!.education.ptptn, plan.ptptn);

    final beforeWithdrawal = controller.player!;
    controller.player = beforeWithdrawal.copyWith(
      education: beforeWithdrawal.education.copyWith(
        monthsStudied: 5, debt: 300, refundDue: 100,
      ),
    );
    controller.setStudyPaused(true);
    await tester.pumpAndSettle();
    await tapLabel('Withdraw from programme');
    await tapLabel('Cancel');
    expect(controller.player!.education.monthsStudied, 5);
    await tapLabel('Withdraw from programme');
    final confirm = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text('Withdraw from programme'),
    );
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    final withdrawn = controller.player!;
    expect(withdrawn.education.path, LifePath.working);
    expect(withdrawn.education.monthsStudied, 0);
    expect(withdrawn.education.credential, isNull);
    expect(withdrawn.education.debt, 300);
    expect(withdrawn.education.refundDue, 100);
    expect(withdrawn.education.repayment, 150);
    expect(withdrawn.education.payable(withdrawn.age), 0);
    expect(withdrawn.monthlyIncome, beforeWithdrawal.monthlyIncome);
    expect(await revealLabel('Pursue tertiary studies'), findsOneWidget);
  });

  testWidgets('manager warning leads to the job application picker after dismissal',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = savedRepository();
    final controller = GameController(repository)
      ..player = repository.stored!.copyWith(
        bankBalance: 10000,
        employment: const Employment(poorMonthStreak: 2),
      );
    addTearDown(controller.dispose);
    await tester.pumpWidget(MaterialApp(home: AnimatedBuilder(
      animation: controller,
      builder: (_, __) => ShellScreen(controller: controller),
    )));
    Future<void> endMonth() async {
      final end = find.text('End month & calculate results');
      await tester.scrollUntilVisible(end.hitTestable(), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.tap(end);
      await tester.pumpAndSettle();
      final scenario = find.byKey(const ValueKey('scenario-choice-0'));
      if (scenario.evaluate().isNotEmpty) {
        await tester.ensureVisible(scenario);
        await tester.tap(scenario);
        await tester.pumpAndSettle();
      }
    }
    Future<void> closeResults() async {
      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();
    }
    await endMonth();
    expect(find.textContaining('below 35 for three months in a row'), findsWidgets);
    await closeResults();
    expect(controller.player!.employment.warned, isTrue);
    await endMonth();
    expect(find.textContaining('Your manager ended your employment'), findsOneWidget);
    await closeResults();
    final apply = find.text('Apply for a job');
    await tester.ensureVisible(apply);
    await tester.tap(apply);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('career-picker')), findsOneWidget);
    final interview = find.byKey(const ValueKey('confirm-career'));
    await tester.ensureVisible(interview);
    await tester.tap(interview);
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 2'), findsOneWidget);
    final correct = find.byKey(const ValueKey('interview-answer-0'));
    await tester.ensureVisible(correct);
    await tester.tap(correct);
    await tester.pumpAndSettle();
    expect(find.text('Question 2 of 2'), findsOneWidget);
    final wrong = find.byKey(const ValueKey('interview-answer-1'));
    await tester.ensureVisible(wrong);
    await tester.tap(wrong);
    await tester.pumpAndSettle();
    expect(find.text('Application rejected'), findsOneWidget);
    expect(find.textContaining('reduced your hiring chance to 0%'), findsOneWidget);
    expect(controller.player!.employment.seekingWork, isTrue);
    expect(controller.player!.employment.reapplyMonths.values.single,
        controller.player!.month + 4);
  });

  Future<void> openMonthEnd(WidgetTester tester) async {
    final button = find.text('End month & calculate results');
    final scroll = find.descendant(
      of: find.byType(HomeScreen),
      matching: find.byType(Scrollable),
    ).first;
    await tester.scrollUntilVisible(button, 250, scrollable: scroll);
    await Scrollable.ensureVisible(tester.element(button), alignment: .5);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('month end can reopen an unpaid basket before reminding about a pending offer',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = GameController(savedRepository())..guestMode = true;
    addTearDown(controller.dispose);
    const offer = TierPromotionOffer(
      HouseholdTier.M40, CareerPath.service, CareerLevel.experienced, 6000,
    );
    controller.player = controller.engine.createPlayer('Worker', 25, HouseholdTier.M40)
        .copyWith(bankBalance: 2000, tierPromotionOffer: offer);
    controller.setTab(2);
    await tester.pumpWidget(MaterialApp(home: AnimatedBuilder(
      animation: controller,
      builder: (_, __) => ShellScreen(controller: controller),
    )));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Your basket'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add suggested essentials'));
    await tester.pumpAndSettle();
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    controller.setTab(0);
    await tester.pumpAndSettle();

    await openMonthEnd(tester);
    expect(find.text('Items left in your basket'), findsOneWidget);
    expect(find.textContaining('2 unpaid items'), findsOneWidget);
    await tester.tap(find.text('Review basket'));
    await tester.pumpAndSettle();
    expect(controller.selectedTab, 2);
    final pay = find.text('Pay RM 215.00');
    expect(pay, findsOneWidget);
    expect(controller.player!.purchaseTotal, 0);
    await tester.tap(pay);
    await tester.pumpAndSettle();
    expect(controller.player!.purchaseTotal, 215);
    expect(controller.player!.month, 1);

    controller.setTab(0);
    await tester.pumpAndSettle();
    await openMonthEnd(tester);
    final dialog = find.byType(AlertDialog);
    expect(find.descendant(of: dialog, matching: find.text('Career promotion offer')),
        findsOneWidget);
    expect(find.text('Items left in your basket'), findsNothing);
    await tester.tap(find.descendant(of: dialog, matching: find.text('Accept promotion')));
    await tester.pumpAndSettle();
    expect(controller.player!.availablePromotion, isNull);
    expect(controller.player!.monthlyIncome, 6000);
    expect(find.text('You accepted a promotion!'), findsOneWidget);
    expect(find.descendant(of: find.byType(SnackBar), matching: find.byIcon(Icons.trending_up_rounded)), findsOneWidget);
    expect(controller.player!.month, 1);
  });

  testWidgets('a new month-end promotion opens its own dialog after the recap',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final controller = GameController(savedRepository())..guestMode = true;
    addTearDown(controller.dispose);
    controller.player = controller.engine.createPlayer('Worker', 25, HouseholdTier.B40)
        .copyWith(bankBalance: 50000, monthlyIncome: 4000, monthsInRole: 11,
            purchaseSpending: const {'Groceries': 130, 'Healthcare': 85});
    await tester.pumpWidget(MaterialApp(home: AnimatedBuilder(
      animation: controller,
      builder: (_, __) => ShellScreen(controller: controller),
    )));
    await openMonthEnd(tester);
    final scenario = find.byKey(const ValueKey('scenario-choice-0'));
    if (scenario.evaluate().isNotEmpty) {
      await tester.ensureVisible(scenario);
      await tester.tap(scenario);
      await tester.pumpAndSettle();
    }
    expect(controller.player!.availablePromotion, isNotNull);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Decide later'), findsOneWidget);
    await tester.tap(find.text('Decide later'));
    await tester.pumpAndSettle();
    expect(controller.player!.availablePromotion, isNotNull);
    expect(controller.player!.month, 2);
  });

  testWidgets('end-month results appear while history and sound are pending', (tester) async {
    tester.view.physicalSize = const Size(1000, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final repository = savedRepository()
      ..historyBarrier = Completer<void>()
      ..failHistory = true;
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    controller.player = repository.stored!;
    await tester.pumpWidget(MaterialApp(home: AnimatedBuilder(
      animation: controller,
      builder: (_, __) => ShellScreen(controller: controller),
    )));
    final button = find.text('End month & calculate results');
    await tester.scrollUntilVisible(button.hitTestable(), 300,
        scrollable: find.byType(Scrollable).first);
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final scenario = find.byKey(const ValueKey('scenario-choice-0'));
    if (scenario.evaluate().isNotEmpty) {
      await tester.ensureVisible(scenario);
      await tester.tap(scenario);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(controller.player!.month, 7);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.descendant(of: find.byType(AlertDialog), matching: find.text('Budget Score')), findsOneWidget);
    expect(find.text('XP gained'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    repository.historyBarrier!.complete();
    await tester.pump();
    await tester.pump();
    expect(controller.historyError, contains('could not sync'));
    expect(repository.historyPending, isTrue);
    repository.failHistory = false;
    await controller.retryCloudSave();
    expect(controller.historyError, isNull);
    expect(repository.historyPending, isFalse);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
