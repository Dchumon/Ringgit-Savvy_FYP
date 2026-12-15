part of 'mood_portrait.dart';

/// Landmarks use the original 512 px portrait coordinates. Eyes are positioned
/// separately to keep the lids inside the frames of glasses and clear of hair.
class _Face {
  const _Face(this.left, this.right, this.mouth, this.angle, this.skin,
      {this.eyeWidth = 32, this.eyeHeight = 15});
  final Offset left, right, mouth;
  final double angle, eyeWidth, eyeHeight;
  final Color skin;

  static const byId = <String, _Face>{
    'malay_male': _Face(Offset(241, 202), Offset(340, 210), Offset(284, 281),
        .09, Color(0xffe89d6c)),
    'malay_female': _Face(Offset(249, 201), Offset(353, 218), Offset(294, 287),
        .18, Color(0xfffbb794),
        eyeWidth: 35, eyeHeight: 20),
    'chinese_male': _Face(Offset(227, 210), Offset(327, 216), Offset(272, 290),
        .08, Color(0xfffcb58e),
        eyeWidth: 28, eyeHeight: 13),
    'chinese_female': _Face(Offset(230, 219), Offset(339, 213),
        Offset(292, 293), -.05, Color(0xffffb998),
        eyeWidth: 36, eyeHeight: 21),
    'indian_male': _Face(Offset(228, 182), Offset(327, 196), Offset(267, 265),
        .15, Color(0xffd78351)),
    'indian_female': _Face(Offset(248, 204), Offset(351, 186), Offset(314, 269),
        -.17, Color(0xffe19362),
        eyeWidth: 37, eyeHeight: 21),
    'indigenous_male': _Face(Offset(261, 192), Offset(359, 207),
        Offset(306, 271), .15, Color(0xffe9a16e)),
    'indigenous_female': _Face(Offset(247, 208), Offset(355, 209),
        Offset(305, 291), 0, Color(0xfff3a77b),
        eyeWidth: 37, eyeHeight: 22),
  };
}

class _Expression extends CustomPainter {
  const _Expression(this.id, this.mood, {required this.blink});
  final String id;
  final AvatarMood mood;
  final bool blink;

  @override
  bool shouldRepaint(_Expression old) =>
      old.id != id || old.mood != mood || old.blink != blink;

  @override
  void paint(Canvas c, Size size) {
    final face = _Face.byId[id];
    if (face == null) return;
    c.save();
    c.scale(size.width / 512, size.height / 512);
    final ink = Paint()
      ..color = const Color(0xff49231f)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 7;
    final bright = switch (mood) {
      AvatarMood.cheerful ||
      AvatarMood.celebrating ||
      AvatarMood.excited ||
      AvatarMood.proud =>
        true,
      _ => false,
    };
    final tired = mood == AvatarMood.tired;
    final sad = mood == AvatarMood.disappointed || mood == AvatarMood.low;
    if (mood != AvatarMood.steady) {
      c.save();
      c.translate(face.mouth.dx, face.mouth.dy);
      c.rotate(face.angle);
      // Feather the edge of the skin-coloured underlay around the new lip line.
      _underlay(c, face.skin, 78, id == 'indian_male' ? 39 : 31);
      if (bright) {
        final open = switch (mood) {
          AvatarMood.celebrating => 50.0,
          AvatarMood.excited => 44.0,
          AvatarMood.proud => 17.0,
          _ => 32.0,
        };
        final lips = Path()
          ..moveTo(-44, -10)
          ..quadraticBezierTo(0, 1, 44, -10)
          ..cubicTo(22, open, -22, open, -44, -10)
          ..close();
        c.drawPath(lips, Paint()..color = const Color(0xff7d3434));
        c.save();
        c.clipPath(lips);
        c.drawOval(
            Rect.fromCenter(
                center: Offset(3, open * .77), width: 58, height: 26),
            Paint()..color = const Color(0xfff88c7f));
        c.drawOval(
            Rect.fromCenter(center: const Offset(0, -9), width: 85, height: 32),
            Paint()..color = const Color(0xfffff7e8));
        c.restore();
        c.drawPath(lips, ink..strokeWidth = 5);
      } else if (tired) {
        c.drawOval(const Rect.fromLTWH(-16, -7, 32, 20),
            Paint()..color = const Color(0xff713830));
      } else {
        final bend = sad ? -25.0 : -12.0;
        c.drawPath(
            Path()
              ..moveTo(-36, 10)
              ..quadraticBezierTo(0, bend, 36, 10),
            ink..strokeWidth = 8);
      }
      c.restore();
    }

    for (final eye in [face.left, face.right]) {
      c.save();
      c.translate(eye.dx, eye.dy);
      c.rotate(face.angle);
      final w = face.eyeWidth;
      if (blink ||
          tired ||
          mood == AvatarMood.celebrating ||
          mood == AvatarMood.disappointed) {
        _underlay(c, face.skin, w * 1.39, face.eyeHeight * 1.57);
        final arc = bright ? -27.0 : 18.0;
        c.drawPath(
            Path()
              ..moveTo(-w, 0)
              ..quadraticBezierTo(0, arc, w, 0),
            ink..strokeWidth = 9);
      }
      if (tired || sad || mood == AvatarMood.worried) {
        final y = face.eyeHeight + 9;
        c.drawPath(
            Path()
              ..moveTo(-14, y)
              ..quadraticBezierTo(0, y + 6, 14, y),
            Paint()
              ..color = const Color(0x99763239)
              ..strokeWidth = 5
              ..style = PaintingStyle.stroke
              ..strokeCap = StrokeCap.round);
      } else if (bright) {
        c.drawOval(
            Rect.fromCenter(center: const Offset(0, 33), width: 49, height: 18),
            Paint()..color = const Color(0x55ee5755));
      }
      c.restore();
    }
    if (mood == AvatarMood.worried) {
      c.translate(face.left.dx - 48, face.left.dy + 20);
      final drop = Path()
        ..moveTo(0, -26)
        ..quadraticBezierTo(-31, 16, 0, 18)
        ..quadraticBezierTo(29, 16, 0, -26);
      c.drawPath(drop, Paint()..color = const Color(0xff65dcff));
      c.drawPath(
          drop,
          ink
            ..color = const Color(0xff225976)
            ..strokeWidth = 4);
      c.drawCircle(const Offset(-5, 5), 4, Paint()..color = Colors.white);
    }
    c.restore();
  }

  void _underlay(Canvas c, Color skin, double rx, double ry) {
    c.save();
    c.scale(rx, ry);
    final shader = RadialGradient(
            colors: [skin, skin, skin.withValues(alpha: 0)],
            stops: const [0, .68, 1])
        .createShader(const Rect.fromLTWH(-1, -1, 2, 2));
    c.drawCircle(Offset.zero, 1, Paint()..shader = shader);
    c.restore();
  }
}
