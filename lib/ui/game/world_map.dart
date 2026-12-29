import 'dart:math';

import 'package:flutter/material.dart';

import '../route_flag.dart';
import '../theme.dart';
import 'ambient.dart';

/// An invented, storybook world. Pin places are for the eye, not geography.
class WorldMap extends StatelessWidget {
  const WorldMap({
    super.key,
    required this.routes,
    required this.visited,
    required this.label,
    required this.onPick,
  });
  final List<String> routes;
  final Set<String> visited;
  final String Function(String id) label;
  final void Function(String id) onPick;

  static const home = Offset(.54, .56);
  static const pins = {
    'italy': Offset(.44, .42),
    'germany': Offset(.5, .2),
    'france': Offset(.3, .3),
    'japan': Offset(.86, .4),
    'canada': Offset(.12, .2),
    'uk': Offset(.34, .09),
    'usa': Offset(.16, .5),
  };

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = Size(box.maxWidth, box.maxWidth * .56);
      Offset at(String id) => Offset(
        (pins[id] ?? home).dx * size.width,
        (pins[id] ?? home).dy * size.height,
      );
      return ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SizedBox.fromSize(
          size: size,
          child: Stack(
            children: [
              Positioned.fill(
                child: ExcludeSemantics(
                  child: Ambient(
                    period: const Duration(seconds: 12),
                    builder: (phase) => CustomPaint(
                      painter: _MapPainter(
                        [for (final id in routes) at(id)],
                        Offset(home.dx * size.width, home.dy * size.height),
                        phase,
                      ),
                    ),
                  ),
                ),
              ),
              for (final id in routes)
                Positioned(
                  left: at(id).dx - 22,
                  top: at(id).dy - 22,
                  child: Semantics(
                    label: label(id),
                    button: true,
                    child: InkResponse(
                      onTap: () => onPick(id),
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              color: visited.contains(id) ? artButter : chalk,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: line, width: 1.4),
                              boxShadow: lift(2),
                            ),
                            child: ExcludeSemantics(child: RouteFlag(id)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );
}

class _MapPainter extends CustomPainter {
  const _MapPainter(this.pins, this.home, this.phase);
  final List<Offset> pins;
  final Offset home;
  final double phase;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    canvas.drawRect(Offset.zero & size, Paint()..color = artSky);
    // Wave marks.
    final wave = Paint()
      ..color = const Color(0x55201e1a)
      ..style = PaintingStyle.stroke;
    final random = Random(3);
    for (var i = 0; i < 40; i++) {
      final at = Offset(random.nextDouble() * w, random.nextDouble() * h);
      canvas.drawArc(at & const Size(10, 6), 0, pi, false, wave);
    }
    for (final (centre, rx, ry) in const [
      (Offset(.13, .28), .15, .24),
      (Offset(.23, .72), .08, .2),
      (Offset(.45, .3), .17, .22),
      (Offset(.52, .66), .11, .24),
      (Offset(.7, .28), .17, .2),
      (Offset(.86, .42), .05, .14),
      (Offset(.82, .76), .09, .12),
    ]) {
      final land = Path();
      for (var i = 0; i <= 12; i++) {
        final angle = i / 12 * 2 * pi;
        final wobble = .75 + random.nextDouble() * .4;
        final point = Offset(
          (centre.dx + cos(angle) * rx * wobble) * w,
          (centre.dy + sin(angle) * ry * wobble) * h,
        );
        i == 0
            ? land.moveTo(point.dx, point.dy)
            : land.lineTo(point.dx, point.dy);
      }
      land.close();
      canvas.drawPath(land.shift(const Offset(0, 4)), Paint()..color = line);
      canvas
        ..drawPath(land, Paint()..color = artLime)
        ..drawPath(
          land,
          Paint()
            ..color = line
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5,
        );
    }
    // Dashed flight arcs, each with a plane on its way.
    for (final (i, pin) in pins.indexed) {
      final path = Path()
        ..moveTo(home.dx, home.dy)
        ..quadraticBezierTo(
          (home.dx + pin.dx) / 2,
          min(home.dy, pin.dy) - h * .18,
          pin.dx,
          pin.dy,
        );
      final metric = path.computeMetrics().first;
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(
          metric.extractPath(d, d + 4),
          Paint()
            ..color = line
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.2,
        );
      }
      final along = metric.getTangentForOffset(
        metric.length * ((phase + i / pins.length) % 1),
      )!;
      canvas.drawCircle(along.position, 3.2, Paint()..color = artCoral);
    }
    canvas.drawCircle(home, 6, Paint()..color = line);
    canvas.drawCircle(home, 3, Paint()..color = bad);
  }

  @override
  bool shouldRepaint(_MapPainter old) => old.phase != phase || old.home != home;
}
