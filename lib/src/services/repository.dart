import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models.dart';

class GameRepository {
  GameRepository({required this.supabaseEnabled});
  final bool supabaseEnabled;
  bool cloudConnected = false;
  String? loadError;
  Future<void> _pendingSave = Future.value();

  SupabaseClient? get _client => supabaseEnabled ? Supabase.instance.client : null;

  User? get currentUser => _client?.auth.currentUser;

  Stream<AuthState>? get authChanges => _client?.auth.onAuthStateChange;

  bool get passwordRecoveryRequested => kIsWeb && Uri.base.queryParameters['reset_password'] == 'true';
  Future<List<Map<String, dynamic>>> loadCpiRows() async {
    final client = _client;
    if (client == null) return [];
    return await client.from('cpi_monthly').select('date,division,index')
        .gte('date', '2026-09-01').order('date', ascending: false).limit(1000);
  }

  Future<List<Map<String, dynamic>>> loadTierIncomeAverages() async {
    final client = _client;
    if (client == null) return [];

    return await client.from('household_income_by_tier').select().order('tier');
  }

  Future<List<Map<String, dynamic>>> loadIncomePercentiles() async {
    final client = _client;
    if (client == null) return [];

    final tierAverages = await loadTierIncomeAverages();
    if (tierAverages.isEmpty) return [];

    return await client.from('dosm_household_income').select('date, percentile, income').eq('date', tierAverages.first['date']).order('percentile');
  }

  Future<PlayerState?> initialize() async {
    loadError = null;
    cloudConnected = false;
    if (!supabaseEnabled) return null;
    try {
      final client = _client!;
      final user = client.auth.currentUser;
      if (user == null || user.isAnonymous) return null;
      cloudConnected = true;
      final row = await client.from('game_saves').select('state').eq('user_id', user.id).maybeSingle();
      if (row == null) return null;
      return PlayerState.fromJson(row['state'] as Map<String, dynamic>);
    } catch (_) {
      cloudConnected = false;
      loadError = 'Could not load your saved game. Check your connection and the game_saves table permissions, then retry. Your cloud save has not been replaced.';
      return null;
    }
  }

  Future<bool> register(String email, String password) async {
    final response = await _client!.auth.signUp(email: email, password: password);
    return response.session != null;
  }

  Future<void> signIn(String email, String password) async {
    await _client!.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signInWithGoogle() async {
    await _client!.auth.signInWithOAuth(OAuthProvider.google);
  }

  Future<void> requestPasswordReset(String email) async {
    final redirectTo = kIsWeb ? Uri.base.replace(query: 'reset_password=true', fragment: '').toString() : null;
    await _client!.auth.resetPasswordForEmail(email, redirectTo: redirectTo);
  }

  Future<void> updatePassword(String password) async {
    await _client!.auth.updateUser(UserAttributes(password: password));
  }

  Future<void> clearPasswordRecoveryRedirect() async {
    if (kIsWeb) {
      await SystemNavigator.routeInformationUpdated(
        uri: Uri.base.replace(query: '', fragment: ''),
        replace: true,
      );
    }
  }

  Future<void> signOut() async {
    if (supabaseEnabled && currentUser != null) await _client!.auth.signOut();
    cloudConnected = false;
  }

  Future<void> save(PlayerState state) async {
    if (!supabaseEnabled) return;
    if (!cloudConnected || loadError != null) {
      throw StateError('Cloud save is unavailable. Retry loading your account first.');
    }
    final user = _client!.auth.currentUser;
    if (user == null || user.isAnonymous) {
      throw StateError('Log in again to save your progress.');
    }
    final data = {
      'user_id': user.id,
      'state': state.toJson(),
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    };
    final save = _pendingSave.then((_) async {
      if (currentUser?.id != user.id) throw StateError('Account changed before saving.');
      await _client!.from('game_saves').upsert(data);
    });
    _pendingSave = save.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    await save;
  }

  Future<List<SpendingMonth>> loadHistory() async {
    if (!cloudConnected || currentUser == null) return [];
    final rows = await _client!.from('month_history').select('month_number,income,balance_change,health_score,event_title,actual_expenses').eq('user_id', currentUser!.id).order('month_number', ascending: false);
    return rows.map((row) => SpendingMonth.fromJson(row)).toList();
  }

  Future<void> recordMonth(SpendingMonth month, HouseholdTier tier, int xpGained) async {
    if (!cloudConnected) return;
    final user = _client!.auth.currentUser;
    if (user == null) return;
    await _client!.from('month_history').insert({
      'user_id': user.id,
      'month_number': month.month,
      'tier': tier.name,
      'income': month.income,
      'balance_change': month.balanceChange,
      'health_score': month.score,
      'xp_gained': xpGained,
      'event_title': month.eventTitle,
      'actual_expenses': month.expenses,
    });
  }
}
