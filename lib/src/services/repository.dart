import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models.dart';

enum HouseholdSlot {
  primary('game_saves', 'month_history'),
  secondary('second_household_saves', 'second_household_history');

  const HouseholdSlot(this.saveTable, this.historyTable);

  final String saveTable;
  final String historyTable;

  HouseholdSlot get other => this == primary ? secondary : primary;
}

typedef _AccountSlot = (String, HouseholdSlot);

class SaveConflict implements Exception {}

class HistorySyncFailure implements Exception {}

/// A month is checkpointed with the save until its history insert succeeds.
/// The timestamp is stable across retries, even if the response was lost.
class _PendingMonth {
  _PendingMonth(this.month, this.tier, this.xp, this.stamp);
  final SpendingMonth month;
  final HouseholdTier tier;
  final int xp;
  final String stamp;
  Future<void>? sending;
  Map<String, dynamic> toJson() => {
        'month_number': month.month,
        'tier': tier.name,
        'income': month.income,
        'balance_change': month.balanceChange,
        'health_score': month.score,
        'xp_gained': xp,
        'event_title': month.eventTitle,
        'actual_expenses': month.expenses,
        'created_at': stamp,
      };
  factory _PendingMonth.fromJson(Map<String, dynamic> row) => _PendingMonth(
      SpendingMonth.fromJson(row),
      HouseholdTier.values.byName(row['tier'] as String),
      row['xp_gained'] as int,
      row['created_at'] as String);
}

class GameRepository {
  GameRepository({required this.supabaseEnabled});
  final bool supabaseEnabled;
  bool cloudConnected = false;
  String? loadError;
  HouseholdSlot activeHousehold = HouseholdSlot.primary;
  Future<void> _pendingSave = Future.value();
  final _versions = <_AccountSlot, String>{};
  static final _random = Random.secure();
  final _uncertain = <_AccountSlot, String>{};
  final _outbox = <_AccountSlot, List<_PendingMonth>>{};
  final _queued = <_AccountSlot, ({PlayerState state, Future<void> done})>{};

  _AccountSlot _key(HouseholdSlot slot) => (currentUser?.id ?? '', slot);
  bool get historyPending =>
      _outbox[_key(activeHousehold)]?.isNotEmpty ?? false;
  void queueMonth(SpendingMonth month, HouseholdTier tier, int xp) {
    final pending = _outbox.putIfAbsent(_key(activeHousehold), () => []);
    pending.add(_PendingMonth(
        month, tier, xp, DateTime.now().toUtc().toIso8601String()));
  }

  Future<void> persist(PlayerState state) async {
    final slot = activeHousehold;
    final key = _key(slot);
    final queue = _outbox[key];
    final batch = queue?.toList() ?? [];
    await save(state);
    for (final entry in batch) {
      if (queue == null || !queue.contains(entry)) continue;
      if (_key(activeHousehold) != key) return;
      try {
        await (entry.sending ??= recordMonth(entry.month, entry.tier, entry.xp,
            createdAt: entry.stamp));
        queue.remove(entry);
      } catch (_) {
        entry.sending = null;
        throw HistorySyncFailure();
      }
    }
  }

  SupabaseClient? get _client =>
      supabaseEnabled ? Supabase.instance.client : null;

  User? get currentUser => _client?.auth.currentUser;

  Stream<AuthState>? get authChanges => _client?.auth.onAuthStateChange;

