import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every adult and student shop item has a bundled, decodable image', () async {
    final ids = {
      ...ShopScreen.catalogForAge(17).map((item) => item.id),
      ...ShopScreen.catalogForAge(18).map((item) => item.id),
    };
    for (final id in ids) {
      final data = await rootBundle.load('assets/images/shop/$id.png');
      final codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        targetWidth: 64,
      );
      final frame = await codec.getNextFrame();
      expect(frame.image.width, greaterThan(0), reason: id);
      expect(frame.image.height, greaterThan(0), reason: id);
      frame.image.dispose();
      codec.dispose();
    }
  });
}
