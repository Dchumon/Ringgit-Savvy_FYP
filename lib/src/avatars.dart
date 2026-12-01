import 'dart:math';

class GameAvatar {
  const GameAvatar(this.id, this.label);
  final String id;
  final String label;
  String get asset => 'assets/avatars/$id.png';

  static const all = [
    GameAvatar('malay_male', 'Malay male'),
    GameAvatar('malay_female', 'Malay female'),
    GameAvatar('chinese_male', 'Chinese male'),
    GameAvatar('chinese_female', 'Chinese female'),
    GameAvatar('indian_male', 'Indian male'),
    GameAvatar('indian_female', 'Indian female'),
    GameAvatar('indigenous_male', 'Indigenous East Malaysian male'),
    GameAvatar('indigenous_female', 'Indigenous East Malaysian female'),
  ];
  static GameAvatar resolve(Object? id) =>
      all.firstWhere((avatar) => avatar.id == id, orElse: () => all.first);
  static String randomId() => all[Random().nextInt(all.length)].id;
}
