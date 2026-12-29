import 'dart:math';

import 'package:flutter/material.dart';

import 'theme.dart';

/// Gold leaf on the passport cover and the flight's dots.
const _foil = Color(0xfff2c25b);

/// A sea-mist field with the faint lines of a globe.
class SkyPainter extends CustomPainter {
  const SkyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xffd3e6e2), paper],
          stops: [0, .85],
        ).createShader(Offset.zero & size),
    );
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = const Color(0x2217656b);
    final centre = Offset(size.width / 2, size.height * .5);
    final r = size.longestSide * .46;
    canvas.drawCircle(centre, r, line);
    for (final squash in const [.25, .6]) {
      canvas
        ..drawOval(
          Rect.fromCenter(center: centre, width: r * 2 * squash, height: r * 2),
          line,
        )
        ..drawOval(
          Rect.fromCenter(center: centre, width: r * 2, height: r * 2 * squash),
          line,
        );
    }
  }

  @override
  bool shouldRepaint(SkyPainter old) => false;
}

/// The part of [t] between [from] and [to], as 0..1.
double _part(double t, double from, double to) =>
    ((t - from) / (to - from)).clamp(0.0, 1.0);

/// A passport that opens, takes a stamp and is circled by a plane. Drawn in a
/// space 300 wide and 230 high, then fitted to whatever room there is.
class PassportPainter extends CustomPainter {
  PassportPainter(this.progress, {required this.cover, required this.stamp})
    : super(repaint: progress);
  final Animation<double> progress;
  final String cover, stamp;

  static const _w = 108.0, _h = 148.0;
  static const _ink = Color(0xff233049), _page = Color(0xfff3ecdc);
  static const _leather = Color(0xff14565c), _red = Color(0xffb23a48);

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    final fit = min(size.width / 300, size.height / 230);
    final open = Curves.easeInOutCubic.transform(_part(t, .06, .16));
    final press = _part(t, .17, .21), lift = _part(t, .22, .27);
    final stamped = t >= .21;
    // The book gives a little when the stamp lands.
    final jolt = sin(_part(t, .21, .25) * pi) * 3;
    // One lap, then another, slowing to rest in front.
    final angle = -pi * .9 + Curves.easeOut.transform(t) * pi * 5.2;

    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(fit)
      ..drawCircle(
        Offset.zero,
        112,
        Paint()
          ..shader = RadialGradient(
            colors: [_foil.withValues(alpha: .2), _foil.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: Offset.zero, radius: 112)),
      );
    _flight(canvas, angle, behind: true);

