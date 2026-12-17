import '../l10n/generated/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';
import 'dart:async';

import 'package:audioplayers/audioplayers.dart' hide PlayerState;
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'game_engine.dart';
import 'cpi_pricing.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'income_data.dart';
import 'models.dart';
import 'avatars.dart';
import 'color_theme.dart';
import 'shopping_lessons.dart';
import 'screens/onboarding_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/cloud_restore_screen.dart';
import 'screens/reset_password_screen.dart';
import 'screens/shell_screen.dart';
import 'screens/release_notes.dart';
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
          final colorTheme = controller.colorTheme;
          final yellow = colorTheme == AppColorTheme.yellow;
          const seed = Color(0xFFFFE15A);
          final scheme = yellow
              ? ColorScheme.fromSeed(
                  seedColor: seed,
                  brightness: dark ? Brightness.dark : Brightness.light,
                ).copyWith(
                  primary:
                      dark ? const Color(0xFFFFE15A) : const Color(0xFF765900),
                  onPrimary: dark ? const Color(0xFF302400) : Colors.white,
                  primaryContainer: dark ? const Color(0xFF574300) : seed,
                  onPrimaryContainer:
                      dark ? const Color(0xFFFFEAA0) : const Color(0xFF302400),
                  secondary:
                      dark ? const Color(0xFFA9C7FF) : const Color(0xFF064BA8),
                  onSecondary: dark ? const Color(0xFF002C68) : Colors.white,
                  secondaryContainer:
                      dark ? const Color(0xFF153969) : const Color(0xFFE8F0FF),
                  onSecondaryContainer:
                      dark ? const Color(0xFFD7E6FF) : const Color(0xFF103466),
                  surface:
                      dark ? const Color(0xFF211E16) : const Color(0xFFFFFDF5),
                  onSurface:
                      dark ? const Color(0xFFF4EDDB) : const Color(0xFF29271E),
                  onSurfaceVariant:
                      dark ? const Color(0xFFD2C8AF) : const Color(0xFF645D49),
                  outlineVariant:
                      dark ? const Color(0xFF554C32) : const Color(0xFFE8DDAF),
                )
              : colorTheme.scheme(dark);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'RinggitSavvy',
            locale: Locale(controller.languageCode),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: ThemeData(
              colorScheme: scheme,
              useMaterial3: true,
              textTheme: GoogleFonts.nunitoSansTextTheme(
                ThemeData(brightness: dark ? Brightness.dark : Brightness.light)
                    .textTheme,
              ),
              scaffoldBackgroundColor: yellow
                  ? (dark ? const Color(0xFF17150F) : const Color(0xFFFFF9E7))
                  : scheme.surfaceContainerLow,
              appBarTheme: AppBarTheme(
                backgroundColor: yellow
                    ? (dark ? const Color(0xFF292313) : const Color(0xFFFFF0AE))
                    : scheme.surfaceContainerHighest,
                foregroundColor: scheme.onSurface,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
              ),
              navigationBarTheme: NavigationBarThemeData(
                backgroundColor: yellow
                    ? (dark ? const Color(0xFF292313) : const Color(0xFFFFF0AE))
                    : scheme.surfaceContainerHighest,
                indicatorColor: yellow
                    ? (dark ? const Color(0xFF6A5100) : seed)
                    : scheme.primaryContainer,
                surfaceTintColor: Colors.transparent,
              ),
              filledButtonTheme: FilledButtonThemeData(
                style: FilledButton.styleFrom(
                  backgroundColor: yellow ? seed : scheme.primary,
                  foregroundColor:
                      yellow ? const Color(0xFF302400) : scheme.onPrimary,
                ),
              ),
              progressIndicatorTheme: ProgressIndicatorThemeData(
                color: yellow
                    ? (dark ? seed : const Color(0xFFCA9700))
                    : scheme.primary,
                linearTrackColor: yellow
                    ? (dark ? const Color(0xFF413822) : const Color(0xFFFFEDAA))
                    : scheme.surfaceContainerHighest,
              ),
              cardTheme: CardThemeData(
                elevation: 0,
                color: scheme.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  side: BorderSide(
                      color: scheme.outlineVariant.withValues(alpha: .55)),
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: yellow
                    ? (dark ? const Color(0xFF302A1C) : const Color(0xFFFFF4CE))
                    : scheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            home: controller.passwordRecovery
                ? ResetPasswordScreen(controller: controller)
                : controller.loading
                    ? const _LoadingScreen()
                    : controller.restoreError != null
                        ? CloudRestoreScreen(controller: controller)
                        : !controller.sessionSelected
                            ? AuthScreen(controller: controller)
                            : controller.player == null
                                ? OnboardingScreen(key: ValueKey(controller.householdSlot), controller: controller)
                                : ReleaseGate(
                                    ready: !controller.player!.isBankrupt && controller.selectedTab == 0 &&
                                        !controller.player!.education.needsChoice,
                                    child: ShellScreen(key: ValueKey(controller.householdSlot), controller: controller),
                                  ),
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
    passwordRecovery = repository.passwordRecoveryRequested;
    _authSubscription = repository.authChanges?.listen((state) {
      if (state.event == AuthChangeEvent.passwordRecovery) {
        passwordRecovery = true;
        passwordRecoveryError = null;
        notifyListeners();
      }
      if (state.event == AuthChangeEvent.signedOut && passwordRecovery) {
        passwordRecoveryError =
            'Your reset session has expired. Request a new reset email.';
        notifyListeners();
      }
      if (state.event == AuthChangeEvent.signedIn &&
          state.session?.user.isAnonymous == false &&
          !passwordRecovery &&
          !sessionSelected) {
        useAccount();
      }
    }, onError: (Object error, StackTrace stackTrace) {
      if (passwordRecovery) {
        passwordRecoveryError =
            'This reset link is invalid or has expired. Request a new reset email.';
        notifyListeners();
      }
    });
  }
  String languageCode = 'en';
  static const _signInThemeKey = 'ringgit_savvy_pending_color_theme';
  AppColorTheme? _signInTheme;
  Future<void>? _signInThemeLoad;

  AppColorTheme get colorTheme =>
      player?.colorTheme ?? _signInTheme ?? AppColorTheme.green;

  void selectSignInTheme(AppColorTheme theme) {
    _signInTheme = theme;
    notifyListeners();
    unawaited(_storeSignInTheme(theme));
  }

  Future<void> _storeSignInTheme(AppColorTheme? theme) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (theme == null) {
        await prefs.remove(_signInThemeKey);
      } else {
        await prefs.setString(_signInThemeKey, theme.name);
      }
    } catch (_) {
      // The in-memory choice still works when device storage is unavailable.
    }
  }

  Future<void> _loadSignInTheme() => _signInThemeLoad ??= () async {
        try {
          final prefs = await SharedPreferences.getInstance();
          final saved = prefs.getString(_signInThemeKey);
          _signInTheme ??= AppColorTheme.values
              .where((theme) => theme.name == saved)
              .firstOrNull;
        } catch (_) {
          // A saved household can still load without device storage.
        }
      }();

  void _consumeSignInTheme() {
    if (_signInTheme == null) return;
    _signInTheme = null;
    unawaited(_storeSignInTheme(null));
  }

  Future<void> setLanguage(String code) async {
    if (code != 'en' && code != 'ms') return;
    languageCode = code;
    notifyListeners();
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString('ringgit_savvy_language', code);
    } catch (_) {
      // The choice still applies to this session if device storage is blocked.
    }
  }

  Future<void> _loadLanguage() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = preferences.getString('ringgit_savvy_language');
      if (saved == 'en' || saved == 'ms') languageCode = saved!;
    } catch (_) {
      // English is the default when device storage is unavailable.
    }
  }

  final GameRepository repository;
  final GameEngine engine = GameEngine();
  final AudioPlayer _audio = AudioPlayer();
  StreamSubscription<AuthState>? _authSubscription;
  Future<void>? _incomeLoad;
  Future<void>? _cpiLoad;
  CpiData? cpiData;

  Future<void> _loadCpiData() => _cpiLoad ??= _fetchCpiData();

  Future<void> _fetchCpiData() async {
    final bundled = CpiData.fromJson(
        await rootBundle.loadString('assets/data/cpi_2d.json'));
    cpiData = bundled;
    try {
      final rows =
          await repository.loadCpiRows().timeout(const Duration(seconds: 10));
      final merged = bundled.withRows(rows);
      merged.latestCompleteMonth; // Validate before replacing the fallback.
      cpiData = merged;
    } catch (_) {
      // The bundled DOSM snapshot also supports guest and offline play.
    }
  }

  void _ensurePricingSnapshot() {
    final p = player;
    if (p == null || p.cpiMonth != null || cpiData == null) return;
    // Existing saves keep base prices for their already-started month.
    player = p.copyWith(
        cpiMonth: cpiBaseMonth,
        cpiFactors: {for (final code in cpiDivisions) code: 1.0},
        utilityReceiptLines: Map.of(p.utilityLines));
  }

  ShopItem pricedItem(ShopItem item) => priceItem(item, player!);

  String get pricingDescription =>
      'DOSM CPI: ${player?.cpiMonth?.substring(0, 7) ?? cpiBaseMonth.substring(0, 7)} · Base prices: Sep 2026';
  bool _disposed = false;
  PlayerState? player;
  List<SpendingMonth> spendingHistory = [];
  String? historyError;
  bool loading = true;
  bool sessionSelected = false;
  bool guestMode = false;
  bool passwordRecovery = false;
  String? passwordRecoveryError;
  int selectedTab = 0;
  bool loanSaving = false;
  String? loanSaveError;
  String? restoreError;
  String? saveError;
  static const _conflictMessage =
      'A newer save exists. Reload to use the cloud version. Unsynced changes will be lost.';
  bool get saveConflict => saveError == _conflictMessage;
  bool get canRetrySave => !saveConflict &&
      (saveError != null || repository.historyPending);
  bool saving = false;
  bool switchingHousehold = false;
  int _saveRequests = 0;
  Future<void>? _accountLoad;

  String get cloudSaveStatus => guestMode
      ? 'Guest session · progress resets when you reload'
      : !repository.supabaseEnabled
          ? 'Cloud saves are not configured'
          : saveError != null
              ? saveError!
              : saving
                  ? 'Saving progress…'
                  : cloudConnected
                      ? 'Cloud save connected'
                      : 'Cloud save unavailable · log in or retry';

  bool get cloudConnected => repository.cloudConnected;
  HouseholdSlot get householdSlot => repository.activeHousehold;
  bool get canUseHouseholdProfiles =>
      !guestMode && sessionSelected && cloudConnected &&
      repository.currentUser?.isAnonymous == false;

  Future<String?> switchHousehold() async {
    if (!canUseHouseholdProfiles || switchingHousehold || saving || loanSaving) {
      return 'Finish saving before switching households.';
    }
    if (saveConflict) return _conflictMessage;
    if (saveError != null || repository.historyPending) {
      return 'Retry cloud save before switching households.';
    }
    final userId = repository.currentUser!.id;
    final target = householdSlot.other;
    switchingHousehold = true;
    notifyListeners();
    try {
      final restored = await repository.loadHousehold(target);
      List<SpendingMonth> history = [];
      String? historyLoadError;
      try {
        history = await repository.loadHouseholdHistory(target);
      } catch (_) {
        historyLoadError = 'Could not load saved spending history.';
      }
      if (_disposed || !canUseHouseholdProfiles ||
          repository.currentUser?.id != userId) {
        return 'Could not open the other household.';
      }
      final next = restored?.copyWith(quests: engine.restoreQuests(restored));
      repository.activeHousehold = target;
      player = next;
      _ensurePricingSnapshot();
      selectedTab = 0;
      loanSaveError = null;
      spendingHistory = history;
      historyError = historyLoadError ?? (repository.historyPending ? _historyWarning : null);
      return null;
    } catch (_) {
      return 'Could not open the other household.';
    } finally {
      switchingHousehold = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> _loadIncomeData() => _incomeLoad ??= _fetchIncomeData();

  Future<void> _fetchIncomeData() async {
    try {
      final rows = await repository
          .loadIncomePercentiles()
          .timeout(const Duration(seconds: 10));
      final data = HouseholdIncomeData.tryFromRows(rows);
      if (data != null) engine.incomeData = data;
    } catch (_) {
      // Income generation uses the existing class ranges when loading fails.
    }
  }

  Future<void> initialize() async {
    await Future.wait([_loadLanguage(), _loadSignInTheme()]);
    if (_disposed) return;
    if (passwordRecovery) {
      loading = false;
      notifyListeners();
      return;
    }
    await Future.wait([_loadIncomeData(), _loadCpiData()]);
    if (_disposed) return;
    if (passwordRecovery) {
      loading = false;
      notifyListeners();
      return;
    }
    if (repository.currentUser != null &&
        repository.currentUser!.isAnonymous == false) {
      await useAccount();
      return;
    }
    _ensurePricingSnapshot();
    loading = false;
    notifyListeners();
  }

  void playAsGuest() {
    repository.activeHousehold = HouseholdSlot.primary;
    restoreError = null;
    saveError = null;
    guestMode = true;
    sessionSelected = true;
    player = null;
    spendingHistory = [];
    historyError = null;
    notifyListeners();
  }

  Future<void> useAccount() =>
      _accountLoad ??= _useAccount().whenComplete(() => _accountLoad = null);

  Future<void> _useAccount() async {
    if (passwordRecovery) return;
    if (repository.currentUser == null || repository.currentUser!.isAnonymous) {
      return;
    }
    loading = true;
    restoreError = null;
    notifyListeners();
    await _loadSignInTheme();
    await _loadIncomeData();
    if (_disposed) return;
    final restored = await repository.initialize();
    if (_disposed) return;
    if (repository.loadError != null) {
      restoreError = repository.loadError;
      loading = false;
      notifyListeners();
      return;
    }
    player = restored;
    await _loadCpiData();
    if (_disposed) return;
    _ensurePricingSnapshot();
    final saveTheme = player != null &&
        _signInTheme != null && player!.colorTheme != _signInTheme;
    if (player case final restoredPlayer?) {
      player = restoredPlayer.copyWith(
        colorTheme: _signInTheme,
        quests: engine.restoreQuests(restoredPlayer),
      );
      _consumeSignInTheme();
    }
    await _loadHistory();
    guestMode = false;
    saveError = null;
    sessionSelected = true;
    loading = false;
    notifyListeners();
    if (saveTheme) await _save();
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

  Future<void> requestPasswordReset(String email) =>
      repository.requestPasswordReset(email);

  Future<void> updatePassword(String password) async {
    if (!passwordRecovery ||
        repository.currentUser == null ||
        passwordRecoveryError != null) {
      throw const AuthException(
          'Open a valid password reset link from your email.');
    }
    await repository.updatePassword(password);
  }

  Future<void> finishPasswordRecovery() async {
    await repository.clearPasswordRecoveryRedirect();
    passwordRecovery = false;
    passwordRecoveryError = null;
    sessionSelected = false;
    loading = false;
    notifyListeners();
    await useAccount();
  }

  Future<void> leaveSession() async {
    if (passwordRecovery || !guestMode) await repository.signOut();
    if (passwordRecovery) await repository.clearPasswordRecoveryRedirect();
    // Late history responses belong to the account that just signed out.
    _saveRequests++;
    saving = false;
    player = null;
    repository.activeHousehold = HouseholdSlot.primary;
    spendingHistory = [];
    historyError = null;
    restoreError = null;
    saveError = null;
    selectedTab = 0;
    guestMode = false;
    sessionSelected = false;
    passwordRecovery = false;
    passwordRecoveryError = null;
    notifyListeners();
  }

  bool transferSavings(PlayerState expected, int sen, {required bool deposit}) {
    if (!identical(player, expected) || expected.isBankrupt || switchingHousehold ||
        loanSaving || saving || saveConflict || canRetrySave || sen < (deposit ? 1000 : 1)) {
      return false;
    }
    final cash = (expected.bankBalance * 100).round();
    final saved = (expected.savingsBalance * 100).round();
    if (sen > (deposit ? cash : saved)) return false;
    final delta = deposit ? sen : -sen;
    player = expected.copyWith(
      bankBalance: (cash - delta) / 100,
      savingsBalance: (saved + delta) / 100,
    );
    notifyListeners();
    unawaited(_save());
    return true;
  }

  Future<String?> takeLoan(String offerId, double amount, int years) async {
    if (player?.isBankrupt == true) return 'Game over: bankrupt';
    if (loanSaving) return 'Your loan is being saved.';
    final outcome = engine.takeLoan(player!, offerId, amount, years);
    if (outcome.error != null) return outcome.error;
    player = outcome.player;
    await saveLoanProgress();
    return null;
  }

  void respondToPromotion(TierPromotionOffer offer, {required bool accept}) {
    final state = player;
    if (state == null || switchingHousehold) return;
    final next = engine.respondToPromotion(state, offer, accept: accept);
    if (identical(state, next)) return;
    player = next;
    notifyListeners();
    unawaited(_save());
  }

  Future<String?> settleLoan(String loanId) async {
    if (loanSaving) return 'Your loan is being saved.';
    final outcome = engine.settleLoan(player!, loanId);
    if (outcome.error != null) return outcome.error;
    player = outcome.player;
    await saveLoanProgress();
    return null;
  }

  Future<void> saveLoanProgress() async {
    if (loanSaving) return;
    loanSaving = true;
    loanSaveError = null;
    notifyListeners();
    try {
      await _save(rethrowFailure: true);
    } catch (_) {
      loanSaveError =
          'Debt changes are saved for this session. Retry cloud save before reloading.';
    } finally {
      loanSaving = false;
      notifyListeners();
    }
  }

  Future<void> createPlayer(String name, int age, HouseholdTier tier,
      {CareerPath careerPath = CareerPath.service, bool privateSchool = false,
      bool chooseAt18 = false, CareerLevel careerLevel = CareerLevel.entry,
      PlayerState? startingProfile, List<OwnedAsset> startingAssets = const [], PartTimeJob? partTimeJob, String avatarId = 'malay_male'}) async {
    if (restoreError != null) {
      throw StateError('Restore your saved game before starting a new one.');
    }
    await Future.wait([_loadIncomeData(), _loadCpiData()]);
    if (_disposed) return;
    player = startingProfile?.copyWith(name: name.trim().isEmpty ? 'Keluarga Saya' : name.trim(), avatarId: avatarId, colorTheme: _signInTheme) ?? engine
        .createPlayer(
            name.trim().isEmpty ? 'Keluarga Saya' : name.trim(), age, tier,
            careerPath: careerPath, careerLevel: careerLevel)
        .copyWith(
          assets: List.of(startingAssets),
          avatarId: GameAvatar.resolve(avatarId).id,
          colorTheme: _signInTheme,
          education: Education(privateInstitution: privateSchool),
        );
    _consumeSignInTheme();
    if (partTimeJob != null) player = engine.setPartTime(player!, partTimeJob, primary: true);
    if (startingProfile == null && age == 18 && chooseAt18) {
      player = player!.copyWith(
        education: const Education(path: LifePath.deciding),
        monthlyIncome: 0,
        bankBalance: engine.incomeForMinor(17, tier) * 2,
      );
    }
    player = engine.startQuestMonth(cpiData!.snapshot(player!));
    notifyListeners();
    await _save();
  }

  void setAvatar(String id) {
    if (player == null || switchingHousehold) return;
    player = player!.copyWith(avatarId: GameAvatar.resolve(id).id);
    notifyListeners();
    unawaited(_save());
  }

  void setPrivateSchool(bool value) {
    final state = player!;
    if (!state.isMinor) return;
    player = state.copyWith(education: state.education.copyWith(privateInstitution: value));
    notifyListeners();
    _save();
  }

  void startAdultStudy(LifePath course,
      {StudyField field = StudyField.business,
      required bool privateInstitution,
      required bool requestEpf,
      required EmployerAid employer,
      required bool requestLoan}) {
    final next = engine.startAdultStudy(player!, course, field: field,
        privateInstitution: privateInstitution,
        requestEpf: requestEpf,
        employer: employer,
        requestLoan: requestLoan);
    if (identical(next, player)) return;
    player = next;
    notifyListeners();
    _save();
  }

  void withdrawStudies(Education expected, {CareerPath? career}) {
    final state = player;
    if (state == null || state.isMinor || !identical(state.education, expected)) {
      return;
    }
    if ((!expected.studying && !expected.paused) ||
        (expected.fullTimeStudent && career == null && state.partTimeJob == null)) {
      return;
    }
    player = state.copyWith(
      education: expected.withdraw(),
      careerLevel:expected.fullTimeStudent && career!=null ? state.levelFor(career) : state.careerLevel,
      careerPath: career,
      monthlyIncome: expected.fullTimeStudent
          ? state.partTimeJob?.monthlyPay ?? engine.incomeForRole(career!, state.levelFor(career))
          : state.monthlyIncome,
    );
    notifyListeners();
    _save();
  }

  void setPartTime(PartTimeJob? job) {
    final state = player;
    if (state == null) return;
    player = engine.setPartTime(state, job);
    notifyListeners();
    unawaited(_save());
  }

  bool? applyForJob(CareerPath career, {required int correctAnswers}) {
    final state = player;
    if (state == null) return null;
    final outcome =
        engine.applyForJob(state, career, correctAnswers: correctAnswers);
    if (outcome.hired == null) return null;
    player = _incrementQuests(outcome.player, {'interview'});
    notifyListeners();
    _save();
    return outcome.hired;
  }

  void setStudyPaused(bool paused) {
    final state = player!;
    if (!state.education.workStudy || state.education.paused == paused) return;
    if (!paused && state.sideJob != null) return;
    player = state.copyWith(education: state.education.copyWith(paused: paused));
    notifyListeners();
    _save();
  }

  void choosePath(LifePath path, {StudyField field = StudyField.business, CareerPath? career, PartTimeJob? studyJob, bool privateInstitution = false,
      bool parents = false, bool scholarship = false, bool ptptn = false}) {
    final updated = engine.choosePath(player!, path, field: field, career: career, privateInstitution: privateInstitution,
        parents: parents, scholarship: scholarship, ptptn: ptptn);
    if (identical(updated, player)) return;
    player = updated.education.fullTimeStudent ? engine.setPartTime(updated, studyJob) : updated;
    player = engine.startQuestMonth(player!);
    notifyListeners();
    _save();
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

  void setColorTheme(AppColorTheme colorTheme) {
    player = player!.copyWith(colorTheme: colorTheme);
    notifyListeners();
    _save();
  }

  void updateHousehold({int? size, bool? withFamily, bool? walkable}) {
    final state = player;
    if (state == null || state.isMinor || switchingHousehold) return;
    player = state.copyWith(householdSize: size?.clamp(1, 8),
        staysWithFamily: withFamily, walkableCommute: walkable);
    notifyListeners();
    unawaited(_save());
  }

  void recordQuestAction(String id, {PlayerState? expected}) {
    final state = player;
    if (state == null || (expected != null && !identical(state, expected))) {
      return;
    }
    final quest =
        state.quests.where((q) => q.id == id && !q.complete).firstOrNull;
    if (quest == null ||
        !(quest.practiceChallenge ||
            id == 'review_plan' ||
            id == 'read_payslip' ||
            id == 'study_check' ||
            id == 'debt_check')) {
      return;
    }
    player = _incrementQuests(state, {id});
    notifyListeners();
    unawaited(_save());
  }

  void reviewFlight(FlightRoute route) {
    final state = player;
    final key = 'airport:${route.code}';
    if (state == null || state.isMinor ||
        !state.quests.any((q) => q.id == 'compare_flights' && !q.complete) ||
        state.viewedCatalogItems.contains(key)) {
      return;
    }
    player = _incrementQuests(state.copyWith(
        viewedCatalogItems: {...state.viewedCatalogItems, key}), {'compare_flights'});
    notifyListeners();
    unawaited(_save());
  }

  void recordCatalogView(ShopItem item) {
    final state = player!;
    final comparison = state.quests.where((q) => q.paidOnCompletion).firstOrNull;
    final comparisonKey = 'price:${item.id}';
    final freshView = !state.viewedCatalogItems.contains(item.id);
    final newComparison =
        comparison != null && comparison.priceItems.contains(item.id) &&
            !state.viewedCatalogItems.contains(comparisonKey);
    final categoryKey = 'category:${item.type.name}';
    final freshCategory = !state.viewedCatalogItems.contains(categoryKey);
    final venue = item.restaurant;
    final menuKey = venue == null ? null : 'menu:${venue.name}';
    final ids = {
      if (menuKey != null && !state.viewedCatalogItems.contains(menuKey))
        'compare_menus',
      if (freshView && item.type == ProductType.tech) 'tech_prices',
      if (freshView && item.type == ProductType.healthcare) 'care_prices',
      if (freshView && item.type == ProductType.entertainment) 'day_out',
      if (freshView && item.type == ProductType.subscription) 'subscriptions',
      if (freshView &&
          const {'train_fare', 'bus_ticket', 'ride_hailing_trip'}
              .contains(item.id))
        'fares',
      if (freshCategory &&
          (item.type == ProductType.food || item.type == ProductType.delivery))
        'meal_cost',
      if (freshView && !(comparison?.priceItems.contains(item.id) ?? false))
        ...{'compare', 'minor_compare'},
      if (newComparison) comparison.id,
    };
    if (!state.quests.any((q) => ids.contains(q.id) && !q.complete)) return;
    var updated = _incrementQuests(
        state.copyWith(viewedCatalogItems: {
          ...state.viewedCatalogItems,
          item.id,
          if (newComparison) comparisonKey,
          if (menuKey != null) menuKey,
          if (ids.contains('meal_cost')) categoryKey,
        }),
        ids);
    if (newComparison &&
        !comparison.complete &&
        updated.quests.firstWhere((q) => q.id == comparison.id).complete) {
      final xp = updated.xp + comparison.rewardXp;
      updated = updated.copyWith(xp: xp, level: 1 + xp ~/ 500);
    }
    player = updated;
    notifyListeners();
    _save();
  }

  void completeShoppingLesson(PlayerState expected, ShoppingLesson lesson) {
    final state = player;
    if (!identical(state, expected) ||
        lesson != ShoppingLesson.forPlayer(expected) ||
        !expected.quests.any((quest) => quest.id == lesson.id && !quest.complete)) {
      return;
    }
    player = _incrementQuests(expected, {lesson.id});
    notifyListeners();
    unawaited(_save());
  }

  String? buy(ShopItem item, PaymentPlan plan, {int quantity = 1}) {
    final p = player!;
    final (updated, error) = _applyPurchase(p, item, plan, quantity);
    if (error != null) return error;
    _commitPurchases(updated);
    return null;
  }

  String? buyBasket(Map<ShopItem, int> basket) {
    var updated = player!;
    if (basket.isEmpty) return null;
    for (final entry in basket.entries) {
      if (!entry.key.canAddToBasket) return 'Payment plan unavailable.';
      final (next, error) =
          _applyPurchase(updated, entry.key, PaymentPlan.once, entry.value);
      if (error != null) return error;
      updated = next;
    }
    _commitPurchases(updated);
    return null;
  }

  void _commitPurchases(PlayerState updated) {
    player = updated;
    notifyListeners();
    _save();
  }

  (PlayerState, String?) _applyPurchase(
      PlayerState p, ShopItem item, PaymentPlan plan, int quantity) {
    if (p.isBankrupt) return (p, 'Game over: bankrupt');
    if (item.id.startsWith('flight_')) {
      final flight = ReturnFlight.lookup(item.id);
      if (flight == null || quantity < 1 || quantity > p.householdSize) {
        return (p, 'Invalid purchase quantity.');
      }
      if (p.isMinor) return (p, 'Flight bookings open at age 18.');
      if (p.bookedTrip != null) return (p, 'One return trip per month. Remove the current booking in Spending to change it.');
      item = flight.ticket;
    }
    item = priceItem(item, p);
    if (item.type == ProductType.utilities &&
        (p.isMinor || p.currentHome == null)) {
      return (p, 'Utilities apply only when you own or rent a home.');
    }
    if (p.isMinor &&
        (item.type == ProductType.home || item.type == ProductType.car)) {
      return (p, 'Homes and cars are available from age 18.');
    }
    if (p.isMinor && plan == PaymentPlan.instalment) {
      return (p, 'Instalment financing is available from age 18.');
    }
    if (!item.allowedPlans.contains(plan)) {
      return (p, 'Payment plan unavailable.');
    }
    final purchase = PurchaseLine(
      itemId: item.id,
      name: item.name,
      type: item.type,
      plan: plan,
      menuPrice: item.restaurant == null ? null : item.price,
      unitPaid: switch (plan) {
        PaymentPlan.full || PaymentPlan.once => item.checkoutPrice,
        PaymentPlan.instalment => money(item.price * .10),
        PaymentPlan.rent => item.monthlyPayment,
      },
      quantity: quantity,
    );
    if (quantity < 1 || (quantity != 1 && !purchase.canRemove)) {
      return (p, 'Invalid purchase quantity.');
    }
    final upfront = purchase.total;
    if (p.bankBalance - upfront < -1e-8) {
      return (p, 'Not enough bank balance for this payment.');
    }

    var assets = List<OwnedAsset>.of(p.assets);
    if (item.type == ProductType.home || item.type == ProductType.car) {
      if (item.type == ProductType.home) {
        assets.removeWhere((asset) =>
            asset.type == ProductType.home &&
            asset.paymentPlan == PaymentPlan.rent);
      }
      final balance = plan == PaymentPlan.instalment ? money(item.price - upfront) : 0.0;
      assets.add(OwnedAsset(
        id: '${item.id}_${DateTime.now().millisecondsSinceEpoch}',
        name: item.name,
        type: item.type,
        purchasePrice: item.price,
        resaleValue: money(item.price * .75),
        remainingBalance: balance,
        monthlyPayment: item.monthlyPayment,
        rentPaidThroughMonth: plan == PaymentPlan.rent ? p.month : 0,
        paymentPlan: plan,
        icon: item.icon,
      ));
    }
    final purchases = List<PurchaseLine>.of(p.purchases);
    final matchingIndex = purchase.canRemove
        ? purchases.indexWhere((line) =>
            line.itemId == purchase.itemId &&
            line.type == purchase.type &&
            line.plan == purchase.plan &&
            line.menuPrice == purchase.menuPrice &&
            line.unitPaid == purchase.unitPaid)
        : -1;
    if (matchingIndex < 0) {
      purchases.add(purchase);
    } else {
      purchases[matchingIndex] =
          purchase.withQuantity(purchases[matchingIndex].quantity + quantity);
    }
    final updated = p.copyWith(
      bankBalance: max(0.0, p.bankBalance - upfront),
      assets: assets,
      purchaseSpending: p.recordSpending(item.type, upfront),
      purchases: purchases,
    );
    final questId = _purchaseQuestId(purchase);
    return (
      questId == null ? updated : _incrementQuests(updated, {questId}),
      null
    );
  }

  String? removePurchase(PurchaseLine purchase, int quantity) {
    final state = player;
    if (state == null) return 'This purchase could not be updated.';
    final index = state.purchases.indexOf(purchase);
    if (index < 0 ||
        !purchase.canRemove ||
        quantity < 1 ||
        quantity > purchase.quantity) {
      return 'This purchase could not be updated.';
    }

    final purchases = List<PurchaseLine>.of(state.purchases);
    if (quantity == purchase.quantity) {
      purchases.removeAt(index);
    } else {
      purchases[index] = purchase.withQuantity(purchase.quantity - quantity);
    }
    final refund = purchase.unitPaid * quantity;
    final spending = state.recordSpending(purchase.type, -refund);
    if (spending[purchase.type.label]! < .00000001) {
      spending.remove(purchase.type.label);
    }

    final questId = _purchaseQuestId(purchase);
    final revokeQuest = questId != null &&
        !purchases.any((line) => _purchaseQuestId(line) == questId);
    player = state.copyWith(
      bankBalance: state.bankBalance + refund,
      purchaseSpending: spending,
      purchases: purchases,
      quests: revokeQuest
          ? [
              for (final quest in state.quests)
                quest.id == questId ? quest.copyWith(progress: 0) : quest,
            ]
          : state.quests,
    );
    notifyListeners();
    _save();
    return null;
  }

  String? _purchaseQuestId(PurchaseLine purchase) => switch (purchase.type) {
        ProductType.transport => 'transit_plan',
        ProductType.service when purchase.itemId == 'donation' => 'give',
        _ => null,
      };

  Future<String?> payAssetInFull(String assetId) async {
    if (loanSaving) return 'Your loan is being saved.';
    final state = player!;
    final asset = state.assets.where((item) => item.id == assetId).firstOrNull;
    if (asset == null ||
        asset.paymentPlan != PaymentPlan.instalment ||
        asset.remainingBalance <= 0) {
      return 'This debt is no longer outstanding.';
    }
    final amount = asset.remainingBalance;
    if (state.bankBalance + 1e-8 < amount) {
      return 'Not enough bank balance for this payment.';
    }
    final updated = state.assets
        .map((item) =>
            item.id == assetId ? item.copyWith(remainingBalance: 0) : item)
        .toList();
    player = MilestoneProgress.afterPayment(
        state,
        state.copyWith(
          bankBalance: max(0.0, state.bankBalance - amount),
          purchaseSpending:
              state.recordExpense(earlyDebtSettlementsLabel, amount),
          assets: updated,
        ));
    await saveLoanProgress();
    return null;
  }

  void updateCover(Set<Cover> selected) {
    final state = player;
    if (state == null || state.isMinor ||
        selected.any((policy) => !policy.available(state))) {
      return;
    }
    if (setEquals(selected, state.activeCover)) return;
    player = state.withCover(selected);
    notifyListeners();
    unawaited(_save());
  }

  void sellAsset(String assetId) {
    final asset = player!.assets.firstWhere((item) => item.id == assetId);
    final proceeds = max(0, asset.resaleValue - asset.remainingBalance);
    final updated = player!.assets.where((item) => item.id != assetId).toList();
    final afterSale = player!.copyWith(
      bankBalance: player!.bankBalance + proceeds,
      assets: updated,
    );
    player = afterSale.withCover(player!.activeCover);
    notifyListeners();
    _save();
  }

  double get utilityBillTotal => player!.utilityTotal;

  double get utilityBillPaid => min(utilityBillTotal,
      max(0.0, player!.purchaseSpending[ProductType.utilities.label] ?? 0));

  double get utilityBillOutstanding =>
      ((utilityBillTotal - utilityBillPaid) * 100).round() / 100;

  void payUtilityReceipt() {
    final due = utilityBillOutstanding;
    if (due <= 0) return;
    final p = player!;
    player = p.copyWith(
      bankBalance: p.bankBalance - due,
      purchaseSpending: p.recordSpending(ProductType.utilities, due),
    );
    notifyListeners();
    _save();
  }

  Future<MonthResult> endMonth({LifeEvent? resolvedEvent}) async {
    if (player!.isBankrupt) throw StateError('Game over: bankrupt');
    if (utilityBillOutstanding > 0) {
      throw StateError('Pay your utility receipt before ending the month.');
    }
    final before = player!;
    final outcome = engine.endMonth(before,
        resolvedEvent: resolvedEvent, nextPrices: cpiData?.snapshot);
    final historyEntry = SpendingMonth.fromResult(before, outcome.result);
    spendingHistory = [historyEntry, ...spendingHistory];
    player = outcome.player;
    if (!guestMode) {
      repository.queueMonth(historyEntry, before.tier, outcome.result.xpGained);
    }
    notifyListeners();
    // Persist the month with the save so history can be retried independently.
    if (!guestMode) {
      unawaited(_save());
    }
    unawaited(_playMonthSound(outcome.result.positive));
    return outcome.result;
  }

  static const _historyWarning =
      'Your monthly result is available in this session, but spending history could not sync to the cloud.';

  Future<void> _playMonthSound(bool positive) async {
    try {
      await _audio
          .play(AssetSource(positive ? 'audio/happy.wav' : 'audio/sad.wav'));
    } catch (_) {
      // A blocked or unavailable sound must not hide the month's result.
    }
  }

  Future<void> restart() async {
    final previous = player;
    if (previous?.isBankrupt == true && !guestMode) {
      if (!canUseHouseholdProfiles || switchingHousehold || saving ||
          loanSaving || saveConflict || canRetrySave) {
        return;
      }
      final slot = householdSlot;
      final user = repository.currentUser!.id;
      saving = true;
      notifyListeners();
      try {
        await repository.clearBankruptSlot();
        if (_disposed || householdSlot != slot || user != repository.currentUser?.id ||
            !identical(player, previous)) {
          return;
        }
      } on SaveConflict {
        saveError = _conflictMessage;
        return;
      } finally {
        saving = false;
        if (!_disposed) notifyListeners();
      }
    }
    player = null;
    if (previous?.isBankrupt != true || guestMode) spendingHistory = [];
    selectedTab = 0;
    notifyListeners();
  }

  Future<void> retryCloudSave() => _save();

  Future<void> _save({bool rethrowFailure = false}) async {
    if (player == null || guestMode) return;
    final state = player!;
    final request = ++_saveRequests;
    saving = true;
    saveError = null;
    notifyListeners();
    try {
      await repository.persist(state);
      if (request == _saveRequests && !repository.historyPending &&
          historyError == _historyWarning) {
        historyError = null;
      }
    } on HistorySyncFailure {
      if (request == _saveRequests) historyError = _historyWarning;
    } on SaveConflict {
      if (request == _saveRequests) {
        saveError = _conflictMessage;
      }
      if (rethrowFailure) rethrow;
    } catch (_) {
      if (request == _saveRequests) {
        saveError = 'Cloud save failed · retry before reloading';
      }
      if (rethrowFailure) rethrow;
    } finally {
      if (request == _saveRequests) saving = false;
      if (!_disposed) notifyListeners();
    }
  }

  Future<void> _loadHistory() async {
    try {
      spendingHistory = await repository.loadHistory();
      historyError = repository.historyPending ? _historyWarning : null;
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
  @override
  void dispose() {
    _disposed = true;
    _authSubscription?.cancel();
    _audio.dispose();
    super.dispose();
  }
}
