import 'dart:math';

import 'package:flutter/material.dart';

import 'theme.dart';

/// Original drawn backdrops. Cities share one vocabulary of shapes and differ
/// only in colour and arrangement, so none leans on a national stereotype.
enum SceneKind { counter, arrival, day, departure }

class SceneArt extends StatelessWidget {
  const SceneArt(this.kind, {super.key, this.seed = 1, this.height = 110});
  final SceneKind kind;

  /// Picks the arrangement, so each route keeps its own skyline.
  final int seed;
  final double height;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: CustomPaint(painter: _ScenePainter(kind, seed)),
      ),
    ),
  );
}

class _ScenePainter extends CustomPainter {
  const _ScenePainter(this.kind, this.seed);
  final SceneKind kind;
  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    kind == SceneKind.counter ? _counter(canvas, size) : _city(canvas, size);
  }

  void _fill(Canvas canvas, Rect rect, Color color, [double radius = 0]) =>
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(radius)),
        Paint()..color = color,
      );

  void _sky(Canvas canvas, Size size, Color top, Color bottom) {
    final area = Offset.zero & size;
    canvas.drawRect(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [top, bottom],
        ).createShader(area),
    );
  }

  /// A waiting hall: tall windows, a queue board and the counter ledge.
  void _counter(Canvas canvas, Size size) {
    _sky(canvas, size, const Color(0xff274b57), const Color(0xff172632));
    final w = size.width, h = size.height;
    for (var i = 0; i < 4; i++) {
      final window = Rect.fromLTWH(
        w * (.06 + i * .24),
        h * .1,
        w * .16,
        h * .55,
      );
      _fill(canvas, window, const Color(0x33a8d8e0), 6);
      _fill(
        canvas,
        Rect.fromLTWH(window.center.dx - 1, window.top, 2, window.height),
        const Color(0x33ffffff),
      );
    }
    _fill(
      canvas,
      Rect.fromCenter(center: Offset(w / 2, h * .2), width: 54, height: 24),
      panelDark,
      5,
    );
    for (var i = 0; i < 3; i++) {
      canvas.drawCircle(
        Offset(w / 2 - 14 + i * 14, h * .2),
        3.5,
        Paint()..color = i == 0 ? good : muted,
      );
    }
    _fill(canvas, Rect.fromLTWH(0, h - 9, w, 9), gold);
  }

  void _city(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final (top, bottom) = switch (kind) {
      SceneKind.arrival => (const Color(0xff23355c), const Color(0xffc98268)),
      SceneKind.day => (const Color(0xff2f6f8f), const Color(0xffa9d3cf)),
      _ => (const Color(0xff101a35), const Color(0xff5b4a72)),
    };
    _sky(canvas, size, top, bottom);
    canvas.drawCircle(
      Offset(w * (.15 + (seed % 7) / 10), h * .28),
      h * .11,
      Paint()
        ..color = kind == SceneKind.departure
            ? const Color(0xfff2efe0)
            : const Color(0xffffd58a),
    );
    paintSkyline(canvas, Offset.zero & size, seed);
    if (kind != SceneKind.day) {
      paintPlane(
        canvas,
        Offset(w * .72, h * .24),
        tilt: kind == SceneKind.arrival ? .18 : -.18,
      );
    }
  }

  @override
  bool shouldRepaint(_ScenePainter old) => old.kind != kind || old.seed != seed;
}

/// Two layers of buildings along the bottom of [view], fixed by the seed.
void paintSkyline(Canvas canvas, Rect view, int seed, {bool lit = true}) {
  final h = view.height;
  for (final (layer, color) in [
    (0, const Color(0x99223a4c)),
    (1, const Color(0xff14212e)),
  ]) {
    final random = Random(seed * 31 + layer);
    var x = view.left;
    while (x < view.right) {
      final width = 18 + random.nextDouble() * 34;
      final tall = h * (.2 + random.nextDouble() * (layer == 0 ? .5 : .32));
      final body = Rect.fromLTWH(x, view.bottom - tall, width, tall);
      // A dome only reads as a roof on a building taller than it is wide.
      final domed = random.nextInt(3) == 0 && tall > width * 1.4;
      final roof = Radius.circular(domed ? width / 2 : 2);
      canvas.drawRRect(
        RRect.fromRectAndCorners(body, topLeft: roof, topRight: roof),
        Paint()..color = color,
      );
      if (layer == 1) {
        for (var y = body.top + 10; y < view.bottom - 6; y += 11) {
          if (random.nextBool()) {
            canvas.drawRect(
              Rect.fromLTWH(x + width * .3, y, 4, 5),
              Paint()
                ..color = lit
                    ? const Color(0xccffd58a)
                    : const Color(0x559fd0e0),
            );
          }
        }
      }
      x += width + 3;
    }
  }
}

/// A small airliner, nose to the right unless flipped.
void paintPlane(
  Canvas canvas,
  Offset at, {
  double tilt = 0,
  bool flip = false,
}) {
  canvas.save();
  canvas.translate(at.dx, at.dy);
  if (flip) canvas.scale(-1, 1);
  canvas.rotate(tilt);
  final paint = Paint()..color = Colors.white;
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: 34, height: 7),
      const Radius.circular(4),
    ),
    paint,
  );
  canvas.drawPath(
    Path()
      ..moveTo(-4, 0)
      ..lineTo(8, 0)
      ..lineTo(-6, 13)
      ..close()
      ..moveTo(-16, 0)
      ..lineTo(-11, 0)
      ..lineTo(-17, -8)
      ..close(),
    paint,
  );
  canvas.restore();
}
