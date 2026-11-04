import 'dart:math';
import 'dart:async';

import 'package:audioplayers/audioplayers.dart' hide PlayerState;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'game_engine.dart';
import 'models.dart';
import 'screens/onboarding_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/shell_screen.dart';
import 'services/repository.dart';

class RinggitSavvyApp extends StatefulWidget {
  const RinggitSavvyApp({super.key, required this.repository});
  final GameRepository repository;

  @override
  State<RinggitSavvyApp> createState() => _RinggitSavvyAppState();
}

class _RinggitSavvyAppState extends State<RinggitSavvyApp> {
  late final GameController controller;

  @override
  void initState() {
    super.initState();
    controller = GameController(widget.repository)..initialize();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          final dark = controller.player?.themeDark ?? false;
          const seed = Color(0xFF006C4C);
          final scheme = ColorScheme.fromSeed(
            seedColor: seed,
            brightness: dark ? Brightness.dark : Brightness.light,
          );
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'RinggitSavvy',
            theme: ThemeData(
              colorScheme: scheme,
              useMaterial3: true,
              textTheme: GoogleFonts.nunitoSansTextTheme(
                ThemeData(brightness: dark ? Brightness.dark : Brightness.light).textTheme,
              ),
              scaffoldBackgroundColor: dark ? const Color(0xFF101612) : const Color(0xFFF4F1E8),
              cardTheme: CardThemeData(
                elevation: 0,
                color: dark ? const Color(0xFF19231D) : const Color(0xFFFFFCF3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .55)),
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            home: controller.loading
                ? const _LoadingScreen()
                : !controller.sessionSelected
                    ? AuthScreen(controller: controller)
                    : controller.player == null
                    ? OnboardingScreen(controller: controller)
                    : ShellScreen(controller: controller),
          );
        },
      );
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
}

class GameController extends ChangeNotifier {
  GameController(this.repository) {
    _authSubscription = repository.authChanges?.listen((state) {
      if (state.event == AuthChangeEvent.signedIn &&
          state.session?.user.isAnonymous == false &&
          !sessionSelected) {
        useAccount();
      }
    });
  }
  final GameRepository repository;
  final GameEngine engine = GameEngine();
  final AudioPlayer _audio = AudioPlayer();
  final Set<String> _viewedCatalogItems = {};
  StreamSubscription<AuthState>? _authSubscription;
  PlayerState? player;
  List<SpendingMonth> spendingHistory = [];
  String? historyError;
  bool loading = true;
  bool sessionSelected = false;
  bool guestMode = false;
  int selectedTab = 0;

  bool get cloudConnected => repository.cloudConnected;

  Future<void> initialize() async {
    if (repository.currentUser != null && repository.currentUser!.isAnonymous == false) {
      sessionSelected = true;
      player = await repository.initialize();
      await _loadHistory();
    }
    if (player != null && player!.quests.any((quest) => !GameEngine.autoQuestIds.contains(quest.id))) {
      player = player!.copyWith(
        quests: engine.generateQuests(player!.tier, player!.age),
      );
      await repository.save(player!);
    }
    loading = false;
    notifyListeners();
  }

  void playAsGuest() {
    guestMode = true;
    sessionSelected = true;
    player = null;
    spendingHistory = [];
    historyError = null;
    notifyListeners();
  }

  Future<void> useAccount() async {
    if (repository.currentUser == null || repository.currentUser!.isAnonymous) return;
    loading = true;
    notifyListeners();
    player = await repository.initialize();
    await _loadHistory();
    guestMode = false;
    sessionSelected = true;
    loading = false;
    notifyListeners();
  }

  Future<bool> register(String email, String password) async {
    final signedIn = await repository.register(email, password);
    if (signedIn) await useAccount();
    return signedIn;
  }

  Future<void> signIn(String email, String password) async {
    await repository.signIn(email, password);
    await useAccount();
  }

  Future<void> signInWithGoogle() => repository.signInWithGoogle();

  Future<void> leaveSession() async {
    if (!guestMode) await repository.signOut();
    _viewedCatalogItems.clear();
    player = null;
    spendingHistory = [];
    historyError = null;
    selectedTab = 0;
    guestMode = false;
    sessionSelected = false;
    notifyListeners();
  }

  Future<void> createPlayer(String name, int age, HouseholdTier tier) async {
    player = engine.createPlayer(name.trim().isEmpty ? 'Keluarga Saya' : name.trim(), age, tier);
    notifyListeners();
    if (!guestMode) await repository.save(player!);
  }

  void setTab(int value) {
    selectedTab = value;
    notifyListeners();
  }

  void setTheme(bool dark) {
    player = player!.copyWith(themeDark: dark);
    notifyListeners();
    _save();
  }

  void updateBudget(String category, double value) {
    final budgets = Map<String, double>.of(player!.budgets);
    budgets[category] = max(0, value);
    var updated = player!.copyWith(budgets: budgets);
    final allSet = budgets.values.every((amount) => amount > 0);
    final total = budgets.values.fold<double>(0, (sum, amount) => sum + amount);
    if (allSet) {
      updated = _completeQuests(updated, {
        'budget_all',
        'minor_budget'
      });
      if (total <= updated.monthlyIncome * .85) {
        updated = _completeQuests(updated, {
          'emergency'
        });
      }
    }
    player = updated;
    notifyListeners();
    _save();
  }

