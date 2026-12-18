import 'dart:math' as math;

import '../models.dart';
import 'package:flutter/material.dart';

class HouseholdNeighbourhood extends StatelessWidget {
  const HouseholdNeighbourhood(
      {super.key, this.description, this.footer, this.tier});
  final HouseholdTier? tier;

  final String? description;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.secondaryContainer,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 3,
            child: CustomPaint(
              painter:
                  NeighbourhoodScene(theme.brightness == Brightness.dark, tier),
            ),
          ),
          if (footer != null) footer!,
          if (description != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text(
                description!,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: theme.colorScheme.onSecondaryContainer),
              ),
            ),
        ],
      ),
    );
  }
}

class NeighbourhoodScene extends CustomPainter {
  const NeighbourhoodScene(this.dark, this.tier);
  final HouseholdTier? tier;

  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 600, size.height / 200);
    final paint = Paint();

    void rectangle(double x, double y, double width, double height, Color color,
        [double radius = 0]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, width, height),
          Radius.circular(radius),
        ),
        paint..color = color,
      );
    }

    void circle(double x, double y, double radius, Color color) {
      canvas.drawCircle(Offset(x, y), radius, paint..color = color);
    }

    void shape(Path path, Color color) {
      canvas.drawPath(path, paint..color = color);
    }

    final skyTop = dark ? const Color(0xff314b6c) : const Color(0xff80d2ef);
    final skyBottom = dark ? const Color(0xff697a8d) : const Color(0xffffecc8);
    const sky = Rect.fromLTWH(0, 0, 600, 200);
    canvas.drawRect(
      sky,
      paint
        ..shader = LinearGradient(
          colors: [skyTop, skyBottom],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(sky),
    );
    paint.shader = null;
    circle(492, 43, 27, const Color(0xffffdd83));
    circle(492, 43, 34, const Color(0x33ffe5ae));

    final cloud = dark ? const Color(0x55e3ecfa) : const Color(0xdffff9e9);
    for (final (x, y) in [(78.0, 42.0), (196.0, 29.0), (538.0, 66.0)]) {
      rectangle(x, y, 62, 14, cloud, 7);
      circle(x + 20, y + 1, 13, cloud);
      circle(x + 37, y + 2, 10, cloud);
    }

    shape(
      Path()
        ..moveTo(0, 112)
        ..quadraticBezierTo(106, 54, 219, 108)
        ..quadraticBezierTo(360, 159, 467, 93)
        ..quadraticBezierTo(532, 68, 600, 113)
        ..lineTo(600, 170)
        ..lineTo(0, 170)
        ..close(),
      dark ? const Color(0xff466b71) : const Color(0xff8fc5ae),
    );
    shape(
      Path()
        ..moveTo(0, 133)
        ..quadraticBezierTo(98, 100, 183, 132)
        ..quadraticBezierTo(306, 162, 392, 119)
        ..quadraticBezierTo(494, 98, 600, 131)
        ..lineTo(600, 176)
        ..lineTo(0, 176)
        ..close(),
      dark ? const Color(0xff335b5b) : const Color(0xff65a78b),
    );

    final wallColors = dark
        ? const [Color(0xffba816c), Color(0xff6199a2), Color(0xffbb9b63)]
        : const [Color(0xffffac8e), Color(0xff91d3d2), Color(0xffffd88e)];
    const roofs = [Color(0xffaa4d4d), Color(0xff3d6f83), Color(0xffbf6648)];
    const window = Color(0xff345563);
    const trim = Color(0xffffeac1);
    if (tier == HouseholdTier.B40) {
      for (var block = 0; block < 3; block++) {
        final x = 106.0 + block * 128;
        final y = 62.0 + (block % 2) * 12;
        rectangle(x, y, 108, 174 - y, wallColors[block], 3);
        rectangle(x - 3, y - 3, 114, 6, roofs[block], 2);
        for (var floor = 0; floor < 3; floor++) {
          for (var col = 0; col < 4; col++) {
            rectangle(x + 9 + col * 24, y + 10 + floor * 24, 14, 13, window, 2);
          }
          rectangle(x + 4, y + 25 + floor * 24, 100, 3, trim);
        }
        rectangle(x + 48, 151, 16, 22, roofs[block]);
      }
    } else if (tier == HouseholdTier.M40 || tier == HouseholdTier.T20) {
      final garden = tier == HouseholdTier.T20;
      for (var i = 0; i < (garden ? 2 : 5); i++) {
        final x = garden ? 120.0 + i * 208 : 104.0 + i * 79;
        final width = garden ? 138.0 : 77.0;
        rectangle(x, 112, width, 61, wallColors[i % 3], 2);
        shape(
            Path()
              ..moveTo(x - 5, 115)
              ..lineTo(x + width * .5, garden ? 68 : 81)
              ..lineTo(x + width + 5, 115)
              ..close(),
            roofs[i % 3]);
        rectangle(x + 10, 124, width * .38, 21, window, 2);
        rectangle(x + width * .68, 130, 16, 43, roofs[i % 3]);
        rectangle(x + 4, 162, width * .52, 10, const Color(0xff53835a), 4);
        if (garden) {
          rectangle(x - 18, 135, 5, 38, const Color(0xff74604b));
          circle(x - 16, 128, 17, const Color(0xff38866e));
        }
      }
    } else {
      for (var i = 0; i < wallColors.length; i++) {
        final x = 138.0 + i * 108;
        final roofline = i == 1 ? 82.0 : 94.0;
        rectangle(x, roofline, 106, 172 - roofline, wallColors[i], 2);
        shape(
          Path()
            ..moveTo(x - 8, roofline + 5)
            ..lineTo(x + 4, roofline - 11)
            ..lineTo(x + 101, roofline - 11)
            ..lineTo(x + 114, roofline + 5)
            ..close(),
          roofs[i],
        );
        rectangle(x - 6, roofline + 4, 118, 4, const Color(0xff684e4b), 1);
        for (final dx in [16.0, 62.0]) {
          rectangle(x + dx, roofline + 18, 28, 20, trim, 3);
          rectangle(x + dx + 3, roofline + 21, 22, 14, window, 1);
          rectangle(x + dx + 13, roofline + 21, 2, 14, trim);
        }
        if (i == 1) {
          rectangle(x + 6, 123, 94, 5, trim, 1);
          for (var pane = 0; pane < 9; pane++) {
            rectangle(x + 8 + pane * 11, 114, 2, 10, roofs[i]);
          }
          rectangle(x + 7, 113, 92, 2, roofs[i]);
        }
        rectangle(x + 13, 147, 59, 20, dark ? trim : window, 2);
        rectangle(x + 38, 150, 3, 17, trim);
        rectangle(x + 78, 144, 19, 28, roofs[i], 2);
        circle(x + 92, 159, 1.5, trim);
        for (var stripe = 0; stripe < 8; stripe++) {
          rectangle(x + 10 + stripe * 8, 139, 8, 8,
              stripe.isEven ? roofs[i] : trim, 1);
        }
      }
    }

    for (final (x, y) in [(64.0, 85.0), (526.0, 96.0), (565.0, 78.0)]) {
      shape(
        Path()
          ..moveTo(x - 4, 173)
          ..quadraticBezierTo(x + 2, 127, x - 3, y)
          ..lineTo(x + 3, y)
          ..quadraticBezierTo(x + 12, 131, x + 5, 173)
          ..close(),
        const Color(0xff83634b),
      );
      for (final dx in [-34.0, -22.0, 17.0, 34.0]) {
        shape(
          Path()
            ..moveTo(x, y + 4)
            ..quadraticBezierTo(x + dx * .48, y - 24, x + dx, y + 6)
            ..quadraticBezierTo(x + dx * .52, y - 7, x, y + 4),
          dx < 0 ? const Color(0xff2a755e) : const Color(0xff408f6b),
        );
      }
    }

    if (tier == null) {
      // Jalur Gemilang on the pavement, with fourteen stripes and a 14-point star.
      const blue = Color(0xff123775);
      const gold = Color(0xffffd54f);
      rectangle(24, 99, 3, 74, trim, 1);
      circle(25.5, 98, 2.6, gold);
      for (var i = 0; i < 14; i++) {
        rectangle(27, 101 + 2.0 * i, 56, 2,
            i.isEven ? const Color(0xffd64343) : Colors.white);
      }
      rectangle(27, 101, 28, 16, blue);
      circle(36, 109, 6, gold);
      circle(38, 109, 5.4, blue);
      final star = Path();
      for (var i = 0; i < 28; i++) {
        final angle = i * math.pi / 14;
        final radius = i.isEven ? 5.3 : 2.4;
        final x = 46 + radius * math.sin(angle);
        final y = 109 - radius * math.cos(angle);
        if (i == 0) {
          star.moveTo(x, y);
        } else {
          star.lineTo(x, y);
        }
      }
      shape(star..close(), gold);
      for (final x in [105.0, 491.0]) {
        rectangle(x - 11, 162, 22, 10, roofs.first, 2);
        circle(x, 154, 12, const Color(0xff257358));
        circle(x + 8, 157, 7, const Color(0xff4f9764));
        circle(x - 4, 151, 2.5, gold);
        circle(x + 5, 155, 2.5, trim);
      }
    }
    rectangle(0, 171, 600, 8, dark ? const Color(0xffa18e78) : trim);
    rectangle(0, 179, 600, 21,
        dark ? const Color(0xff354455) : const Color(0xff758693));
    for (var x = 18.0; x < 600; x += 64) {
      rectangle(x, 189, 34, 2, const Color(0xaaffeac1), 1);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant NeighbourhoodScene oldDelegate) =>
      dark != oldDelegate.dark || tier != oldDelegate.tier;
}
