// Draws the app icon from code: `flutter test tool/render_icon_test.dart`.
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/ui/theme.dart';

void main() {
  testWidgets('render the app icon', (tester) async {
    await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      _draw(Canvas(recorder));
      final image = await recorder.endRecording().toImage(1024, 1024);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File('assets/icon/app_icon.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(png!.buffer.asUint8List());
    });
  });
}

/// A passport on a sunset page, a plane leaving it. No words.
void _draw(Canvas canvas) {
  canvas.scale(10.24);
  final pen = Paint()
    ..color = ink
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.4
    ..strokeJoin = StrokeJoin.round
    ..strokeCap = StrokeCap.round;
  void shape(Path path, Color color) {
    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(path, pen);
  }

  Path box(double l, double t, double r, double b, double corner) =>
      Path()..addRRect(RRect.fromLTRBR(l, t, r, b, Radius.circular(corner)));

  // A sunset sky with rays, so the mark reads at any size.
  const page = Rect.fromLTWH(0, 0, 100, 100);
  canvas.drawRect(
    page,
    Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xffff5d73), Color(0xffffa63d)],
      ).createShader(page),
  );
  for (var i = 0; i < 16; i += 2) {
    canvas.drawArc(
      Rect.fromCircle(center: const Offset(50, 56), radius: 90),
      i * pi / 8,
      pi / 8,
      true,
      Paint()..color = const Color(0x22ffffff),
    );
  }
  // The flight's dashed trail.
  for (var i = 0; i < 5; i++) {
    canvas.drawCircle(
      Offset(12 + i * 9.0, 22 - sin(i / 4 * pi) * 9),
      1.8,
      Paint()..color = panel,
    );
  }
  canvas.save();
  canvas.translate(46, 56);
  canvas.rotate(-8 * pi / 180);
  canvas.drawPath(box(-22, -30, 30, 36, 6), Paint()..color = ink);
  shape(box(-26, -34, 26, 32, 6), navy);
  canvas.drawLine(const Offset(-18, -33), const Offset(-18, 31), pen);
  shape(Path()..addOval(const Rect.fromLTRB(-10, -20, 18, 8)), butter);
  canvas
    ..drawLine(const Offset(-10, -6), const Offset(18, -6), pen)
    ..drawOval(const Rect.fromLTRB(-2, -20, 10, 8), pen);
  shape(box(-9, 16, 17, 22, 2), panel);
  canvas.restore();

  // A top view of an airliner, climbing to the upper right.
  canvas.save();
  canvas.translate(70, 27);
  canvas.rotate(52 * pi / 180);
  shape(
    Path()
      ..moveTo(0, -22)
      ..quadraticBezierTo(4, -20, 4, -13)
      ..lineTo(4, -6)
      ..lineTo(21, 5)
      ..lineTo(21, 10)
      ..lineTo(4, 5)
      ..lineTo(3, 14)
      ..lineTo(9, 19)
      ..lineTo(9, 22)
      ..lineTo(0, 20)
      ..lineTo(-9, 22)
      ..lineTo(-9, 19)
      ..lineTo(-3, 14)
      ..lineTo(-4, 5)
      ..lineTo(-21, 10)
      ..lineTo(-21, 5)
      ..lineTo(-4, -6)
      ..lineTo(-4, -13)
      ..quadraticBezierTo(-4, -20, 0, -22)
      ..close(),
    panel,
  );
  canvas.restore();
}
