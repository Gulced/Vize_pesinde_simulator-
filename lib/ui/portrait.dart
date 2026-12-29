import 'dart:math';

import 'package:flutter/material.dart';

/// Layered vector portrait. Every option is available to every character.
const lookOptions = {
  'skin': 6,
  'hair': 6,
  'hairColor': 6,
  'eyes': 4,
  'glasses': 3,
  'outfit': 5,
};

enum Mood { calm, happy, worried, tired }

class Portrait extends StatelessWidget {
  const Portrait(
    this.look, {
    super.key,
    this.mood = Mood.calm,
    this.size = 120,
    this.label,
    this.bare = false,
    this.blink = false,
  });

  /// Without the round backdrop, for standing inside a scene.
  final bool bare, blink;
  final Map<String, int> look;
  final Mood mood;
  final double size;
  final String? label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    image: true,
    child: bare ? _drawing : ClipOval(child: _drawing),
  );

  Widget get _drawing => CustomPaint(
    size: Size.square(size),
    painter: _PortraitPainter(Map.of(look), mood, bare, blink),
  );
}

class _PortraitPainter extends CustomPainter {
  _PortraitPainter(this.look, this.mood, this.bare, this.blink);
  final Map<String, int> look;
  final Mood mood;
  final bool bare, blink;

  static const skins = [
    Color(0xfff6d3b8),
    Color(0xffeab896),
    Color(0xffd59a73),
    Color(0xffb37752),
    Color(0xff8a5638),
    Color(0xff5c3826),
  ];
  static const hairColors = [
    Color(0xff17120f),
    Color(0xff3b251a),
    Color(0xff6e4327),
    Color(0xffc99a54),
    Color(0xff9a3f28),
    Color(0xffb9bcc0),
  ];
  static const eyeColors = [
    Color(0xff3a2517),
    Color(0xff5d4a26),
    Color(0xff3f6b52),
    Color(0xff3d6285),
  ];
  static const outfits = [
    Color(0xff2f8c84),
    Color(0xffa8545a),
    Color(0xff4a5f8f),
    Color(0xffc08f45),
    Color(0xff4b5560),
  ];

  int _pick(String key) => (look[key] ?? 0) % lookOptions[key]!;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    final fill = Paint()..isAntiAlias = true;
    Paint color(Color c) => fill..color = c;
    final skin = skins[_pick('skin')];
    final hair = hairColors[_pick('hairColor')];
    final style = _pick('hair');

    if (!bare) {
      canvas.drawRect(
        const Rect.fromLTWH(0, 0, 100, 100),
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-0.4, -0.5),
            colors: [Color(0xff3a6670), Color(0xff14212f)],
          ).createShader(const Rect.fromLTWH(0, 0, 100, 100)),
      );
    }
    // Hair behind the head.
    if (style == 2) {
      canvas.drawRRect(
        RRect.fromLTRBR(21, 20, 79, 90, const Radius.circular(27)),
        color(hair),
      );
    }
    if (style == 1) {
      canvas.drawRRect(
        RRect.fromLTRBR(22, 21, 78, 70, const Radius.circular(22)),
        color(hair),
      );
    }
    if (style == 4) canvas.drawCircle(const Offset(50, 17), 11, color(hair));
    // Shoulders and neck.
    canvas.drawRRect(
      RRect.fromLTRBR(18, 76, 82, 120, const Radius.circular(22)),
      color(outfits[_pick('outfit')]),
    );
    canvas.drawRRect(
      RRect.fromLTRBR(42, 62, 58, 80, const Radius.circular(6)),
      color(Color.lerp(skin, Colors.black, 0.12)!),
    );
    // Ears and face.
    canvas.drawCircle(const Offset(29, 48), 5, color(skin));
    canvas.drawCircle(const Offset(71, 48), 5, color(skin));
    canvas.drawOval(const Rect.fromLTRB(29, 21, 71, 72), color(skin));
    // Hair in front.
    final cap = Path()
      ..moveTo(29, 45)
      ..cubicTo(24, 8, 76, 8, 71, 45)
      ..cubicTo(66, 27, 52, 34, 29, 45)
      ..close();
    switch (style) {
      case 0 || 1 || 2 || 4:
        canvas.drawPath(cap, color(hair));
      case 3:
        for (var a = 0; a <= 8; a++) {
          final angle = pi + a * pi / 8;
          canvas.drawCircle(
            Offset(50 + 22 * cos(angle), 42 + 21 * sin(angle)),
            9,
            color(hair),
          );
        }
      default:
        canvas.drawArc(
          const Rect.fromLTRB(31, 21, 69, 50),
          pi,
          pi,
          false,
          color(hair.withValues(alpha: 0.55)),
        );
    }

    final line = Paint()
      ..color = const Color(0xff2a1a14)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    // Brows tilt up in the middle when worried.
    final lift = mood == Mood.worried ? 3.0 : 0.0;
    canvas.drawLine(Offset(36, 41), Offset(45, 41 - lift), line);
    canvas.drawLine(Offset(55, 41 - lift), Offset(64, 41), line);
    for (final x in [41.0, 59.0]) {
      if (mood == Mood.tired || blink) {
        canvas.drawLine(Offset(x - 3, 47), Offset(x + 3, 47), line);
      } else {
        canvas.drawOval(
          Rect.fromCenter(center: Offset(x, 47), width: 7, height: 4.6),
          color(Colors.white),
        );
        canvas.drawCircle(Offset(x, 47), 2, color(eyeColors[_pick('eyes')]));
      }
    }
    canvas.drawLine(const Offset(50, 49), const Offset(48, 56), line);
    final mouth = Path()..moveTo(43, 63);
    switch (mood) {
      case Mood.happy:
        mouth.quadraticBezierTo(50, 71, 57, 63);
      case Mood.worried:
        mouth.quadraticBezierTo(50, 58, 57, 63);
      case Mood.tired:
        mouth.lineTo(57, 63);
      case Mood.calm:
        mouth.quadraticBezierTo(50, 66, 57, 63);
    }
    canvas.drawPath(mouth, line);

    final glasses = _pick('glasses');
    if (glasses > 0) {
      final frame = Paint()
        ..color = const Color(0xffd6ac62)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3;
      for (final x in [41.0, 59.0]) {
        final lens = Rect.fromCenter(
          center: Offset(x, 47),
          width: 13,
          height: 11,
        );
        glasses == 1
            ? canvas.drawOval(lens, frame)
            : canvas.drawRRect(
                RRect.fromRectAndRadius(lens, const Radius.circular(2)),
                frame,
              );
      }
      canvas.drawLine(const Offset(47.5, 46), const Offset(52.5, 46), frame);
    }
  }

  @override
  bool shouldRepaint(_PortraitPainter old) =>
      old.mood != mood ||
      old.blink != blink ||
      old.look.toString() != look.toString();
}
