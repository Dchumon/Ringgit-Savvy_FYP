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
      expect(path, anyOf(primary, secondary));
      if (request.method == 'POST') {
        final row = jsonDecode(request.body) as Map<String, dynamic>;
        expect(row['user_id'], userId);
        expect(
            request.headers['prefer'], contains('resolution=merge-duplicates'));
        rows[path] = row;
        return http.Response('', 201, request: request);
      }
      expect(request.method, 'GET');
      expect(request.url.queryParameters['user_id'], 'eq.$userId');
      expect(request.url.queryParameters['select'], 'state');
      final row = rows[path];
      return http.Response(
          jsonEncode([
            if (row != null) {'state': row['state']}
          ]),
          200,
          request: request,
          headers: {'content-type': 'application/json; charset=utf-8'});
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
  });
}
