import 'dart:math';

import 'package:flutter/material.dart';

import '../portrait.dart';
import '../scene.dart';
import '../cinema.dart';
import '../theme.dart';
import 'ambient.dart';

/// The player's room. What happens in the career shows up in it: papers pile
/// on the desk, the destination fills the window, evening falls after acting.
class GameStage extends StatelessWidget {
  const GameStage({
    super.key,
    required this.look,
    required this.citySeed,
    this.mood = Mood.calm,
    this.evening = false,
    this.papers = 0,
    this.passport = false,
    this.appointmentIn,
    this.label,
  });
  final Map<String, int> look;
  final int citySeed, papers;
  final Mood mood;
  final bool evening, passport;

  /// Days left to a booked appointment.
  final int? appointmentIn;
  final String? label;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final width = box.maxWidth;
      final height = (width * .68).clamp(200.0, 320.0);
      final person = height * .68;
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: CinemaLight(
          child: SizedBox(
            width: width,
            height: height,
            child: Ambient(
              builder: (phase) {
                // A slow breath, and a blink twice per loop.
                final breath = sin(phase * 2 * pi * 8) * 1.5;
                final blink = (phase * 2) % 1 > .97;
                return Stack(
                  children: [
                    Positioned.fill(
                      child: ExcludeSemantics(
                        child: CustomPaint(
                          painter: _RoomPainter(citySeed, evening, phase),
                        ),
                      ),
                    ),
                    Positioned(
                      left: width * .06,
                      bottom: height * .17 + breath,
                      child: Portrait(
                        look,
                        mood: mood,
                        size: person,
                        bare: true,
                        blink: blink,
                        label: label,
                      ),
                    ),
                    Positioned.fill(
                      child: ExcludeSemantics(
                        child: CustomPaint(
                          painter: _DeskPainter(
                            papers: papers,
                            passport: passport,
                            appointmentIn: appointmentIn,
                            evening: evening,
                            phase: phase,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      );
    },
  );
}

/// A flat shape with an inked edge; slivers stay unlined.
void _rrect(Canvas canvas, Rect rect, Color color, [double radius = 0]) {
  final shape = RRect.fromRectAndRadius(rect, Radius.circular(radius));
  canvas.drawRRect(
    shape,
    Paint()
      ..color = color
      ..shader = sheenOn(rect, color),
  );
  if (color.a == 1 && rect.shortestSide > 4) canvas.drawRRect(shape, _pen);
}

final _pen = Paint()
  ..color = const Color(0x663a2418)
  ..style = PaintingStyle.stroke
  ..strokeWidth = .8;

class _RoomPainter extends CustomPainter {
  const _RoomPainter(this.seed, this.evening, this.phase);
  final int seed;
  final bool evening;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final wall = Offset.zero & size;
    canvas.drawRect(
      wall,
      Paint()..color = evening ? artLilac : const Color(0xffbfe0d2),
    );
    // Faint wallpaper stripes.
    for (var x = 8.0; x < w; x += 26) {
      _rrect(canvas, Rect.fromLTWH(x, 0, 8, h), const Color(0x2effffff));
    }
    _window(canvas, Rect.fromLTWH(w * .45, h * .08, w * .49, h * .55));
    // Shelf with books.
    _rrect(
      canvas,
      Rect.fromLTWH(w * .05, h * .2, w * .28, 5),
      const Color(0xffb98a5e),
      2,
    );
    const spines = [artCoral, artButter, artSky, artLime, artPeach];
    for (var i = 0; i < 6; i++) {
      final tall = 18.0 + (i * 7) % 13;
      _rrect(
        canvas,
        Rect.fromLTWH(w * .07 + i * 11, h * .2 - tall, 8, tall),
        spines[i % spines.length],
        1.5,
      );
    }
  }

  void _window(Canvas canvas, Rect view) {
    _rrect(canvas, view.inflate(7), chalk, 14);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(view, const Radius.circular(9)));
    canvas.drawRect(view, Paint()..color = evening ? artCoral : artSky);
    canvas.drawCircle(
      Offset(view.left + view.width * .2, view.top + view.height * .25),
      view.height * .09,
      Paint()..color = evening ? chalk : artButter,
    );
    // Clouds drift and wrap around.
    for (var i = 0; i < 3; i++) {
      final x = view.left - 50 + ((phase + i / 3) % 1) * (view.width + 100);
      final y = view.top + view.height * (.16 + i * .14);
      final cloud = Paint()
        ..color = Colors.white.withValues(alpha: evening ? .5 : .95);
      canvas
        ..drawCircle(Offset(x, y), 9, cloud)
        ..drawCircle(Offset(x + 11, y - 4), 12, cloud)
        ..drawCircle(Offset(x + 24, y), 8, cloud);
    }
    paintPlane(
      canvas,
      Offset(
        view.right + 30 - ((phase * 2) % 1) * (view.width + 60),
        view.top + view.height * .34,
      ),
      tilt: .12,
      flip: true,
    );
    paintSkyline(canvas, view, seed, lit: evening);
    canvas.restore();
    canvas.drawRRect(
      RRect.fromRectAndRadius(view, const Radius.circular(9)),
      _pen,
    );
    final frame = Paint()..color = line;
    canvas.drawRect(
      Rect.fromLTWH(view.center.dx - 1.5, view.top, 3, view.height),
      frame,
    );
    _rrect(
      canvas,
      Rect.fromLTWH(view.left - 12, view.bottom + 4, view.width + 24, 8),
      const Color(0xffe0cfa8),
      3,
    );
  }

  @override
  bool shouldRepaint(_RoomPainter old) =>
      old.phase != phase || old.seed != seed || old.evening != evening;
}

class _DeskPainter extends CustomPainter {
  const _DeskPainter({
    required this.papers,
    required this.passport,
    required this.appointmentIn,
    required this.evening,
    required this.phase,
  });
  final int papers;
  final bool passport, evening;
  final int? appointmentIn;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final top = h * .78;
    if (evening) {
      canvas.drawCircle(
        Offset(w * .9, top - 40),
        70,
        Paint()
          ..shader =
              const RadialGradient(
                colors: [Color(0x66ffd58a), Color(0x00ffd58a)],
              ).createShader(
                Rect.fromCircle(center: Offset(w * .9, top - 40), radius: 70),
              ),
      );
    }
    final desk = Rect.fromLTWH(0, top, w, h - top);
    canvas.drawRect(desk, Paint()..color = const Color(0xffd79a63));
    _rrect(canvas, Rect.fromLTWH(-2, top, w + 4, 9), const Color(0xffe9b782));
    // One sheet per prepared paper, stacked a little askew.
    for (var i = 0; i < papers; i++) {
      final y = top + 14 - i * 4.0;
      _rrect(
        canvas,
        Rect.fromLTWH(w * .43 + (i.isEven ? 0 : 4), y, w * .18, 9),
        i.isEven ? const Color(0xfff4f1e6) : const Color(0xffdfe7ee),
        2,
      );
      _rrect(
        canvas,
        Rect.fromLTWH(w * .45, y + 3, w * .09, 2),
        const Color(0xff9aa9b8),
      );
    }
    if (passport) {
      final book = Rect.fromLTWH(w * .64, top + 6, 28, 36);
      _rrect(canvas, book, const Color(0xff9d3b4d), 4);
      canvas.drawCircle(
        book.center,
        7,
        Paint()
          ..color = accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      canvas.drawLine(
        Offset(book.center.dx - 7, book.center.dy),
        Offset(book.center.dx + 7, book.center.dy),
        Paint()..color = accent,
      );
    }
    // Mug with rising steam.
    final mug = Rect.fromLTWH(w * .77, top - 18, 22, 24);
    _rrect(canvas, mug, artTeal, 5);
    canvas.drawArc(
      Rect.fromLTWH(mug.right - 5, mug.top + 5, 13, 12),
      -pi / 2,
      pi,
      false,
      Paint()
        ..color = artTeal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    for (var i = 0; i < 2; i++) {
      final rise = (phase * 6 + i / 2) % 1;
      canvas.drawCircle(
        Offset(
          mug.center.dx + sin((rise + i) * 2 * pi) * 4,
          mug.top - 4 - rise * 22,
        ),
        3 + rise * 3,
        Paint()..color = Colors.white.withValues(alpha: .28 * (1 - rise)),
      );
    }
    // Plant.
    _rrect(canvas, Rect.fromLTWH(w * .9 - 2, top - 14, 22, 20), artCoral, 4);
    for (var i = -2; i <= 2; i++) {
      final sway = sin(phase * 2 * pi * 3 + i) * 1.5;
      final leaf = Path()
        ..moveTo(w * .9 + 9, top - 13)
        ..quadraticBezierTo(
          w * .9 + 9 + i * 16,
          top - 30,
          w * .9 + 9 + i * 11 + sway,
          top - 44 + i.abs() * 7,
        )
        ..quadraticBezierTo(w * .9 + 9 + i * 3, top - 30, w * .9 + 9, top - 13);
      canvas
        ..drawPath(leaf, Paint()..color = i.isEven ? artMint : artTeal)
        ..drawPath(leaf, _pen);
    }
    final days = appointmentIn;
    if (days != null) _calendar(canvas, Offset(w * .3, top + 8), days);
  }

  /// A desk calendar with one dot per day still to wait, up to three weeks.
  void _calendar(Canvas canvas, Offset at, int days) {
    final page = Rect.fromLTWH(at.dx, at.dy, 36, 32);
    _rrect(canvas, page, const Color(0xfffaf6ea), 4);
    _rrect(canvas, Rect.fromLTWH(at.dx, at.dy, 36, 8), bad, 4);
    for (var i = 0; i < min(days, 21); i++) {
      canvas.drawCircle(
        Offset(at.dx + 4 + (i % 7) * 4.7, at.dy + 13 + (i ~/ 7) * 6),
        1.7,
        Paint()..color = line,
      );
    }
  }

  @override
  bool shouldRepaint(_DeskPainter old) =>
      old.phase != phase ||
      old.papers != papers ||
      old.passport != passport ||
      old.appointmentIn != appointmentIn ||
      old.evening != evening;
}
