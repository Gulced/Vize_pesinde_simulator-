import 'dart:math';

import 'package:flutter/material.dart';

import 'theme.dart';

/// Hand-inked portrait. Every option is available to every character.
const lookOptions = {
  'skin': 6,
  'hair': 8,
  'hairColor': 6,
  'facial': 3,
  'eyes': 4,
  'glasses': 3,
  'outfit': 9,
  'build': 3,
};

enum Mood { calm, happy, worried, tired, surprised, thinking }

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
  final Map<String, int> look;
  final Mood mood;
  final double size;
  final String? label;

  /// Without the round backdrop, for standing inside a scene.
  final bool bare, blink;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    image: true,
    child: bare
        ? _drawing
        : Container(
            decoration: const BoxDecoration(shape: BoxShape.circle),
            foregroundDecoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: gold, width: 2),
            ),
            child: ClipOval(child: _drawing),
          ),
  );

  Widget get _drawing => ShaderMask(
    blendMode: BlendMode.srcATop,
    shaderCallback: (bounds) => const LinearGradient(
      begin: Alignment(-1, -.8),
      end: Alignment(1, .6),
      colors: [Color(0x38ffc98a), Color(0x00000000), Color(0x80101c44)],
      stops: [0, .45, 1],
    ).createShader(bounds),
    child: CustomPaint(
      size: Size.square(size),
      painter: _PortraitPainter(Map.of(look), mood, bare, blink),
    ),
  );
}

class _PortraitPainter extends CustomPainter {
  _PortraitPainter(this.look, this.mood, this.bare, this.blink);
  final Map<String, int> look;
  final Mood mood;
  final bool bare, blink;

  // Muted, slightly greyed tones, like gouache on card.
  static const skins = [
    Color(0xffefd9c8),
    Color(0xffdfc0a8),
    Color(0xffcaa083),
    Color(0xffab8064),
    Color(0xff86614c),
    Color(0xff62473a),
  ];
  static const hairColors = [
    Color(0xff2a2825),
    Color(0xff4a3b31),
    Color(0xff755742),
    Color(0xffb99a69),
    Color(0xff94503a),
    Color(0xffb4b2ac),
  ];
  static const eyeColors = [
    Color(0xff33241a),
    Color(0xff5a4a2c),
    Color(0xff47634f),
    Color(0xff46607a),
  ];
  static const outfits = [
    Color(0xff5f8a80),
    Color(0xffa96a62),
    Color(0xff66759a),
    Color(0xffc3a067),
    Color(0xff6f716f),
    Color(0xffd9822b),
    Color(0xff3d4a5c),
    Color(0xff4f6d9a),
    Color(0xff8a5a83),
  ];
  static const backdrops = [
    artButter,
    artMint,
    artPeach,
    artSky,
    artLilac,
    artSky,
    artButter,
    artPeach,
    artMint,
  ];
  static const lips = [
    Color(0xffc4736a),
    Color(0xffb86a61),
    Color(0xffa75d54),
    Color(0xff8f4c45),
    Color(0xff74403c),
    Color(0xff57302e),
  ];
  static const shoulders = [.78, 1.0, 1.24];

  int _pick(String key) =>
      (look[key] ?? (key == 'build' ? 1 : 0)) % lookOptions[key]!;

