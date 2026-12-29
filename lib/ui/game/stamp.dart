import 'dart:math';

import 'package:flutter/material.dart';

import '../theme.dart';

/// The officer's stamp slamming down, with confetti for an approval.
class ResultStamp extends StatelessWidget {
  const ResultStamp(this.result, {super.key, required this.word});
  final String result, word;

  @override
  Widget build(BuildContext context) {
    final color = switch (result) {
      'approved' => good,
      'moreDocuments' => warn,
      _ => bad,
    };
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      builder: (context, t, _) {
        final slam = Curves.easeOutBack.transform((t * 2).clamp(0, 1));
        return SizedBox(
          width: 220,
          height: 100,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (result == 'approved')
                Positioned.fill(
                  child: CustomPaint(painter: _ConfettiPainter(t)),
                ),
              Transform.rotate(
                angle: -.16,
                child: Transform.scale(
                  scale: 2.2 - 1.2 * slam,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: color, width: 4),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      word,
                      style: TextStyle(
                        color: color,
                        fontSize: 32,
                        letterSpacing: 4,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter(this.t);
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(7);
    const colors = [teal, gold, good, bad, Color(0xff7d8fc9)];
    final center = size.center(Offset.zero);
    for (var i = 0; i < 50; i++) {
      final angle = random.nextDouble() * 2 * pi;
      final reach = 40 + random.nextDouble() * 110;
      final at =
          center +
          Offset(cos(angle) * reach * t, sin(angle) * reach * t + 50 * t * t);
      canvas.drawCircle(
        at,
        2 + random.nextDouble() * 2,
        Paint()..color = colors[i % 5].withValues(alpha: 1 - t * .6),
      );
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
