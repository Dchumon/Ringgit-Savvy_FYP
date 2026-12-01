import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/avatars.dart';
import 'package:rumah_ku_game/src/game_engine.dart';
import 'package:rumah_ku_game/src/models.dart';
import 'package:rumah_ku_game/src/widgets/avatar_picker.dart';
import 'package:rumah_ku_game/src/app.dart';
import 'package:rumah_ku_game/src/services/repository.dart';

class AvatarSaveRepository extends GameRepository {
  AvatarSaveRepository() : super(supabaseEnabled: false);
  Map<String, dynamic>? saved;
  @override
  Future<void> save(PlayerState state) async => saved = state.toJson();
}

void main() {
  testWidgets('profile editing saves appearance without restarting', (tester) async {
    final repository = AvatarSaveRepository();
    final controller = GameController(repository);
    addTearDown(controller.dispose);
    controller.player = GameEngine().createPlayer('Alex', 25, HouseholdTier.B40);
    final before = controller.player!.toJson()..remove('avatarId');
    await tester.pumpWidget(MaterialApp(home: Builder(builder: (context) =>
      Scaffold(body: TextButton(onPressed: () => editAvatar(context, controller),
        child: const Text('Edit'))))));
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chinese female'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(controller.player!.avatarId, 'chinese_female');
    expect(repository.saved!['avatarId'], 'chinese_female');
    expect(controller.player!.toJson()..remove('avatarId'), before);
    expect(PlayerState.fromJson(repository.saved!).avatarId, 'chinese_female');
  });
  test('avatar saves round trip and old or unknown IDs fall back', () {
    final player = GameEngine().createPlayer('Alex', 25, HouseholdTier.B40);
    for (final avatar in GameAvatar.all) {
      final changed = player.copyWith(avatarId: avatar.id);
      expect(PlayerState.fromJson(changed.toJson()).avatarId, avatar.id);
      final before = player.toJson()..remove('avatarId');
      final after = changed.toJson()..remove('avatarId');
      expect(after, before);
    }
    for (final value in [null, 'unknown', 12]) {
      final json = player.toJson()..['avatarId'] = value;
      expect(PlayerState.fromJson(json).avatarId, GameAvatar.all.first.id);
    }
    expect(PlayerState.fromJson(player.toJson()..remove('avatarId')).avatarId,
        GameAvatar.all.first.id);
    for (var i = 0; i < 100; i++) {
      expect(GameAvatar.all.map((avatar) => avatar.id),
          contains(GameAvatar.randomId()));
    }
  });

  testWidgets('picker works at narrow width with large text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    String? selected;
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: MediaQuery(
      data: const MediaQueryData(textScaler: TextScaler.linear(2)),
      child: SingleChildScrollView(
          child: AvatarPicker(
              selected: 'malay_male', onChanged: (id) => selected = id)),
    ))));
    await tester.tap(find.text('Malay female'));
    expect(selected, 'malay_female');
    expect(tester.takeException(), isNull);
  });
}
