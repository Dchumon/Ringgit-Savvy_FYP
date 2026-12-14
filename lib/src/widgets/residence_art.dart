part of 'residence_scene.dart';

// Sky and street are separate layers. Only the sky repaints during the breeze.
class _Sky extends CustomPainter {
  _Sky(this.light, this.breeze) : super(repaint: breeze);
  final SceneLight light;
  final Animation<double>? breeze;

  @override
  void paint(Canvas c, Size size) {
    final t = breeze?.value ?? .6;
    final night = light == SceneLight.night;
    final dusk = light == SceneLight.dusk;
    final colors = switch (light) {
      SceneLight.day => const [
          Color(0xff60c9fa),
          Color(0xffbdecfa),
          Color(0xffffefb8)
        ],
      SceneLight.dusk => const [
          Color(0xff8375bf),
          Color(0xffffada1),
          Color(0xffffdb82)
        ],
      SceneLight.night => const [
          Color(0xff14254c),
          Color(0xff315489),
          Color(0xff7190b1)
        ],
    };
    final rect = Offset.zero & size;
    c.drawRect(
        rect,
        Paint()
          ..shader = LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: colors)
              .createShader(rect));
    c.save();
    c.scale(size.width / 500, size.height / 240);
    final p = Paint();
    if (night) {
      for (var i = 0; i < 25; i++) {
        c.drawCircle(Offset(248 + (i * 97) % 251.0, 10 + (i * 43) % 115.0),
            i % 3 == 0 ? 1.6 : .9, p..color = const Color(0xeaffefc6));
      }
    }
    c.save();
    c.translate(302, dusk ? 75 : 38);
    // Undo the sky stretch to keep the sun and moon round on wide screens.
    c.scale((size.height / 240) / (size.width / 500), 1);
    const orb = Offset.zero;
    final glow = night ? const Color(0xfffff8d7) : const Color(0xffffed91);
    for (final radius in [39.0, 29.0, 19.0]) {
      c.drawCircle(orb, radius,
          p..color = glow.withValues(alpha: radius == 19 ? 1 : .19));
    }
    if (night) {
      c.drawCircle(
          orb + const Offset(8, -6), 16, p..color = const Color(0xff233b68));
    }
    c.restore();
    for (final (x, y, s) in [
      (203.0, 64.0, .83),
      (306.0, 20.0, .6),
      (413.0, 57.0, 1.0)
    ]) {
      c.save();
      c.translate(x + t * 29 * s, y);
      c.scale(s);
      p.color = night
          ? const Color(0x406789bb)
          : dusk
              ? const Color(0x9fffe3d1)
              : const Color(0xd0ffffff);
      final cloud = Path()
        ..moveTo(0, 10)
        ..quadraticBezierTo(0, -1, 13, 0)
        ..cubicTo(14, -20, 41, -22, 46, -6)
        ..quadraticBezierTo(65, -12, 67, 3)
        ..quadraticBezierTo(82, 4, 82, 12)
        ..quadraticBezierTo(44, 17, 0, 10);
      c.drawPath(cloud, p);
      c.restore();
    }
    if (!night) {
      for (var i = 0; i < 3; i++) {
        final x = 240 + 245 * t + i * 19;
        final y = 75 - 42 * math.sin(math.pi * t) + [3, 12, 0][i];
        final wing = 4 * math.sin(t * 34 + i * .7);
        c.drawPath(
            Path()
              ..moveTo(x - 6, y - wing)
              ..quadraticBezierTo(x - 3, y - 3, x, y + 1)
              ..quadraticBezierTo(x + 3, y - 3, x + 6, y - wing),
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1.8
              ..strokeCap = StrokeCap.round
              ..color = const Color(0xae214a60));
      }
    }
    c.restore();
    c.save();
    _alignStreet(c, size);
    final sway = math.sin(t * 4 * math.pi) * .095;
    _Village(c, light)
      ..towers()
      ..palm(-84, 184, 91, sway)
      ..palm(101, 185, 74, -sway);
    c.restore();
  }

  @override
  bool shouldRepaint(_Sky old) => old.light != light || old.breeze != breeze;
}

