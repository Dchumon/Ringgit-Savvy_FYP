import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/services/repository.dart';
import 'package:rumah_ku_game/src/widgets/residence_scene.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
      'Supabase routes both household saves and restores the latest queued state',
      () async {
    SharedPreferences.setMockInitialValues({});
    const userId = 'test-account';
    const primary = '/rest/v1/game_saves';
    const secondary = '/rest/v1/second_household_saves';
    final rows = <String, Map<String, dynamic>>{};
    final history = <Map<String, dynamic>>[];
    bool loseResponse = false, loseSaveResponse = false;
    var writes = 0;
    final server = MockClient((request) async {
      final path = request.url.path;
      if (path == '/auth/v1/token') {
        return http.Response(
            jsonEncode({
              'access_token': 'test-token',
              'refresh_token': 'test-refresh',
              'token_type': 'bearer',
              'expires_in': 3600,
              'user': {
                'id': userId,
                'aud': 'authenticated',
                'created_at': '2026-01-01T00:00:00Z',
                'app_metadata': {},
                'user_metadata': {}
              }
            }),
            200,
            headers: {'content-type': 'application/json'});
      }
      final query = request.url.queryParameters;
      http.Response reply(Object data, [int code = 200]) =>
          http.Response(jsonEncode(data), code,
              request: request,
              headers: {'content-type': 'application/json; charset=utf-8'});
      if (path == '/rest/v1/month_history') {
        if (request.method == 'POST') {
          final record = jsonDecode(request.body) as Map<String, dynamic>;
          history.add(record);
          if (loseResponse) throw StateError('Acknowledgement lost');
          return http.Response('', 201, request: request);
        }
        expect(query['user_id'], 'eq.$userId');
        return reply([
          for (final item in history)
            if (query['created_at'] == null ||
                query['created_at'] == 'eq.${item['created_at']}')
              item
        ]);
      }
      expect(path, anyOf(primary, secondary));
      if (request.method == 'POST' || request.method == 'PATCH') {
        writes++;
        final row = jsonDecode(request.body) as Map<String, dynamic>;
        if (request.method == 'POST') {
          expect(row['user_id'], userId);
          if (rows.containsKey(path)) {
            return reply({'code': '23505', 'message': 'conflict'}, 409);
          }
        } else {
          expect(query['user_id'], 'eq.$userId');
          if (query['updated_at'] != 'eq.${rows[path]!['updated_at']}') {
            return reply([]);
          }
        }
        rows[path] = row;
        if (loseSaveResponse) throw StateError('Save confirmation lost');
        return reply([
          {'updated_at': row['updated_at']}
        ]);
      }
      expect(request.method, 'GET');
      expect(query['user_id'], 'eq.$userId');
      final row = rows[path];
      return reply([if (row != null) row]);
    });
    final backend = await Supabase.initialize(
      url: 'https://test.invalid',
      publishableKey: 'test-only',
      httpClient: server,
      authOptions: const FlutterAuthClientOptions(
          persistSession: false,
          autoRefreshToken: false,
          detectSessionInUri: false),
    );
    addTearDown(backend.dispose);
    final repository = GameRepository(supabaseEnabled: true);
    await repository.signIn('player@example.invalid', 'test-only');
    expect(repository.currentUser?.id, userId);
    expect(await repository.initialize(), isNull);
    expect(repository.cloudConnected, isTrue);
    final base = GameEngine().createPlayer('Amira', 25, HouseholdTier.B40);
    final moved = base.copyWith(month: 8, bankBalance: 2100, assets: [
      for (final item in ShopScreenState.catalog)
        if ({'kampung_home', 'compact'}.contains(item.id))
          OwnedAsset.fullyPaid(item),
    ]);
    final first = repository.save(base);
    final last = repository.save(moved);
    repository.activeHousehold = HouseholdSlot.secondary;
    final other = repository.save(base.copyWith(name: 'Lee', month: 2));
    await Future.wait([first, last, other]);

    final restored = GameRepository(supabaseEnabled: true);
    final primaryState = await restored.initialize();
    expect(primaryState!.month, 8);
    expect(primaryState.bankBalance, 2100);
    expect(sceneView(primaryState).home, 'kampung_home');
    expect(sceneView(primaryState).car, 'compact');
    final second = await restored.loadHousehold(HouseholdSlot.secondary);
    expect(second!.name, 'Lee');
    expect(second.month, 2);
    expect(rows.keys, unorderedEquals([primary, secondary]));
    expect(writes, 2);
    final updated = moved
        .withCover(Cover.values.toSet())
        .copyWith(retirementSavings: 1200.25);
    await restored.save(updated);
    repository.activeHousehold = HouseholdSlot.primary;
    await expectLater(repository.save(base), throwsA(isA<SaveConflict>()));
    expect(rows[primary]!['state']['month'], 8);
    loseSaveResponse = true;
    await expectLater(restored.save(updated), throwsA(anything));
    loseSaveResponse = false;
    await restored.save(updated);
    final result = GameEngine().endMonth(updated,
        resolvedEvent: const LifeEvent('Quiet', '', 0, 'sun'));
    final record = SpendingMonth.fromResult(updated, result.result);
    restored.queueMonth(record, updated.tier, result.result.xpGained);
    loseResponse = true;
    await expectLater(
        restored.persist(result.player), throwsA(isA<HistorySyncFailure>()));
    expect(restored.historyPending, isTrue);
    expect(history, hasLength(1));
    loseResponse = false;
    await restored.persist(result.player);
    expect(history, hasLength(1));
    final reload = GameRepository(supabaseEnabled: true);
    final after = await reload.initialize();
    expect(after!.retirementSavings, result.player.retirementSavings);
    expect(after.activeCover, updated.activeCover);
    expect((await reload.loadHistory()).single.balanceChange,
        record.balanceChange);
    expect(reload.historyPending, isFalse);
    // Model a dropped insert followed by a full browser restart.
    history.clear();
    final offline = GameRepository(supabaseEnabled: true);
    final recovered = await offline.initialize();
    expect((await offline.loadHistory()).single.month, record.month);
    expect(offline.historyPending, isTrue);
    await offline.persist(recovered!);
    expect(history, hasLength(1));
    expect(offline.historyPending, isFalse);
    expect(rows[secondary]!['state']['name'], 'Lee');

    // Simulate another browser winning a write at the exact same timestamp
    // as a request whose acknowledgement never arrived.
    loseSaveResponse = true;
    await expectLater(offline.save(recovered), throwsA(isA<StateError>()));
    loseSaveResponse = false;
    rows[primary]!['state']['writeId'] = 'another-browser';
    rows[primary]!['state']['name'] = 'Newer household';
    await expectLater(offline.save(base), throwsA(isA<SaveConflict>()));
    expect(rows[primary]!['state']['name'], 'Newer household');

    final slot = HouseholdSlot.secondary;
    restored.activeHousehold = slot;
    final bankrupt = second.copyWith(bankBalance: -305.20);
    await restored.save(bankrupt);
    final stale = GameRepository(supabaseEnabled: true)..activeHousehold = slot;
    expect((await stale.initialize())!.isBankrupt, isTrue);
    await restored.save(bankrupt);
    await expectLater(stale.clearBankruptSlot(), throwsA(isA<SaveConflict>()));
    expect(rows[secondary]!['state']['name'], 'Lee');
    loseSaveResponse = true;
    await expectLater(restored.clearBankruptSlot(), throwsA(isA<StateError>()));
    loseSaveResponse = false;
    await restored.clearBankruptSlot();
    expect(rows[secondary]!['state']['emptySlot'], isTrue);
    expect(rows[secondary]!['state']['name'], isNull);
    expect(rows[primary]!['state']['name'], 'Newer household');
    await expectLater(stale.save(bankrupt), throwsA(isA<SaveConflict>()));
    final fresh = GameRepository(supabaseEnabled: true)..activeHousehold = slot;
    expect(await fresh.initialize(), isNull);
    await fresh.save(base);
    expect((await fresh.loadHousehold(slot))!.name, base.name);
    expect(rows[secondary]!['state']['emptySlot'], isNull);
  });
}