  void recordCatalogView(ShopItem item) {
    if (!_viewedCatalogItems.add(item.id)) return;
    player = _incrementQuests(player!, {
      'compare',
      'minor_compare'
    });
    notifyListeners();
    _save();
  }

  String? buy(ShopItem item, PaymentPlan plan) {
    final p = player!;
    final upfront = switch (plan) {
      PaymentPlan.full || PaymentPlan.once => item.price,
      PaymentPlan.instalment => item.price * .10,
      PaymentPlan.rent => item.monthlyPayment,
    };
    if (p.bankBalance < upfront) return 'Not enough bank balance for this payment.';

    var assets = List<OwnedAsset>.of(p.assets);
    if (item.type == ProductType.home || item.type == ProductType.car) {
      if (item.type == ProductType.home) {
        assets.removeWhere((asset) => asset.type == ProductType.home && asset.paymentPlan == PaymentPlan.rent);
      }
      final balance = plan == PaymentPlan.instalment ? item.price * .90 : 0.0;
      assets.add(OwnedAsset(
        id: '${item.id}_${DateTime.now().millisecondsSinceEpoch}',
        name: item.name,
        type: item.type,
        purchasePrice: item.price,
        resaleValue: item.price * .75,
        remainingBalance: balance,
        monthlyPayment: plan == PaymentPlan.rent ? item.monthlyPayment : item.monthlyPayment,
        paymentPlan: plan,
        icon: item.icon,
      ));
    }
    var updated = p.copyWith(bankBalance: p.bankBalance - upfront, assets: assets);
    final questIds = switch (item.type) {
      ProductType.groceries => {
          'groceries',
          'minor_grocery'
        },
      ProductType.transport => {
          'transit_plan',
          'minor_transport'
        },
      ProductType.healthcare => {
          'health_ready'
        },
      ProductType.service when item.id == 'donation' => {
          'give'
        },
      _ => <String>{},
    };
    updated = _incrementQuests(updated, questIds);
    player = updated;
    notifyListeners();
    _save();
    return null;
  }

  String? payAssetInFull(String assetId) {
    final asset = player!.assets.firstWhere((item) => item.id == assetId);
    if (asset.remainingBalance <= 0) return 'This asset is already fully paid.';
    if (player!.bankBalance < asset.remainingBalance) return 'Not enough bank balance.';
    final updated = player!.assets.map((item) => item.id == assetId ? item.copyWith(remainingBalance: 0) : item).toList();
    var next = player!.copyWith(
      bankBalance: player!.bankBalance - asset.remainingBalance,
      assets: updated,
    );
    next = _completeQuests(next, {
      'debt_free'
    });
    player = next;
    notifyListeners();
    _save();
    return null;
  }

  void sellAsset(String assetId) {
    final asset = player!.assets.firstWhere((item) => item.id == assetId);
    final proceeds = max(0, asset.resaleValue - asset.remainingBalance);
    final updated = player!.assets.where((item) => item.id != assetId).toList();
    player = player!.copyWith(
      bankBalance: player!.bankBalance + proceeds,
      assets: updated,
    );
    notifyListeners();
    _save();
  }

  Future<MonthResult> endMonth() async {
    final before = player!;
    final outcome = engine.endMonth(before);
    final historyEntry = SpendingMonth.fromResult(before, outcome.result);
    spendingHistory = [historyEntry, ...spendingHistory];
    _viewedCatalogItems.clear();
    player = outcome.player;
    notifyListeners();
    await _audio.play(AssetSource(outcome.result.positive ? 'audio/happy.wav' : 'audio/sad.wav'));
    if (!guestMode) {
      await Future.wait([
        repository.save(player!),
        repository.recordMonth(historyEntry, before.tier, outcome.result.xpGained),
      ]);
    }
    return outcome.result;
  }

  Future<void> restart() async {
    _viewedCatalogItems.clear();
    player = null;
    spendingHistory = [];
    selectedTab = 0;
    notifyListeners();
  }

  Future<void> _save() async {
    if (player != null && !guestMode) await repository.save(player!);
  }

  Future<void> _loadHistory() async {
    try {
      spendingHistory = await repository.loadHistory();
      historyError = null;
    } catch (_) {
      spendingHistory = [];
      historyError = 'Could not load saved spending history.';
    }
  }

  PlayerState _incrementQuests(PlayerState state, Set<String> ids) {
    if (ids.isEmpty) return state;
    return state.copyWith(
      quests: state.quests.map((quest) {
        if (!ids.contains(quest.id) || quest.complete) return quest;
        return quest.copyWith(progress: min(quest.target, quest.progress + 1));
      }).toList(),
    );
  }

  PlayerState _completeQuests(PlayerState state, Set<String> ids) => state.copyWith(
        quests: state.quests.map((quest) => ids.contains(quest.id) ? quest.copyWith(progress: quest.target) : quest).toList(),
      );

  @override
  void dispose() {
    _authSubscription?.cancel();
    _audio.dispose();
    super.dispose();
  }
}