class _Street extends CustomPainter {
  const _Street(this.view, this.light);
  final SceneView view;
  final SceneLight light;
  @override
  bool shouldRepaint(_Street old) => old.view != view || old.light != light;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    _alignStreet(canvas, size);
    _Village(canvas, light).draw(view);
    canvas.restore();
  }
}

void _alignStreet(Canvas canvas, Size size) {
  final scale = math.min(size.width / 445, size.height / 236);
  canvas.translate(size.width * .748, size.height - 236 * scale);
  canvas.scale(scale);
}

/// Design coordinates use a 236-unit horizon with the doorstep at y=188.
class _Village {
  _Village(this.c, this.light);
  final Canvas c;
  final SceneLight light;
  bool get lit => light != SceneLight.day;
  bool get night => light == SceneLight.night;
  static const ink = 0xff183e4b,
      ivory = 0xfffff4d8,
      wood = 0xff995536,
      green = 0xff208866,
      lime = 0xff86cd59,
      teal = 0xff237978,
      red = 0xffef714c;
  final Paint fill = Paint();
  final Paint pen = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  Color tint(int color) {
    if (!lit || color == 0xffffdf83 || color == ink) return Color(color);
    return Color.lerp(
        Color(color),
        night ? const Color(0xff162c58) : const Color(0xffe56f5a),
        night ? .52 : .13)!;
  }

  void paint(Path path, int color, [double w = 2]) {
    c.drawPath(path, fill..color = tint(color));
    if (w > 0) {
      c.drawPath(
          path,
          pen
            ..color = const Color(ink)
            ..strokeWidth = w);
    }
  }

  void box(double x, double y, double w, double h, int color,
      {double r = 1, double edge = 2}) {
    paint(
        Path()
          ..addRRect(RRect.fromRectAndRadius(
              Rect.fromLTWH(x, y, w, h), Radius.circular(r))),
        color,
        edge);
  }

  void oval(double x, double y, double rx, double ry, int color,
      [double edge = 0]) {
    paint(
        Path()
          ..addOval(Rect.fromCenter(
              center: Offset(x, y), width: 2 * rx, height: 2 * ry)),
        color,
        edge);
  }

  void line(double x, double y, double x2, double y2,
      [int color = ink, double w = 1.8]) {
    c.drawLine(
        Offset(x, y),
        Offset(x2, y2),
        pen
          ..color = tint(color)
          ..strokeWidth = w);
  }

  void towers() {
    for (final x in [75.0, 92.0]) {
      box(x, 91, 14, 68, 0xff76acc3, edge: 0);
      box(x + 2, 76, 10, 18, 0xff76acc3, edge: 0);
      box(x + 4, 68, 6, 14, 0xff76acc3, edge: 0);
      line(x + 7, 56, x + 7, 70, 0xff568da5, 1.5);
      for (var y = 82.0; y < 126; y += 6) {
        line(x + 3, y, x + 11, y, 0xffb4e2e8, 1.5);
      }
    }
    box(87, 106, 6, 5, 0xff6291a7, edge: 0);
  }

  void draw(SceneView view) {
    for (var i = 0; i < 16; i++) {
      oval(i * 43 - 348.0, 170, 60, 24 + (i * 21) % 27.0, 0xff5ab6a1);
      oval(i * 43 - 333.0, 177, 44, 18 + (i * 13) % 23.0, 0xff208679);
    }
    box(-800, 176, 1600, 20, 0xff8acd5a, edge: 0);
    box(-800, 191, 1600, 15, 0xffedd1ad, edge: 0);
    for (var x = -320.0; x < 320; x += 30) {
      line(x, 192, x - 7, 205, 0xffc99873, 1);
    }
    box(-800, 206, 1600, 40, 0xff546881, edge: 0);
    box(-800, 202, 1600, 5, 0xfffcdfb5, edge: 0);
    for (var x = -320.0; x < 320; x += 48) {
      box(x, 226, 26, 3, ivory, edge: 0);
    }
    oval(0, 189, 91, 6, 0xff4f8350);
    switch (view.home) {
      case 'unsettled':
        stop();
      case 'kampung_home':
        kampung();
      case 'rental_room':
        lodge();
      case 'studio_apartment':
        tower(3, 2, 0xffffb985, 0xff396994);
      case 'flat_home':
        tower(4, 4, 0xffffe6ad, 0xff557d92);
      case 'affordable_apartment':
        tower(4, 3, 0xffabe0cb, teal);
      case 'condo_rent':
        tower(5, 3, ivory, 0xff276799);
      case 'terrace_home':
        terrace(false);
      case 'semi_detached_house':
        terrace(true);
      case 'bungalow':
        villa();
      default:
        cottage();
    }
    bush(-86, 193, 1);
    bush(87, 193, .84);
    if (view.car case final car?) parkedCar(car);
  }