  bool get passwordRecoveryRequested =>
      kIsWeb && Uri.base.queryParameters['reset_password'] == 'true';
  Future<List<Map<String, dynamic>>> loadCpiRows() async {
    final client = _client;
    if (client == null) return [];
    return await client
        .from('cpi_monthly')
        .select('date,division,index')
        .gte('date', '2026-09-01')
        .order('date', ascending: false)
        .limit(1000);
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

    return await client
        .from('dosm_household_income')
        .select('date, percentile, income')
        .eq('date', tierAverages.first['date'])
        .order('percentile');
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
      return await loadHousehold(activeHousehold);
    } catch (_) {
      cloudConnected = false;
      loadError =
          'Could not load your saved game. Check your connection and the game_saves table permissions, then retry. Your cloud save has not been replaced.';
      return null;
    }
  }

  Future<PlayerState?> loadHousehold(HouseholdSlot slot) async {
    final user = currentUser;
    if (user == null || user.isAnonymous || !cloudConnected) {
      throw StateError('Could not open the other household.');
    }
    await _pendingSave;
    if (currentUser?.id != user.id) {
      throw StateError('Could not open the other household.');
    }
    final row = await _client!
        .from(slot.saveTable)
        .select('state,updated_at')
        .eq('user_id', user.id)
        .maybeSingle();
    if (currentUser?.id != user.id) {
      throw StateError('Account changed while loading.');
    }
    final key = (user.id, slot);
    _uncertain.remove(key);
    if (row == null) {
      _versions.remove(key);
      _outbox.remove(key);
      return null;
    }
    _versions[key] = row['updated_at'] as String;
    final data = row['state'] as Map<String, dynamic>;
    _outbox[key] = [
      for (final entry in data['pendingHistory'] as List? ?? const [])
        _PendingMonth.fromJson(entry as Map<String, dynamic>)
    ];
    // Retain updated_at even for an empty slot. The next household must
    // replace this exact marker, never a newer save from another browser.
    if (data['emptySlot'] == true) return null;
    return PlayerState.fromJson(data);
  }

  Future<bool> register(String email, String password) async {
    final response =
        await _client!.auth.signUp(email: email, password: password);
    return response.session != null;
  }

  Future<void> signIn(String email, String password) async {
    await _client!.auth.signInWithPassword(email: email, password: password);
  }

  Future<void> signInWithGoogle() async {
    await _client!.auth.signInWithOAuth(OAuthProvider.google);
  }

  Future<void> requestPasswordReset(String email) async {
    final redirectTo = kIsWeb
        ? Uri.base
            .replace(query: 'reset_password=true', fragment: '')
            .toString()
        : null;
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
    await _pendingSave;
    if (supabaseEnabled && currentUser != null) await _client!.auth.signOut();
    _versions.clear();
    _uncertain.clear();
    _outbox.clear();
    cloudConnected = false;
  }

  Future<void> save(PlayerState state) async {
    if (!supabaseEnabled) return;
    if (!cloudConnected || loadError != null) {
      throw StateError(
          'Cloud save is unavailable. Retry loading your account first.');
    }
    final user = _client!.auth.currentUser;
    if (user == null || user.isAnonymous) {
      throw StateError('Log in again to save your progress.');
    }
    final slot = activeHousehold;
    final key = (user.id, slot);
    // Keep one waiting snapshot per household. Callers share its result.
    final waiting = _queued[key];
    if (waiting != null) {
      _queued[key] = (state: state, done: waiting.done);
      return waiting.done;
    }
    final done = _pendingSave.then((_) async {
      final latest = _queued.remove(key)!.state;
      if (currentUser?.id != user.id) {
        throw StateError('Account changed before saving.');
      }
      await _write(key, latest);
    });
    _queued[key] = (state: state, done: done);
    _pendingSave =
        done.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    await done;
  }

  /// Clear only the selected slot's progress. History stays append-only.
  Future<void> clearBankruptSlot() async {
    final slot = activeHousehold;
    final key = _key(slot);
    if (!cloudConnected || loadError != null || currentUser?.isAnonymous != false ||
        !_versions.containsKey(key) || historyPending) {
      throw StateError('Cloud save is unavailable. Retry loading your account first.');
    }
    final prior = _versions[key];
    final done = _pendingSave.then((_) async {
      if (key != _key(activeHousehold) || prior != _versions[key] || historyPending) {
        throw SaveConflict();
      }
      await _write(key, null);
    });
    _pendingSave = done.then<void>((_) {}, onError: (Object _, StackTrace __) {});
    await done;
  }

  Future<void> _write(_AccountSlot key, PlayerState? state) async {
    final (userId, slot) = key;
    final table = slot.saveTable;
    final client = _client!;
    final pending = List.of(_outbox[key] ?? const <_PendingMonth>[]);
    // Two browsers can write in the same millisecond. A timestamp alone
    // cannot identify our own write after a lost acknowledgement.
    if (_uncertain[key] case final attempted?) {
      final row = await client
          .from(table)
          .select('updated_at,state')
          .eq('user_id', userId)
          .maybeSingle();
      if (row != null && row['state']?['writeId'] == attempted) {
        _versions[key] = row['updated_at'] as String;
      }
      _uncertain.remove(key);
    }
    final prior = _versions[key];
    final now = DateTime.now().toUtc();
    final stamp = prior != null && !now.isAfter(DateTime.parse(prior))
        ? DateTime.parse(prior)
            .toUtc()
            .add(const Duration(milliseconds: 1))
            .toIso8601String()
        : now.toIso8601String();
    final writeId = List.generate(4, (_) => _random.nextInt(1 << 30)).join('-');
    final data = {
      'state': {
        if (state == null) 'emptySlot': true else ...state.toJson(),
        'writeId': writeId,
        if (pending.isNotEmpty)
          'pendingHistory': [for (final m in pending) m.toJson()]
      },
      'updated_at': stamp,
    };
    if (currentUser?.id != userId) {
      throw StateError('Account changed before saving.');
    }
    _uncertain[key] = writeId;
    try {
      // A first save must never replace an existing household. Later writes
      // succeed only against the version this session actually read.
      final saved = prior == null
          ? await client
              .from(table)
              .insert({'user_id': userId, ...data}).select('updated_at')
          : await client
              .from(table)
              .update(data)
              .eq('user_id', userId)
              .eq('updated_at', prior)
              .select('updated_at');
      _uncertain.remove(key);
      if (saved.isEmpty) throw SaveConflict();
      _versions[key] = saved.single['updated_at'] as String;
    } on PostgrestException catch (e) {
      if (e.code == '23505') {
        _uncertain.remove(key);
        throw SaveConflict();
      }
      rethrow;
    }
  }

  Future<List<SpendingMonth>> loadHistory() =>
      loadHouseholdHistory(activeHousehold);

  Future<List<SpendingMonth>> loadHouseholdHistory(HouseholdSlot slot) async {
    if (!cloudConnected || currentUser == null) return [];
    final key = _key(slot);
    final rows = await _client!
        .from(slot.historyTable)
        .select(
            'month_number,income,balance_change,health_score,event_title,actual_expenses,created_at')
        .eq('user_id', key.$1)
        .order('created_at', ascending: false);
    if (_key(slot) != key) throw StateError('Account changed while loading.');
    final pending = _outbox[key] ?? [];
    if (pending.isNotEmpty) {
      final saved = {
        for (final row in rows)
          (
            row['month_number'],
            DateTime.parse(row['created_at'] as String).toUtc()
          )
      };
      pending.removeWhere((m) =>
          saved.contains((m.month.month, DateTime.parse(m.stamp).toUtc())));
    }
    return [
      for (final entry in pending.reversed) entry.month,
      ...rows.map(SpendingMonth.fromJson),
    ];
  }

  Future<void> recordMonth(
      SpendingMonth month, HouseholdTier tier, int xpGained,
      {required String createdAt}) async {
    if (!cloudConnected || currentUser == null) {
      throw StateError('History is unavailable.');
    }
    final key = _key(activeHousehold);
    final table = key.$2.historyTable;
    // A new game can reuse month numbers, so check the original timestamp too.
    final found = await _client!
        .from(table)
        .select('id')
        .eq('user_id', key.$1)
        .eq('month_number', month.month)
        .eq('created_at', createdAt)
        .limit(1);
    if (found.isNotEmpty) return;
    if (_key(activeHousehold) != key) {
      throw StateError('Account changed before saving.');
    }
    await _client!.from(table).insert({
      'user_id': key.$1,
      ..._PendingMonth(month, tier, xpGained, createdAt).toJson(),
    });
  }
}
