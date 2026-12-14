import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumah_ku_game/src/screens/shop_screen.dart';
import 'package:rumah_ku_game/src/widgets/shop_street.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every storefront and shop item has a bundled, decodable image', () async {
    final paths = {
      'assets/images/street/directory.jpg',
      ...StreetShop.values.map((shop) => shop.image),
      ...ShopScreen.catalogForAge(17).map((item) => item.imageAsset),
      ...ShopScreen.catalogForAge(18).map((item) => item.imageAsset),
    };
    for (final path in paths) {
      final data = await rootBundle.load(path);
      final codec = await ui.instantiateImageCodec(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
        targetWidth: 64,
      );
      final frame = await codec.getNextFrame();
      expect(frame.image.width, greaterThan(0), reason: path);
      expect(frame.image.height, greaterThan(0), reason: path);
      frame.image.dispose();
      codec.dispose();
    }
  });
}
