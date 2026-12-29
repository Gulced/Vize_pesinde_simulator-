import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'portrait.dart';
import 'stitched.dart';
import 'theme.dart';

/// The traveller's suitcase: it passes on the hint and has its own opinion.
class SuitcaseSays extends StatelessWidget {
  const SuitcaseSays(this.hint, {super.key, required this.mood});
  final String hint;
  final Mood mood;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final remark = switch (mood) {
      Mood.calm || Mood.thinking => l.bagCalm,
      Mood.happy => l.bagHappy,
      Mood.worried => l.bagWorried,
      Mood.tired => l.bagTired,
      Mood.surprised => l.bagSurprised,
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ExcludeSemantics(
          child: CustomPaint(
            size: const Size(74, 92),
            painter: _Suitcase(mood),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Stitched(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: card(panel, radius: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hint,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    remark,
                    style: const TextStyle(color: muted, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Suitcase extends CustomPainter {
  const _Suitcase(this.mood);
  final Mood mood;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = ink;
    Paint fill(Color c) => Paint()..color = c;
    // Handle, body, straps and wheels.
    canvas.drawRRect(
      RRect.fromLTRBR(24, 4, 50, 28, const Radius.circular(7)),
      line,
    );
    final body = RRect.fromLTRBR(5, 18, 69, 82, const Radius.circular(15));
    canvas.drawRRect(body, fill(const Color(0xffd9794f)));
    for (final x in const [16.0, 52.0]) {
      canvas.drawRect(
        Rect.fromLTWH(x, 19, 6, 62),
        fill(const Color(0xffb25a36)),
      );
    }
    canvas
      ..drawRRect(body, line)
      ..drawCircle(const Offset(19, 86), 5, fill(ink))
      ..drawCircle(const Offset(55, 86), 5, fill(ink));
    for (final x in const [19.0, 55.0]) {
      canvas.drawOval(
        Rect.fromCenter(center: Offset(x, 57), width: 11, height: 7),
        fill(const Color(0x88ffc2a8)),
      );
    }
    // Eyes: shut when tired, wide when surprised.
    for (final x in const [27.0, 47.0]) {
      if (mood == Mood.tired) {
        canvas.drawLine(Offset(x - 4, 46), Offset(x + 4, 46), line);
      } else {
        final r = mood == Mood.surprised ? 5.5 : 4.0;
        canvas
          ..drawCircle(Offset(x, 46), r, fill(ink))
          ..drawCircle(Offset(x + 1.4, 44.6), 1.4, fill(Colors.white));
      }
    }
    switch (mood) {
      case Mood.surprised:
        canvas.drawCircle(const Offset(37, 63), 5, fill(ink));
      case Mood.worried:
        canvas.drawArc(
          const Rect.fromLTWH(29, 60, 16, 12),
          pi * 1.15,
          pi * .7,
          false,
          line,
        );
      case Mood.tired:
        canvas.drawLine(const Offset(32, 63), const Offset(42, 63), line);
      case Mood.happy:
        canvas.drawArc(
          const Rect.fromLTWH(27, 48, 20, 20),
          0,
          pi,
          true,
          fill(ink),
        );
      case Mood.calm || Mood.thinking:
        canvas.drawArc(
          const Rect.fromLTWH(29, 52, 16, 13),
          .25,
          pi - .5,
          false,
          line,
        );
    }
  }

  @override
  bool shouldRepaint(_Suitcase old) => old.mood != mood;
}
