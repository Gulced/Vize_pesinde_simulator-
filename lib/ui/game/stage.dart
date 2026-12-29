import 'dart:math';

import 'package:flutter/material.dart';

import '../portrait.dart';
import '../scene.dart';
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
      );
    },
  );
}

void _rrect(Canvas canvas, Rect rect, Color color, [double radius = 0]) =>
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      Paint()..color = color,
    );

Paint _gradient(Rect area, List<Color> colors) => Paint()
  ..shader = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: colors,
  ).createShader(area);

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
      _gradient(
        wall,
        evening
            ? const [Color(0xff2a2344), Color(0xff1b2036)]
            : const [Color(0xff2c5560), Color(0xff1c3240)],
      ),
    );
    // Faint wallpaper stripes.
    for (var x = 8.0; x < w; x += 26) {
      _rrect(canvas, Rect.fromLTWH(x, 0, 8, h), const Color(0x0cffffff));
    }
    _window(canvas, Rect.fromLTWH(w * .45, h * .08, w * .49, h * .55));
    // Shelf with books.
    _rrect(
      canvas,
      Rect.fromLTWH(w * .05, h * .2, w * .28, 5),
      const Color(0xff8a6a4a),
      2,
    );
    const spines = [teal, gold, bad, Color(0xff7d8fc9), good];
    for (var i = 0; i < 6; i++) {
      final tall = 18.0 + (i * 7) % 13;
      _rrect(
        canvas,
        Rect.fromLTWH(w * .07 + i * 11, h * .2 - tall, 8, tall),
        spines[i % spines.length].withValues(alpha: .85),
        1.5,
      );
    }
  }

  void _window(Canvas canvas, Rect view) {
    _rrect(canvas, view.inflate(7), const Color(0xffd9c7a3), 14);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(view, const Radius.circular(9)));
    canvas.drawRect(
      view,
      _gradient(
        view,
        evening
            ? const [Color(0xff1c1f4a), Color(0xffd0728a)]
            : const [Color(0xff5aa9d6), Color(0xffd6efe6)],
      ),
    );
    canvas.drawCircle(
      Offset(view.left + view.width * .2, view.top + view.height * .25),
      view.height * .09,
      Paint()
        ..color = evening ? const Color(0xfff4eeda) : const Color(0xffffe08a),
    );
    // Clouds drift and wrap around.
    for (var i = 0; i < 3; i++) {
      final x = view.left - 50 + ((phase + i / 3) % 1) * (view.width + 100);
      final y = view.top + view.height * (.16 + i * .14);
      final cloud = Paint()
        ..color = Colors.white.withValues(alpha: evening ? .25 : .8);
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
    final frame = Paint()..color = const Color(0xffd9c7a3);
    canvas.drawRect(
      Rect.fromLTWH(view.center.dx - 2, view.top, 4, view.height),
      frame,
    );
    _rrect(
      canvas,
      Rect.fromLTWH(view.left - 12, view.bottom + 4, view.width + 24, 8),
      const Color(0xffbfa77f),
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
    canvas.drawRect(
      desk,
      _gradient(desk, const [Color(0xff9a6b45), Color(0xff5d3d29)]),
    );
    _rrect(canvas, Rect.fromLTWH(0, top, w, 5), const Color(0xffc59365));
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
      _rrect(canvas, book, const Color(0xff7b2f45), 4);
      canvas.drawCircle(
        book.center,
        7,
        Paint()
          ..color = gold
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
      canvas.drawLine(
        Offset(book.center.dx - 7, book.center.dy),
        Offset(book.center.dx + 7, book.center.dy),
        Paint()..color = gold,
      );
    }
    // Mug with rising steam.
    final mug = Rect.fromLTWH(w * .77, top - 18, 22, 24);
    _rrect(canvas, mug, teal, 5);
    canvas.drawArc(
      Rect.fromLTWH(mug.right - 5, mug.top + 5, 13, 12),
      -pi / 2,
      pi,
      false,
      Paint()
        ..color = teal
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
    _rrect(
      canvas,
      Rect.fromLTWH(w * .9 - 2, top - 14, 22, 20),
      const Color(0xffc0684f),
      4,
    );
    for (var i = -2; i <= 2; i++) {
      final sway = sin(phase * 2 * pi * 3 + i) * 1.5;
      canvas.drawPath(
        Path()
          ..moveTo(w * .9 + 9, top - 13)
          ..quadraticBezierTo(
            w * .9 + 9 + i * 16,
            top - 30,
            w * .9 + 9 + i * 11 + sway,
            top - 44 + i.abs() * 7,
          )
          ..quadraticBezierTo(
            w * .9 + 9 + i * 3,
            top - 30,
            w * .9 + 9,
            top - 13,
          ),
        Paint()..color = i.isEven ? good : const Color(0xff3f9b76),
      );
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
        Paint()..color = const Color(0xff3a4a5c),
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
