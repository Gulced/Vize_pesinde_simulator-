import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';
import 'money.dart';

/// One measure over game days: a titled line with its range. Touching it reads
/// the nearest day; without a touch it reads the latest.
class TrendChart extends StatefulWidget {
  const TrendChart({
    super.key,
    required this.title,
    required this.points,
    this.money = false,
  });

  /// Whether the values are amounts of money.
  final bool money;
  final String title;

  /// (day, value), oldest first.
  final List<(int, int)> points;

  @override
  State<TrendChart> createState() => _TrendChartState();
}

class _TrendChartState extends State<TrendChart> {
  int? picked;

  String amount(AppLocalizations l, int value) =>
      widget.money ? euro(l, value) : '$value';

  void pick(double x, double width) {
    final first = widget.points.first.$1, last = widget.points.last.$1;
    final day = first + (x / width).clamp(0, 1) * (last - first);
    var best = 0;
    for (var i = 1; i < widget.points.length; i++) {
      if ((widget.points[i].$1 - day).abs() <
          (widget.points[best].$1 - day).abs()) {
        best = i;
      }
    }
    setState(() => picked = best);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final points = widget.points;
    const small = TextStyle(color: muted, fontSize: 12);
    final empty = points.length < 2;
    final index = empty
        ? 0
        : min(picked ?? points.length - 1, points.length - 1);
    final values = [for (final p in points) p.$2];
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: card(panel),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          if (empty)
            Text(l.chartEmpty, style: small)
          else ...[
            Text(l.chartPoint(points[index].$1, amount(l, points[index].$2))),
            const SizedBox(height: 6),
            LayoutBuilder(
              builder: (context, box) => GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (d) => pick(d.localPosition.dx, box.maxWidth),
                onHorizontalDragUpdate: (d) =>
                    pick(d.localPosition.dx, box.maxWidth),
                child: CustomPaint(
                  size: Size(box.maxWidth, 80),
                  painter: _LinePainter(points, index),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${amount(l, values.reduce(min))} – ${amount(l, values.reduce(max))}',
                  style: small,
                ),
                Text('${points.first.$1} → ${points.last.$1}', style: small),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter(this.points, this.picked);
  final List<(int, int)> points;
  final int picked;

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 6.0;
    final low = points.map((p) => p.$2).reduce(min);
    final high = points.map((p) => p.$2).reduce(max);
    final first = points.first.$1;
    final span = max(1, points.last.$1 - first);
    Offset at((int, int) p) => Offset(
      pad + (size.width - pad * 2) * (p.$1 - first) / span,
      high == low
          ? size.height / 2
          : size.height -
                pad -
                (size.height - pad * 2) * (p.$2 - low) / (high - low),
    );
    final grid = Paint()
      ..color = muted.withValues(alpha: .25)
      ..strokeWidth = 1;
    for (final y in [pad, size.height - pad]) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final line = Path()..moveTo(at(points.first).dx, at(points.first).dy);
    for (final p in points.skip(1)) {
      line.lineTo(at(p).dx, at(p).dy);
    }
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round
        ..color = teal,
    );
    final mark = at(points[picked]);
    canvas
      ..drawCircle(mark, 6, Paint()..color = panel)
      ..drawCircle(mark, 4, Paint()..color = teal);
  }

  @override
  bool shouldRepaint(covariant _LinePainter old) =>
      old.picked != picked || old.points.toString() != points.toString();
}