  void palm(double x, double y, double h, double sway) {
    c.save();
    c.translate(x, y);
    c.scale(h / 100);
    paint(
        Path()
          ..moveTo(-5, 0)
          ..quadraticBezierTo(-9, -48, 0, -92)
          ..lineTo(5, -92)
          ..quadraticBezierTo(-2, -47, 4, 0)
          ..close(),
        wood);
    for (var i = 0; i < 5; i++) {
      line(-3, -12 - i * 13.0, 2, -15 - i * 13.0, 0xffe9ab69, 2);
    }
    c.translate(2, -92);
    for (final angle in [-2.6, -1.84, -1.12, -.25, .64, 1.0]) {
      c.save();
      c.rotate(angle + sway);
      paint(
          Path()
            ..moveTo(0, 0)
            ..cubicTo(5, -24, 36, -21, 43, 5)
            ..quadraticBezierTo(29, -4, 24, -3)
            ..lineTo(24, -9)
            ..lineTo(19, -3)
            ..quadraticBezierTo(11, -5, 0, 0),
          angle < 0 ? lime : green,
          1.5);
      c.restore();
    }
    c.restore();
  }

  void bush(double x, double y, double size) {
    c.save();
    c.translate(x, y);
    c.scale(size);
    for (final (dx, r) in [(-14.0, 11.0), (0.0, 16.0), (14.0, 10.0)]) {
      oval(dx, -r, r, r, green, 1.6);
      oval(dx - 2, -r * 1.45, r * .7, r * .5, lime);
    }
    for (final (dx, dy) in [(-14.0, -11.0), (0.0, -17.0), (12.0, -9.0)]) {
      for (var i = 0; i < 5; i++) {
        oval(dx + math.cos(i * 1.257) * 3, dy + math.sin(i * 1.257) * 3, 2.6,
            2.6, 0xffff715d);
      }
      oval(dx, dy, 1.8, 1.8, 0xffffdf83);
    }
    box(-27, -5, 54, 8, ivory, r: 3, edge: 1.5);
    c.restore();
  }

  void window(double x, double y, double w, double h, {bool on = true}) {
    final glow = lit && on;
    box(x, y, w, h, glow ? 0xffffdf83 : 0xff72c8da, r: 2);
    line(x + 3, y + h * .55, x + w * .4, y + 3, glow ? ivory : 0xffcbf1f1, 2);
    line(x + w * .53, y + 1, x + w * .53, y + h - 1);
    line(x, y + h * .38, x + w, y + h * .38, ink, 1.2);
    box(x - 2, y + h, w + 4, 3, ivory, edge: 1.3);
  }

  void door(double x, double y, double h) {
    box(x, y, 20, h, wood, r: 2);
    box(x + 4, y + 4, 12, h * .38, lit ? 0xffffdf83 : 0xff8ed4db, edge: 1.5);
    oval(x + 16, y + h * .69, 1.7, 1.7, 0xffffdf83);
  }

  void roof(double x, double y, double w, double h, int color) {
    paint(
        Path()
          ..moveTo(x, y)
          ..lineTo(x + h * .85, y - h)
          ..lineTo(x + w - h * .85, y - h)
          ..lineTo(x + w, y)
          ..close(),
        color);
    for (double i = 0; i < h - 5; i += 7) {
      line(x + i * .85 + 3, y - i - 2, x + w - i * .85 - 3, y - i - 2,
          0xffa54f39, 1.2);
    }
    box(x - 1, y, w + 2, 5, ivory);
  }