    canvas
      ..save()
      // Closed, the book sits in the middle; open, its spine does.
      ..translate(-_w / 2 * (1 - open), jolt);
    const right = Rect.fromLTWH(0, -_h / 2, _w, _h);
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        right.inflate(3).translate(2, 5),
        topRight: const Radius.circular(10),
        bottomRight: const Radius.circular(10),
      ),
      Paint()
        ..color = const Color(0x66000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    _leaf(canvas, right);
    _visaPage(canvas);
    if (stamped) _mark(canvas, _part(t, .21, .24));
    _turningCover(canvas, open);
    canvas.restore();

    if (press > 0 && lift < 1) _stampTool(canvas, press, lift);
    _flight(canvas, angle, behind: false);
    canvas.restore();
  }

  void _leaf(Canvas canvas, Rect page) {
    canvas
      ..drawRRect(
        RRect.fromRectAndRadius(page.inflate(3), const Radius.circular(9)),
        Paint()..color = _leather,
      )
      ..drawRRect(
        RRect.fromRectAndRadius(page.deflate(2), const Radius.circular(5)),
        Paint()..color = _page,
      );
  }

  void _visaPage(Canvas canvas) {
    final fine = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = .6
      ..color = _ink.withValues(alpha: .12);
    // Guilloche, as security paper has.
    for (var i = 0; i < 9; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: const Offset(_w / 2, 4),
          width: 84 - i * 8,
          height: 26 + i * 9,
        ),
        fine,
      );
    }
    _write(canvas, 'VISA', const Offset(_w / 2, -58), 11, _ink, spacing: 4);
    final rule = Paint()
      ..color = _ink.withValues(alpha: .25)
      ..strokeWidth = 2;
    for (final (y, length) in const [(46.0, 76.0), (55.0, 52.0)]) {
      canvas.drawLine(Offset(14, y), Offset(14 + length, y), rule);
    }
  }

  /// The inked mark, settling from slightly too large.
  void _mark(Canvas canvas, double settle) {
    final ink = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..color = _red.withValues(alpha: .9);
    canvas
      ..save()
      ..translate(_w / 2, 4)
      ..rotate(-.24)
      ..scale(1.25 - .25 * settle)
      ..drawCircle(Offset.zero, 36, ink)
      ..drawCircle(Offset.zero, 31, ink..strokeWidth = .9);
    _write(canvas, stamp, Offset.zero, stamp.length > 5 ? 10.5 : 16, _red);
    _plane(canvas, const Offset(0, -18), 0, .42, _red);
    _plane(canvas, const Offset(0, 18), pi, .42, _red);
    canvas.restore();
  }

  /// The cover swinging over the spine: its front, then the photo page.
  void _turningCover(Canvas canvas, double open) {
    final turn = open * pi;
    canvas
      ..save()
      ..transform(
        (Matrix4.identity()
              ..setEntry(3, 2, .0016)
              ..rotateY(turn))
            .storage,
      );
    const face = Rect.fromLTWH(0, -_h / 2, _w, _h);
    if (turn < pi / 2) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(face.inflate(3), const Radius.circular(9)),
        Paint()..color = _leather,
      );
      final foil = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = _foil;
      const globe = Offset(_w / 2, -4);
      canvas
        ..drawCircle(globe, 26, foil)
        ..drawOval(Rect.fromCenter(center: globe, width: 22, height: 52), foil)
        ..drawOval(Rect.fromCenter(center: globe, width: 52, height: 20), foil)
        ..drawLine(
          const Offset(_w / 2 - 26, -4),
          Offset(_w / 2 + 26, -4),
          foil,
        );
      _write(canvas, cover, const Offset(_w / 2, 48), 12, _foil, spacing: 3);
    } else {
      // Seen from behind, so mirrored back to read correctly.
      canvas
        ..translate(_w, 0)
        ..scale(-1, 1);
      _leaf(canvas, face);
      _photoPage(canvas);
    }
    canvas.restore();
  }

  void _photoPage(Canvas canvas) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(14, -54, 40, 50),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xffcfd8e6),
    );
    final person = Paint()..color = _ink.withValues(alpha: .65);
    canvas
      ..drawCircle(const Offset(34, -34), 9, person)
      ..drawArc(const Rect.fromLTWH(19, -22, 30, 34), pi, pi, true, person);
    final rule = Paint()
      ..color = _ink.withValues(alpha: .3)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (final (y, from, to) in const [
      (-48.0, 62.0, 94.0),
      (-36.0, 62.0, 86.0),
      (-24.0, 62.0, 92.0),
      (14.0, 14.0, 94.0),
      (26.0, 14.0, 70.0),
    ]) {
      canvas.drawLine(Offset(from, y), Offset(to, y), rule);
    }
    _write(canvas, '<<<<<<<<<<<<<<', const Offset(_w / 2, 52), 9, _ink);
  }

  void _stampTool(Canvas canvas, double press, double lift) {
    final down = Curves.easeInCubic.transform(press);
    final up = Curves.easeOut.transform(lift);
    canvas
      ..save()
      ..translate(_w / 2 + up * 34, 4 - (1 - down) * 90 - up * 80)
      ..saveLayer(null, Paint()..color = Color.fromRGBO(0, 0, 0, 1 - up));
    final wood = Paint()..color = const Color(0xff8a5a34);
    canvas
      ..drawOval(const Rect.fromLTWH(-15, -62, 30, 22), wood)
      ..drawRect(const Rect.fromLTWH(-7, -46, 14, 30), wood)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-27, -18, 54, 16),
          const Radius.circular(4),
        ),
        Paint()..color = const Color(0xff4a2f1d),
      )
      ..drawRect(const Rect.fromLTWH(-25, -3, 50, 4), Paint()..color = _red)
      ..restore()
      ..restore();
  }

  // Wide and tall enough that most of the lap is clear of the open book.
  static const _rx = 142.0, _ry = 100.0, _tilt = -.16;

  Offset _orbit(double a) {
    final x = _rx * cos(a), y = _ry * sin(a);
    return Offset(
      x * cos(_tilt) - y * sin(_tilt),
      x * sin(_tilt) + y * cos(_tilt),
    );
  }

  /// The far half of the lap passes behind the book, the near half in front.
  void _flight(Canvas canvas, double angle, {required bool behind}) {
    for (var i = 1; i < 30; i++) {
      final a = angle - .09 * i;
      if ((sin(a) < 0) != behind) continue;
      canvas.drawCircle(
        _orbit(a),
        1.5,
        Paint()..color = accent.withValues(alpha: .75 * (1 - i / 30)),
      );
    }
    if ((sin(angle) < 0) != behind) return;
    final here = _orbit(angle), ahead = _orbit(angle + .02) - here;
    _plane(canvas, here, ahead.direction, behind ? .8 : 1.1, ink);
  }

  void _plane(Canvas canvas, Offset at, double heading, double s, Color color) {
    canvas
      ..save()
      ..translate(at.dx, at.dy)
      ..rotate(heading)
      ..scale(s)
      ..drawPath(
        Path()
          ..moveTo(18, 0)
          ..quadraticBezierTo(16, -3, 4, -3)
          ..lineTo(-4, -17)
          ..lineTo(-8, -17)
          ..lineTo(-4, -3)
          ..lineTo(-13, -2)
          ..lineTo(-17, -8)
          ..lineTo(-20, -8)
          ..lineTo(-18, 0)
          ..lineTo(-20, 8)
          ..lineTo(-17, 8)
          ..lineTo(-13, 2)
          ..lineTo(-4, 3)
          ..lineTo(-8, 17)
          ..lineTo(-4, 17)
          ..lineTo(4, 3)
          ..quadraticBezierTo(16, 3, 18, 0)
          ..close(),
        Paint()..color = color,
      )
      ..restore();
  }

  void _write(
    Canvas canvas,
    String text,
    Offset centre,
    double size,
    Color color, {
    double spacing = 1,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: displayFont,
          fontWeight: FontWeight.w800,
          fontSize: size,
          letterSpacing: spacing,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      centre - Offset((painter.width - spacing) / 2, painter.height / 2),
    );
    painter.dispose();
  }

  @override
  bool shouldRepaint(PassportPainter old) =>
      old.cover != cover || old.stamp != stamp;
}
