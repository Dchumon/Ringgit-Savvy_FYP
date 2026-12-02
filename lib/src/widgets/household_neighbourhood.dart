import 'package:flutter/material.dart';

class HouseholdNeighbourhood extends StatelessWidget {
  const HouseholdNeighbourhood({super.key, this.description, this.footer});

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
            aspectRatio: footer == null ? 3 : 6,
            child: CustomPaint(
              painter: _NeighbourhoodScene(theme.brightness == Brightness.dark),
            ),
          ),
          if (footer != null) footer!,
          if (description != null) Padding(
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

class _NeighbourhoodScene extends CustomPainter {
  const _NeighbourhoodScene(this.dark);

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
      rectangle(x + 13, 147, 59, 20, window, 2);
      rectangle(x + 38, 150, 3, 17, trim);
      rectangle(x + 78, 144, 19, 28, roofs[i], 2);
      circle(x + 92, 159, 1.5, trim);
      for (var stripe = 0; stripe < 8; stripe++) {
        rectangle(
            x + 10 + stripe * 8, 139, 8, 8, stripe.isEven ? roofs[i] : trim, 1);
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

    rectangle(0, 171, 600, 8, dark ? const Color(0xffa18e78) : trim);
    rectangle(0, 179, 600, 21,
        dark ? const Color(0xff354455) : const Color(0xff758693));
    for (var x = 18.0; x < 600; x += 64) {
      rectangle(x, 189, 34, 2, const Color(0xaaffeac1), 1);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _NeighbourhoodScene oldDelegate) =>
      dark != oldDelegate.dark;
}
