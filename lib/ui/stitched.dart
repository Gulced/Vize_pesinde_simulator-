import 'package:flutter/material.dart';

import 'theme.dart';

/// A row of stitches just inside the edge, as on a travel journal.
class Stitched extends StatelessWidget {
  const Stitched({super.key, required this.child, this.radius = 16});
  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(foregroundPainter: _Stitches(radius), child: child);
}

class _Stitches extends CustomPainter {
  const _Stitches(this.radius);
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(5),
          Radius.circular(radius),
        ),
      );
    final thread = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = accent.withValues(alpha: .4);
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, d + 5), thread);
      }
    }
  }

  @override
  bool shouldRepaint(_Stitches old) => old.radius != radius;
}