  void gable(double x, double y, double w, double h, int color) {
    paint(
        Path()
          ..moveTo(x - w / 2, y)
          ..lineTo(x, y - h)
          ..lineTo(x + w / 2, y)
          ..close(),
        color);
    for (final sign in [-1, 1]) {
      line(x, y - h, x + sign * (w / 2 + 4), y + 3, ink, 8);
      line(x, y - h, x + sign * (w / 2 + 4), y + 3, ivory, 4);
    }
    oval(x, y - h * .35, 5, 5, teal, 1.4);
  }

  void stop() {
    box(-42, 123, 84, 62, 0xff9fd9d0);
    for (final x in [-46.0, 42.0]) {
      box(x, 119, 5, 70, teal);
    }
    box(-55, 112, 110, 12, teal, r: 4);
    box(-38, 129, 25, 20, ivory);
    for (var i = 0; i < 3; i++) {
      line(-33, 134 + i * 5.0, -18, 134 + i * 5.0, red, 2);
    }
    for (final x in [-26.0, 21.0]) {
      box(x, 168, 5, 20, ink);
    }
    box(-31, 162, 62, 8, wood);
    box(55, 99, 4, 90, ink);
    box(47, 88, 20, 21, lit ? 0xffffdf83 : ivory, r: 6);
    box(13, 171, 12, 8, wood, r: 3);
    box(5, 175, 28, 14, red, r: 4);
    line(14, 176, 14, 188);
  }

  void kampung() {
    for (double x = -60; x <= 60; x += 30) {
      box(x, 161, 7, 28, wood);
    }
    box(-63, 106, 126, 58, 0xffd39150);
    for (double x = -59; x < 63; x += 7) {
      line(x, 108, x, 163, wood, 1);
    }
    roof(-73, 110, 146, 31, red);
    gable(-24, 109, 75, 49, wood);
    gable(34, 109, 48, 29, wood);
    window(-53, 121, 21, 26);
    window(24, 121, 26, 26);
    door(-18, 119, 44);
    for (double x = -64; x <= 62; x += 7) {
      oval(x, 115, 3.5, 3.5, ivory, 1);
    }
    for (double x = 8; x < 64; x += 6) {
      line(x, 150, x, 163, ink, 2);
    }
    box(6, 147, 60, 4, wood);
    box(-68, 162, 136, 6, wood);
    for (var i = 0; i < 4; i++) {
      box(-22.0 - i * 2, 167 + i * 6.0, 28.0 + i * 4, 6, 0xffefb678);
    }
  }

  void lodge() {
    box(-57, 113, 114, 75, 0xffffd3ac);
    box(-62, 104, 124, 16, ivory);
    for (var i = 0; i < 11; i++) {
      box(-55 + i * 10.0, 109, 6, 6, teal, edge: 1);
    }
    door(18, 136, 52);
    window(-41, 137, 41, 30);
    for (var i = 0; i < 10; i++) {
      box(-60 + i * 12.0, 120, 12, 14, i.isEven ? red : ivory, r: 3, edge: 1);
    }
    box(-43, 177, 44, 11, wood);
  }

  void tower(int floors, int cols, int wall, int trim) {
    final w = cols * 32.0 + 14;
    final y = 159.0 - floors * 25;
    box(-w / 2 + 7, y - 12, 26, 15, trim);
    box(-w / 2, y, w, 188 - y, wall);
    box(-w / 2 - 4, y - 4, w + 8, 8, trim);
    if (floors == 5) {
      box(w / 2 - 14, y - 11, 23, 164, trim);
      window(w / 2 - 9, y, 12, 133);
    }
    for (var i = 0; i < floors; i++) {
      final top = y + 9 + i * 25;
      for (var j = 0; j < cols; j++) {
        final x = -w / 2 + 12 + j * 32;
        window(x, top, 20, 14, on: (i + 2 * j) % 3 != 1);
      }
      if (cols != 4) box(-w / 2 - 3, top + 17, w + 6, 4, trim, edge: 1.4);
    }
    box(-w / 2, 160, w, 28, trim);
    door(-10, 161, 27);
    box(-20, 157, 40, 5, ivory);
    for (final x in [-30.0, 17.0]) {
      window(x, 166, 13, 13);
    }
  }

