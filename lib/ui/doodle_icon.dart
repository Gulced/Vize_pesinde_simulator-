import 'package:flutter/material.dart';

import 'theme.dart';

/// The game's own icons: an inked line over a spot colour printed a little
/// off register.
enum Doodle {
  sun,
  coin,
  bolt,
  heart,
  parasol,
  folder,
  calendar,
  briefcase,
  target,
  cup,
  house,
  people,
  person,
  chat,
  bulb,
  news,
  paper,
  tick,
  alert,
  plane,
  hourglass,
  trophy,
  again,
  help,
}

class DoodleIcon extends StatelessWidget {
  const DoodleIcon(
    this.kind, {
    super.key,
    this.size = 24,
    this.fill,
    this.color = ink,
  });
  final Doodle kind;
  final double size;
  final Color? fill;
  final Color color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size.square(size),
      painter: _DoodlePainter(kind, fill, color),
    ),
  );
}

class _DoodlePainter extends CustomPainter {
  const _DoodlePainter(this.kind, this.fill, this.color);
  final Doodle kind;
  final Color? fill;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final (shape, detail) = _paths(kind);
    final spot = fill;
    if (spot != null) {
      canvas.drawPath(
        shape.shift(const Offset(1.3, 1.2)),
        Paint()..color = spot,
      );
    }
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(shape, pen)
      ..drawPath(detail, pen);
  }

  static (Path, Path) _paths(Doodle kind) {
    final a = Path(), b = Path();
    Path line(Path p, List<double> v) {
      p.moveTo(v[0], v[1]);
      for (var i = 2; i < v.length; i += 2) {
        p.lineTo(v[i], v[i + 1]);
      }
      return p;
    }

    Path oval(Path p, double x, double y, double rx, [double? ry]) => p
      ..addOval(
        Rect.fromCenter(
          center: Offset(x, y),
          width: rx * 2,
          height: (ry ?? rx) * 2,
        ),
      );
    Path box(
      Path p,
      double l,
      double t,
      double r,
      double btm, [
      double c = 2,
    ]) => p..addRRect(RRect.fromLTRBR(l, t, r, btm, Radius.circular(c)));

    switch (kind) {
      case Doodle.sun:
        oval(a, 12, 12, 4.6);
        for (final v in const [
          [12.0, 2.0, 12.0, 4.5],
          [12.2, 19.5, 12.0, 22.0],
          [2.0, 12.2, 4.5, 12.0],
          [19.5, 12.0, 22.0, 11.8],
          [5.0, 5.0, 6.7, 6.8],
          [17.3, 17.2, 19.0, 19.1],
          [19.0, 5.0, 17.3, 6.7],
          [6.7, 17.3, 5.0, 19.0],
        ]) {
          line(b, v);
        }
      case Doodle.coin:
        oval(a, 12, 12, 9.4, 9.2);
        b
          ..moveTo(15, 8.5)
          ..cubicTo(8, 5.5, 7, 12, 12, 12)
          ..cubicTo(17.5, 12, 16, 18.5, 9, 15.8);
        line(b, [12, 5.5, 12, 18.5]);
      case Doodle.bolt:
        line(a, [13.5, 2, 5, 13.4, 11, 13.2, 9.6, 22, 19, 10, 12.8, 10.2]);
        a.close();
      case Doodle.heart:
        a
          ..moveTo(12, 20.5)
          ..cubicTo(1, 13, 3, 4, 8, 4)
          ..cubicTo(10.5, 4, 12, 6, 12, 8)
          ..cubicTo(12, 6, 13.8, 4, 16.3, 4.2)
          ..cubicTo(21.5, 4.6, 23, 13.4, 12, 20.5)
          ..close();
      case Doodle.parasol:
        a
          ..moveTo(3, 12)
          ..cubicTo(4, 1, 20, 1, 21, 12)
          ..quadraticBezierTo(18, 9.5, 15, 12)
          ..quadraticBezierTo(12, 9.5, 9, 12)
          ..quadraticBezierTo(6, 9.5, 3, 12)
          ..close();
        b
          ..moveTo(12, 11)
          ..lineTo(12, 19.5)
          ..quadraticBezierTo(12, 22.5, 9, 21.2);
      case Doodle.folder:
        line(a, [3, 6, 9.2, 5.8, 11.5, 8.4, 21, 8.2, 20.6, 19, 3.2, 19.3]);
        a.close();
        line(b, [3.4, 11.4, 20.8, 11.2]);
      case Doodle.calendar:
        box(a, 3.5, 5, 20.5, 20.5);
        line(b, [3.7, 10, 20.4, 9.8]);
        line(b, [8, 2.8, 8.2, 7]);
        line(b, [16, 2.8, 15.8, 7]);
        line(b, [8, 15, 10.8, 17.3, 16, 12.8]);
      case Doodle.briefcase:
        box(a, 2.5, 8, 21.5, 20, 2.5);
        line(b, [8.5, 7.8, 8.8, 4.5, 15.2, 4.4, 15.5, 7.8]);
        line(b, [2.8, 13, 21.3, 12.8]);
        line(b, [12, 11.5, 12, 14.8]);
      case Doodle.target:
        oval(a, 11, 13, 8.4);
        oval(b, 11, 13, 3.8, 3.6);
        line(b, [11, 13, 21, 3]);
        line(b, [17, 3, 21, 3, 21, 7]);
      case Doodle.cup:
        line(a, [4, 9, 17, 9, 15.8, 18, 13, 20.5, 8, 20.4, 5.2, 18]);
        a.close();
        b
          ..moveTo(17, 11)
          ..cubicTo(22.5, 10.5, 21.5, 17, 15.8, 16)
          ..moveTo(8, 3)
          ..cubicTo(6, 4.5, 10, 5, 8, 7)
          ..moveTo(12.5, 2.8)
          ..cubicTo(10.5, 4.3, 14.5, 5, 12.5, 7);
      case Doodle.house:
        line(a, [3, 11.5, 12.2, 3.5, 21, 11.2, 18.8, 11.3, 18.6, 20.5]);
        line(a, [18.6, 20.5, 5.4, 20.3, 5.3, 11.4]);
        a.close();
        line(b, [10, 20.2, 10, 14, 14.2, 14, 14.1, 20.2]);
      case Doodle.people:
        oval(a, 8.5, 8, 3.6);
        oval(a, 16.8, 9.4, 2.8);
        b
          ..moveTo(2.5, 20)
          ..cubicTo(3, 12.5, 14, 12.5, 14.5, 20)
          ..moveTo(16, 14.3)
          ..cubicTo(19, 13.8, 21.5, 15.8, 21.8, 19.5);
      case Doodle.person:
        oval(a, 12, 8, 4.4, 4.6);
        b
          ..moveTo(4, 21)
          ..cubicTo(4.5, 12.5, 19.5, 12.5, 20, 21);
      case Doodle.chat:
        line(a, [
          3.5,
          4.5,
          20.5,
          4.2,
          20.6,
          15.5,
          11,
          15.6,
          6,
          20.5,
          6.5,
          15.7,
        ]);
        line(a, [6.5, 15.7, 3.4, 15.4]);
        a.close();
        line(b, [7.5, 8.5, 16.5, 8.4]);
        line(b, [7.5, 11.8, 13.5, 11.8]);
      case Doodle.bulb:
        a
          ..moveTo(9, 16)
          ..cubicTo(3, 11.5, 5.5, 3, 12, 3)
          ..cubicTo(18.5, 3, 21, 11.5, 15, 16)
          ..close();
        line(b, [9.3, 18.6, 14.7, 18.5]);
        line(b, [10.3, 21.2, 13.7, 21.2]);
      case Doodle.news:
        line(a, [3, 4.5, 17.5, 4.3, 17.7, 19.8, 5, 19.9, 3.1, 18]);
        a.close();
        b
          ..moveTo(17.6, 9)
          ..lineTo(21, 9)
          ..lineTo(21, 17.5)
          ..quadraticBezierTo(20.5, 21, 17.7, 19.8);
        box(b, 6, 7.5, 10.5, 11.5, .5);
        line(b, [12.5, 8, 15, 8]);
        line(b, [12.5, 11, 15, 11]);
        line(b, [6, 15, 15, 14.9]);
      case Doodle.paper:
        line(a, [5, 3, 15, 2.8, 19.5, 7.4, 19.2, 21, 4.8, 21.2]);
        a.close();
        line(b, [14.8, 3, 14.9, 7.8, 19.3, 7.6]);
        line(b, [8, 12, 16, 11.8]);
        line(b, [8, 16, 13.5, 16]);
      case Doodle.tick:
        oval(a, 12, 12, 9.4, 9.2);
        line(b, [7, 12.5, 10.8, 16, 17.5, 8.5]);
      case Doodle.alert:
        line(a, [12, 3, 22, 20.3, 2.2, 20.6]);
        a.close();
        line(b, [12, 9, 12, 14.2]);
        oval(b, 12, 17.4, .5);
      case Doodle.plane:
        line(a, [2.5, 10.5, 6, 10, 9, 12, 13.5, 11, 8.5, 4, 11.5, 3.6]);
        line(a, [11.5, 3.6, 17.8, 10, 21, 9.4]);
        a
          ..quadraticBezierTo(23.5, 11.5, 20.8, 12.8)
          ..lineTo(5, 16.5)
          ..close();
        line(b, [5, 20.5, 19, 20.3]);
      case Doodle.hourglass:
        line(a, [6, 3, 18, 3.2, 17.5, 7, 12, 12, 17.6, 17, 18, 21]);
        line(a, [18, 21, 6, 20.8, 6.4, 17, 12, 12, 6.3, 7]);
        a.close();
        line(b, [9, 18.5, 15, 18.4]);
      case Doodle.trophy:
        a
          ..moveTo(7, 3.5)
          ..lineTo(17, 3.5)
          ..cubicTo(17.5, 17, 6.5, 17, 7, 3.5)
          ..close();
        b
          ..moveTo(7, 6)
          ..cubicTo(1.5, 5, 2.5, 11.5, 8.5, 11.5)
          ..moveTo(17, 6)
          ..cubicTo(22.5, 5, 21.5, 11.5, 15.5, 11.5);
        line(b, [12, 13.8, 12, 19]);
        line(b, [7.5, 20.8, 16.5, 20.6]);
      case Doodle.again:
        a
          ..moveTo(5, 9)
          ..cubicTo(8, 2, 19.5, 3.5, 20, 12.5)
          ..cubicTo(19.5, 22.5, 6, 23, 4, 14.5);
        line(b, [4.6, 3.8, 4.8, 9.4, 10.4, 9]);
      case Doodle.help:
        oval(a, 12, 12, 9.4, 9.2);
        b
          ..moveTo(8.8, 9.3)
          ..cubicTo(9.5, 5.5, 16.5, 6, 15, 10.3)
          ..quadraticBezierTo(12, 12, 12, 14.3);
        oval(b, 12, 17.3, .5);
    }
    return (a, b);
  }

  @override
  bool shouldRepaint(_DoodlePainter old) =>
      old.kind != kind || old.fill != fill || old.color != color;
}