  /// The head leans a little with the feeling.
  double get _lean => switch (mood) {
    Mood.happy => .05,
    Mood.tired => .11,
    Mood.thinking => -.06,
    Mood.worried => -.04,
    _ => 0,
  };

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 100);
    final skin = skins[_pick('skin')];
    final shade = Color.lerp(skin, const Color(0xff5a3a30), .22)!;
    final hair = hairColors[_pick('hairColor')];
    final sheen = Color.lerp(hair, Colors.white, .22)!;
    final style = _pick('hair');
    final outfit = _pick('outfit');
    final cloth = outfits[outfit];

    final pen = Paint()
      ..color = const Color(0x4d24140e)
      ..style = PaintingStyle.stroke
      ..strokeWidth = .4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    void shape(Path path, Color color, {bool outline = true}) {
      // Lit from the upper left.
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..shader = sheenOn(path.getBounds(), color),
      );
      if (outline) canvas.drawPath(path, pen);
    }

    void stroke(Path path, {double width = 1.05, Color color = line}) =>
        canvas.drawPath(
          path,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = width
            ..strokeCap = StrokeCap.round,
        );

    void soft(Path path, Color color, double blur) => canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur),
    );
    Path oval(double x, double y, double width, double height) => Path()
      ..addOval(
        Rect.fromCenter(center: Offset(x, y), width: width, height: height),
      );

    if (!bare) {
      const whole = Rect.fromLTWH(0, 0, 100, 100);
      canvas.drawRect(
        whole,
        Paint()
          ..shader = RadialGradient(
            center: const Alignment(-.35, -.5),
            radius: .95,
            colors: [
              Color.lerp(backdrops[outfit], const Color(0xff1a2238), .35)!,
              Color.lerp(backdrops[outfit], const Color(0xff0d121c), .82)!,
            ],
          ).createShader(whole),
      );
    }

    void lean() {
      canvas
        ..save()
        ..translate(50, 68)
        ..rotate(_lean)
        ..translate(-50, -68);
    }

    final width = shoulders[_pick('build')];

    // Hair that falls behind the head and shoulders.
    lean();
    if (style == 2) {
      shape(
        Path()
          ..moveTo(27, 36)
          ..cubicTo(22, 55, 17, 72, 22, 86)
          ..cubicTo(34, 92, 66, 92, 79, 85)
          ..cubicTo(84, 70, 76, 52, 73, 34)
          ..close(),
        hair,
      );
    }
    if (style == 1) {
      shape(
        Path()
          ..moveTo(28, 35)
          ..cubicTo(21, 48, 22, 62, 27, 69)
          ..lineTo(73, 69)
          ..cubicTo(79, 60, 78, 46, 72, 34)
          ..close(),
        hair,
      );
    }
    if (style == 4) {
      shape(Path()..addOval(const Rect.fromLTRB(39, 7, 61, 27)), hair);
    }
    if (style == 7) {
      // Headscarf drape.
      shape(
        Path()
          ..moveTo(50, 13)
          ..cubicTo(20, 14, 24, 46, 24, 62)
          ..cubicTo(22, 76, 17, 82, 16, 90)
          ..lineTo(84, 90)
          ..cubicTo(82, 80, 76, 74, 76, 60)
          ..cubicTo(76, 40, 79, 14, 50, 13)
          ..close(),
        cloth,
      );
    }

    canvas.restore();

    // Neck, then the clothes over it.
    shape(
      Path()
        ..moveTo(42, 60)
        ..lineTo(41.5, 80)
        ..quadraticBezierTo(50, 86, 58.5, 80)
        ..lineTo(58, 60)
        ..close(),
      shade,
    );
    soft(oval(51, 68, 19, 11), const Color(0x66200c08), 2.4);
    canvas
      ..save()
      ..translate(50, 0)
      ..scale(width, 1)
      ..translate(-50, 0);
    final body = Path()
      ..moveTo(12, 101)
      ..cubicTo(13, 85, 24, 78, 41, 74)
      ..quadraticBezierTo(50, 84, 59, 74)
      ..cubicTo(76, 78, 87, 85, 88, 101)
      ..close();
    shape(body, cloth);
    canvas.save();
    canvas.clipPath(body);
    final print = Paint()
      ..color = const Color(0x55fffbee)
      ..strokeWidth = 1.1;
    switch (outfit) {
      case 0: // Checked shirt.
        for (var x = 16.0; x < 90; x += 7) {
          canvas.drawLine(Offset(x, 70), Offset(x - 1, 101), print);
        }
        for (var y = 80.0; y < 101; y += 6) {
          canvas.drawLine(Offset(10, y), Offset(90, y + .5), print);
        }
      case 1: // Stripes.
        for (var y = 80.0; y < 101; y += 4.5) {
          canvas.drawLine(Offset(10, y + 1), Offset(90, y), print);
        }
      case 6: // Ribbed knit.
        for (var x = 16.0; x < 88; x += 4) {
          canvas.drawLine(Offset(x, 80), Offset(x, 101), print);
        }
      case 3: // Dotted knit.
        for (var y = 82.0; y < 101; y += 5) {
          for (var x = 16.0 + (y % 10); x < 88; x += 7) {
            canvas.drawCircle(Offset(x, y), .9, print);
          }
        }
    }
    canvas.restore();
    switch (outfit) {
      case 0 || 3: // Pointed collar and buttons.
        for (final side in [-1.0, 1.0]) {
          shape(
            Path()
              ..moveTo(50 + side * 9, 74)
              ..lineTo(50, 82)
              ..lineTo(50 + side * 7, 88)
              ..lineTo(50 + side * 13, 76)
              ..close(),
            const Color(0xfff7f2e4),
          );
        }
        for (final y in [89.0, 96.0]) {
          canvas.drawCircle(Offset(50, y), 1.2, Paint()..color = line);
        }
      case 2 || 4: // Jacket lapels over a shirt.
        shape(
          Path()
            ..moveTo(41, 74)
            ..lineTo(50, 98)
            ..lineTo(59, 74)
            ..quadraticBezierTo(50, 84, 41, 74)
            ..close(),
          const Color(0xfff7f2e4),
        );
        stroke(
          Path()
            ..moveTo(41, 74)
            ..lineTo(36, 82)
            ..lineTo(41, 84)
            ..lineTo(50, 100)
            ..lineTo(59, 84)
            ..lineTo(64, 82)
            ..lineTo(59, 74),
        );
      case 5: // Hoodie: hood, drawstrings and a pocket.
        stroke(
          Path()
            ..moveTo(33, 76)
            ..cubicTo(34, 90, 46, 90, 50, 83)
            ..cubicTo(54, 90, 66, 90, 67, 76),
          width: 1.3,
        );
        for (final x in [45.0, 55.0]) {
          stroke(
            Path()
              ..moveTo(x, 84)
              ..lineTo(x + (x - 50) * .1, 93),
            color: const Color(0xfff7f2e4),
            width: 1.4,
          );
        }
        stroke(
          Path()
            ..moveTo(32, 101)
            ..lineTo(36, 95)
            ..lineTo(64, 95)
            ..lineTo(68, 101),
        );
      case 6: // Turtleneck.
        shape(
          Path()
            ..moveTo(40, 68)
            ..quadraticBezierTo(50, 73, 60, 68)
            ..lineTo(61, 77)
            ..quadraticBezierTo(50, 84, 39, 77)
            ..close(),
          cloth,
        );
        for (var x = 43.0; x <= 57; x += 3.5) {
          stroke(
            Path()
              ..moveTo(x, 71)
              ..lineTo(x, 79),
            width: .6,
          );
        }
      case 7: // Dungarees over a light tee.
        const tee = Color(0xfff7f2e4);
        shape(
          Path()
            ..moveTo(33, 77)
            ..quadraticBezierTo(50, 72, 67, 77)
            ..lineTo(64, 90)
            ..lineTo(36, 90)
            ..close(),
          tee,
          outline: false,
        );
        stroke(
          Path()
            ..moveTo(40, 75)
            ..quadraticBezierTo(50, 84, 60, 75),
        );
        for (final x in [37.0, 63.0]) {
          shape(
            Path()
              ..moveTo(x - 3.5, 77)
              ..lineTo(x + 3.5, 77)
              ..lineTo(x + 3, 90)
              ..lineTo(x - 3, 90)
              ..close(),
            cloth,
          );
          canvas.drawCircle(Offset(x, 88), 1.8, Paint()..color = artButter);
        }
        shape(Path()..addRect(const Rect.fromLTRB(34, 89, 66, 101)), cloth);
      case 8: // Shirt, tie and open jacket.
        shape(
          Path()
            ..moveTo(40, 74)
            ..lineTo(50, 101)
            ..lineTo(60, 74)
            ..quadraticBezierTo(50, 84, 40, 74)
            ..close(),
          const Color(0xfff7f2e4),
        );
        shape(
          Path()
            ..moveTo(48, 80)
            ..lineTo(52, 80)
            ..lineTo(54, 94)
            ..lineTo(50, 99)
            ..lineTo(46, 94)
            ..close(),
          artCoral,
        );
        stroke(
          Path()
            ..moveTo(40, 74)
            ..lineTo(35, 84)
            ..lineTo(50, 101)
            ..lineTo(65, 84)
            ..lineTo(60, 74),
        );
      default: // Crew neck.
        stroke(
          Path()
            ..moveTo(39, 75.5)
            ..quadraticBezierTo(50, 88, 61, 75.5),
        );
    }

    canvas.restore(); // Body width.

    lean();
    // Ears, then a face that is not quite symmetrical.
    if (style != 7) {
      for (final x in [29.5, 70.5]) {
        shape(
          Path()..addOval(
            Rect.fromCenter(center: Offset(x, 48), width: 8, height: 11),
          ),
          skin,
        );
        stroke(
          Path()..addArc(
            Rect.fromCenter(center: Offset(x, 48), width: 3.5, height: 5),
            1,
            4,
          ),
          width: .7,
        );
      }
    }
    final face = Path()
      ..moveTo(50, 19)
      ..cubicTo(63, 19, 71.5, 28, 71, 43)
      ..cubicTo(70.5, 56, 64, 68.5, 51, 70)
      ..cubicTo(37, 70.5, 29.5, 57, 29.2, 43.5)
      ..cubicTo(29, 29, 37, 19, 50, 19)
      ..close();
    shape(face, skin);
    canvas.save();
    canvas.clipPath(face);
    // Key light on brow and cheek, shadow turning away to the right.
    soft(oval(42, 32, 24, 15), const Color(0x40fff1de), 5);
    soft(oval(39, 53, 11, 9), const Color(0x26fff1de), 3);
    soft(
      Path()
        ..moveTo(68, 22)
        ..cubicTo(60, 40, 72, 58, 52, 72)
        ..lineTo(82, 74)
        ..lineTo(82, 18)
        ..close(),
      shade.withValues(alpha: .7),
      3,
    );
    soft(oval(50, 68, 26, 7), shade.withValues(alpha: .35), 2.5);
    // Eye sockets, the side of the nose and a little warmth in the cheeks.
    for (final x in [40.0, 60.0]) {
      soft(oval(x, 44, 13, 7), shade.withValues(alpha: .35), 2);
    }
    soft(oval(54, 51, 4, 12), shade.withValues(alpha: .55), 1.4);
    soft(oval(49.5, 52.5, 2.6, 7), const Color(0x40fff1de), 1);
    for (final x in [37.0, 63.0]) {
      soft(oval(x, 55.5, 9, 6), const Color(0x2ec4453a), 2.5);
    }
    // A warm rim along the shadow edge.
    canvas.drawPath(
      Path()
        ..moveTo(68, 30)
        ..cubicTo(73, 44, 69, 62, 55, 69.5),
      Paint()
        ..color = const Color(0x8cffbd85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, .9),
    );
    canvas.restore();

    // Facial hair sits under the features.
    final facial = _pick('facial');
    if (facial == 2) {
      shape(
        Path()
          ..moveTo(30.5, 49)
          ..cubicTo(31, 68, 42, 75, 50.5, 75)
          ..cubicTo(61, 75, 69, 67, 69.8, 49)
          ..cubicTo(64, 61, 60, 58, 50, 58.5)
          ..cubicTo(40, 58, 36, 61, 30.5, 49)
          ..close(),
        hair,
      );
    }

    // Eyes and brows. Brows lift in the middle when worried.
    final raise = switch (mood) {
      Mood.worried => 2.6,
      Mood.surprised => 1.2,
      _ => 0.0,
    };
    final lift = mood == Mood.surprised ? 2.4 : 0.0;
    // Thinking looks up and aside.
    final gaze = mood == Mood.thinking ? const Offset(1.4, -1) : Offset.zero;
    for (final (x, dir) in [(40.0, 1.0), (60.0, -1.0)]) {
      shape(
        Path()
          ..moveTo(x - 6 * dir, 40.5 - lift)
          ..quadraticBezierTo(
            x,
            36.6 - raise / 2 - lift,
            x + 5.4 * dir,
            39.6 - raise - lift - (mood == Mood.thinking && dir < 0 ? 2.5 : 0),
          )
          ..quadraticBezierTo(
            x,
            39.2 - raise / 2 - lift,
            x - 6 * dir,
            40.5 - lift,
          )
          ..close(),
        Color.lerp(hair, line, .35)!,
      );
      if (mood == Mood.happy && !blink) {
        // Smiling eyes.
        stroke(
          Path()
            ..moveTo(x - 4.4, 47)
            ..quadraticBezierTo(x, 42, x + 4.4, 47),
          width: 1.4,
        );
      } else if (mood == Mood.tired || blink) {
        stroke(
          Path()
            ..moveTo(x - 4, 46)
            ..quadraticBezierTo(x, 48.4, x + 4, 46),
          width: 1.2,
        );
      } else {
        final eye = Path()
          ..moveTo(x - 4.6, 46.4)
          ..quadraticBezierTo(x, 42, x + 4.6, 46.2)
          ..quadraticBezierTo(x, 49.4, x - 4.6, 46.4)
          ..close();
        shape(eye, const Color(0xfffbf8ef), outline: false);
        canvas.save();
        canvas.clipPath(eye);
        final iris = eyeColors[_pick('eyes')];
        final at = Offset(x, 46) + gaze;
        canvas.drawCircle(
          at,
          2.6,
          Paint()
            ..shader = RadialGradient(
              center: const Alignment(0, .5),
              colors: [
                Color.lerp(iris, Colors.white, .35)!,
                iris,
                Color.lerp(iris, Colors.black, .55)!,
              ],
              stops: const [0, .6, 1],
            ).createShader(Rect.fromCircle(center: at, radius: 2.6)),
        );
        // The lid's shadow across the top of the eye.
        soft(oval(x, 42.6, 11, 3.4), const Color(0x66301810), .8);
        canvas.drawCircle(Offset(x, 46) + gaze, 1.1, Paint()..color = line);
        canvas.drawCircle(
          Offset(x - .9, 45) + gaze,
          .6,
          Paint()..color = Colors.white,
        );
        canvas.restore();
        stroke(
          Path()
            ..moveTo(x - 4.9, 46.5)
            ..quadraticBezierTo(x, 41.6, x + 4.9, 46.1),
          width: 1.3,
        );
        stroke(
          Path()
            ..moveTo(x - 4.4, 43.4)
            ..quadraticBezierTo(x, 40.2, x + 4.4, 43.2),
          width: .5,
          color: shade,
        );
      }
    }
    stroke(
      Path()
        ..moveTo(51.5, 44)
        ..quadraticBezierTo(51, 51, 53.5, 55)
        ..quadraticBezierTo(52, 57.6, 47.5, 56.4),
      width: .7,
      color: Color.lerp(shade, line, .45)!,
    );
    soft(oval(50.6, 57.6, 7, 2), shade.withValues(alpha: .6), .8);

    // Mouth: an inked line with a soft lower lip.
    final mouth = Path()..moveTo(43.5, 62.5);
    switch (mood) {
      case Mood.happy:
        mouth.quadraticBezierTo(50, 68.5, 56.5, 62);
      case Mood.surprised:
        break;
      case Mood.thinking:
        mouth.quadraticBezierTo(51, 62, 55, 60.8);
      case Mood.worried:
        mouth.quadraticBezierTo(50, 59.5, 56.5, 63);
      case Mood.tired:
        mouth.quadraticBezierTo(50, 62.6, 56.5, 63);
      case Mood.calm:
        mouth.quadraticBezierTo(50, 65, 56.5, 62.3);
    }
    if (mood == Mood.surprised) {
      shape(
        Path()..addOval(const Rect.fromLTRB(46.5, 60, 53.5, 68)),
        const Color(0xff6b2f2c),
      );
    } else {
      final lip = lips[_pick('skin')];
      if (mood != Mood.happy) {
        canvas
          ..drawPath(
            Path()
              ..moveTo(44.5, 62.6)
              ..quadraticBezierTo(47.5, 60.6, 50, 61.8)
              ..quadraticBezierTo(52.5, 60.6, 55.5, 62.4)
              ..quadraticBezierTo(50, 63.6, 44.5, 62.6)
              ..close(),
            Paint()..color = Color.lerp(lip, line, .18)!,
          )
          ..drawPath(
            Path()
              ..moveTo(44.8, 62.9)
              ..quadraticBezierTo(50, 64, 55.2, 62.7)
              ..quadraticBezierTo(50, 68.4, 44.8, 62.9)
              ..close(),
            Paint()..color = lip,
          );
        soft(oval(48.8, 65, 4.5, 1.4), const Color(0x55ffe4d8), .5);
      }
      stroke(mouth, width: .9, color: const Color(0xff4a211d));
    }
    if (mood == Mood.happy) {
      // Teeth in the open smile.
      shape(
        Path()
          ..moveTo(43.5, 62.5)
          ..quadraticBezierTo(50, 68.5, 56.5, 62)
          ..quadraticBezierTo(50, 63.6, 43.5, 62.5)
          ..close(),
        const Color(0xfffbf8ef),
      );
    }
    if (mood == Mood.worried) {
      // A bead of sweat at the temple.
      shape(
        Path()
          ..moveTo(68, 33)
          ..quadraticBezierTo(72.5, 40, 68, 41)
          ..quadraticBezierTo(63.5, 40, 68, 33)
          ..close(),
        artSky,
      );
    }
    soft(oval(50, 68, 8, 2), shade.withValues(alpha: .55), .9);
    if (facial == 1) {
      shape(
        Path()
          ..moveTo(50, 57.8)
          ..cubicTo(45, 55.6, 41, 59, 38.5, 63)
          ..cubicTo(43, 61.6, 47, 62.6, 50, 60.6)
          ..cubicTo(53, 62.6, 57, 61.6, 61.5, 63)
          ..cubicTo(59, 59, 55, 55.6, 50, 57.8)
          ..close(),
        hair,
      );
    }

    // Hair in front.
    final cap = Path()
      ..moveTo(29, 45)
      ..cubicTo(24, 20, 35, 13, 51, 14)
      ..cubicTo(68, 13, 77, 24, 71, 45)
      ..cubicTo(68, 34, 66, 30, 61, 27)
      ..cubicTo(52, 36, 39, 33, 33, 36)
      ..cubicTo(31, 38, 30, 41, 29, 45)
      ..close();
    void strands(List<List<double>> curves) {
      for (final c in curves) {
        stroke(
          Path()
            ..moveTo(c[0], c[1])
            ..quadraticBezierTo(c[2], c[3], c[4], c[5]),
          width: .8,
          color: sheen,
        );
      }
    }

    switch (style) {
      case 0 || 1 || 2 || 4:
        shape(cap, hair);
        strands([
          [37, 22, 46, 17, 58, 19],
          [34, 28, 40, 21, 50, 21],
          [56, 22, 66, 24, 68, 34],
        ]);
      case 3: // Curls.
        final random = Random(4);
        for (var i = 0; i <= 14; i++) {
          final angle = pi * .98 + i * pi * 1.04 / 14;
          final at = Offset(
            50 + 21 * cos(angle),
            40 + 21 * sin(angle) + random.nextDouble() * 2,
          );
          final curl = Path()
            ..addOval(Rect.fromCircle(center: at, radius: 7.2));
          shape(curl, hair);
          stroke(
            Path()..addArc(Rect.fromCircle(center: at, radius: 3.6), 2.2, 3),
            width: .8,
            color: sheen,
          );
        }
      case 5: // Cropped.
        shape(
          Path()
            ..moveTo(30, 40)
            ..cubicTo(27, 12, 73, 12, 70, 40)
            ..cubicTo(64, 24, 36, 24, 30, 40)
            ..close(),
          hair.withValues(alpha: .7),
        );
      case 6: // Two braids.
        shape(cap, hair);
        for (final (x, dir) in [(30.0, -1.0), (70.0, 1.0)]) {
          for (var i = 0; i < 7; i++) {
            shape(
              Path()..addOval(
                Rect.fromCenter(
                  center: Offset(
                    x + dir * (i.isEven ? 1.4 : -.4) + dir * i * .5,
                    45 + i * 6.2,
                  ),
                  width: 8.6 - i * .4,
                  height: 8,
                ),
              ),
              hair,
            );
          }
        }
      case 7: // Scarf around the face.
        shape(
          Path()
            ..moveTo(28.5, 50)
            ..cubicTo(22, 8, 78, 8, 71.5, 50)
            ..cubicTo(69, 30, 61, 26.5, 50, 26.5)
            ..cubicTo(39, 26.5, 31, 30, 28.5, 50)
            ..close(),
          cloth,
        );
        stroke(
          Path()
            ..moveTo(32, 33)
            ..quadraticBezierTo(48, 17, 66, 30),
          width: .8,
        );
    }

    if (style != 5 && style != 7) {
      canvas
        ..save()
        ..clipPath(cap);
      soft(
        Path()
          ..moveTo(31, 29)
          ..quadraticBezierTo(46, 14, 66, 22)
          ..quadraticBezierTo(48, 21, 31, 29)
          ..close(),
        sheen.withValues(alpha: .8),
        1.6,
      );
      canvas.restore();
    }

    final glasses = _pick('glasses');
    if (glasses > 0) {
      for (final x in [40.0, 60.0]) {
        final lens = Rect.fromCenter(
          center: Offset(x, 46.4),
          width: 15,
          height: glasses == 1 ? 13 : 10.5,
        );
        final rim = Paint()
          ..color = line
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.4;
        glasses == 1
            ? canvas.drawOval(lens, rim)
            : canvas.drawRRect(
                RRect.fromRectAndRadius(lens, const Radius.circular(3)),
                rim,
              );
      }
      stroke(
        Path()
          ..moveTo(47.5, 45)
          ..quadraticBezierTo(50, 43, 52.5, 45),
        width: 1.3,
      );
    }
    canvas.restore(); // Head lean.
    _hands(canvas, skin, cloth, width, pen);
  }

  /// Arms come up into the picture to carry the feeling.
  void _hands(Canvas canvas, Color skin, Color cloth, double width, Paint pen) {
    void arm(Offset elbow, Offset wrist) {
      for (final (thick, color) in [(12.4, line), (10.2, cloth)]) {
        canvas.drawLine(
          elbow,
          wrist,
          Paint()
            ..color = color
            ..strokeWidth = thick
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    void palm(Offset at, {double turn = 0, bool fingers = true}) {
      canvas
        ..save()
        ..translate(at.dx, at.dy)
        ..rotate(turn);
      final hand = Path()
        ..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: Offset.zero, width: 10, height: 12),
            const Radius.circular(5),
          ),
        );
      canvas
        ..drawPath(hand, Paint()..color = skin)
        ..drawPath(hand, pen);
      if (fingers) {
        for (final x in [-1.8, 1.8]) {
          canvas.drawLine(Offset(x, -5.6), Offset(x, -1.5), pen);
        }
      }
      canvas.restore();
    }

    final side = 33 * width;
    switch (mood) {
      case Mood.calm:
        break;
      case Mood.happy: // A wave.
        arm(Offset(50 + side, 94), Offset(50 + side + 3, 70));
        palm(Offset(50 + side + 4, 62), turn: .35);
      case Mood.surprised: // Both palms up.
        for (final dir in [-1.0, 1.0]) {
          arm(Offset(50 + dir * side, 98), Offset(50 + dir * 30, 80));
          palm(Offset(50 + dir * 30, 73), turn: dir * .25);
        }
      case Mood.thinking: // A hand on the chin.
        arm(Offset(50 + side - 2, 98), const Offset(60, 80));
        palm(const Offset(55, 72.5), turn: -.9, fingers: false);
      case Mood.tired: // The cheek rests on a hand.
        arm(Offset(50 + side, 100), const Offset(75, 72));
        palm(const Offset(70, 63), turn: -.45);
      case Mood.worried: // Fingers at the lips.
        arm(Offset(50 - side + 2, 99), const Offset(41, 80));
        palm(const Offset(45, 72), turn: .7);
    }
  }

  @override
  bool shouldRepaint(_PortraitPainter old) =>
      old.mood != mood ||
      old.blink != blink ||
      old.bare != bare ||
      old.look.toString() != look.toString();
}

/// Light falling from the upper left across one shape.
Shader sheenOn(Rect bounds, Color color) => LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [
    Color.lerp(color, Colors.white, .2)!,
    color,
    Color.lerp(color, const Color(0xff2a1408), .24)!,
  ],
  stops: const [0, .45, 1],
).createShader(bounds);