  void terrace(bool semi) {
    box(-64, 86, 128, 102, semi ? 0xfff6ddaf : 0xffffdfbb);
    box(-65, 129, 130, 59, ivory);
    roof(-71, 87, 142, 27, semi ? teal : red);
    if (semi) {
      box(-63, 84, 60, 46, 0xffe39b6c);
      gable(-33, 85, 66, 37, 0xffffcc7c);
      window(-51, 94, 36, 27);
    } else {
      window(-54, 97, 38, 23);
      box(-7, 90, 9, 36, 0xffcc8358);
    }
    window(12, 97, 40, 23);
    door(-22, 143, 45);
    window(15, 146, 32, 26);
    roof(-73, 136, 146, 11, semi ? teal : red);
    for (final x in [-63.0, 55.0]) {
      box(x, 141, 8, 47, ivory);
      box(x - 2, 174, 12, 14, 0xffbd795c);
    }
    box(-46, 184, 82, 5, 0xffd2b093);
  }

  void villa() {
    box(-74, 115, 148, 73, 0xfff9d6a5);
    roof(-82, 118, 164, 26, red);
    box(-54, 75, 99, 49, ivory);
    roof(-60, 75, 112, 28, red);
    window(-43, 84, 31, 23);
    window(5, 84, 29, 23);
    for (final x in [-62.0, 35.0]) {
      window(x, 135, 26, 32);
    }
    box(-30, 126, 60, 62, ivory);
    gable(0, 126, 72, 32, ivory);
    for (final x in [-29.0, 22.0]) {
      box(x, 127, 7, 61, ivory);
    }
    door(-10, 135, 51);
    box(-34, 184, 68, 5, ivory);
  }

  void cottage() {
    box(-61, 115, 122, 73, 0xffffdb8c);
    roof(-72, 116, 144, 36, red);
    gable(-23, 115, 76, 42, ivory);
    window(-48, 130, 23, 29);
    window(24, 130, 23, 29);
    door(-10, 140, 48);
    roof(-18, 139, 36, 9, red);
    box(-60, 177, 35, 11, teal);
    box(25, 177, 35, 11, teal);
  }

  void parkedCar(String car) {
    final mpv = car == 'family_mpv';
    final sedan = car.contains('sedan') || car == 'hybrid_car';
    final color = switch (car) {
      'used_compact_car' => 0xfffbb33f,
      'used_sedan' => 0xffa7c4db,
      'compact' => 0xfff96858,
      'sedan' => 0xff488ad6,
      'family_mpv' => ivory,
      'hybrid_car' => 0xff47c3a7,
      'ev' => 0xffab93ea,
      _ => ivory,
    };
    c.save();
    c.translate(26, 207);
    c.scale(mpv || sedan ? 1.12 : .94, mpv ? 1.21 : 1);
    oval(0, 3, 50, 5, 0xff384758);
    final back = sedan ? 20.0 : 32.0;
    paint(
        Path()
          ..moveTo(-43, -4)
          ..lineTo(-42, -15)
          ..quadraticBezierTo(-40, -20, -26, -21)
          ..lineTo(-13, -34)
          ..quadraticBezierTo(-9, -39, back - 5, -36)
          ..quadraticBezierTo(back, -36, back + 7, -21)
          ..lineTo(41, -18)
          ..quadraticBezierTo(45, -13, 42, -4)
          ..close(),
        color,
        2.6);
    paint(
        Path()
          ..moveTo(-20, -21)
          ..lineTo(-10, -32)
          ..lineTo(back - 4, -32)
          ..lineTo(back + 2, -21)
          ..close(),
        0xff366480);
    line(-9, -24, -4, -30, 0xff89c6dd, 3);
    line(5, -33, 5, -21, ink, 3);
    line(5, -20, 5, -5, ink, 1);
    line(-3, -17, 1, -17);
    box(-43, -15, 10, 6, 0xffffdf83, r: 3, edge: 1);
    box(36, -17, 7, 6, red, r: 2, edge: 1);
    for (final x in [-26.0, 26.0]) {
      oval(x, -4, 9, 9, ink);
      oval(x, -4, 5, 5, ivory);
      oval(x, -4, 2, 2, ink);
    }
    c.restore();
  }
}
