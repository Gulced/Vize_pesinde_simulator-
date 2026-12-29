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

/// A gold passport emblem on deep navy, circled by one flight. No words.
void _draw(Canvas canvas) {
  canvas.scale(10.24);
  const page = Rect.fromLTWH(0, 0, 100, 100);
  canvas.drawRect(
    page,
    Paint()
      ..shader = const RadialGradient(
        center: Alignment(0, -.4),
        radius: .95,
        colors: [Color(0xff1d2742), Color(0xff0b101a)],
      ).createShader(page),
  );
  Paint gilt(double width) => Paint()
    ..color = gold
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round;

  // The globe of a passport cover.
  const centre = Offset(50, 52);
  canvas
    ..drawCircle(centre, 21, gilt(3.2))
    ..drawOval(
      Rect.fromCenter(center: centre, width: 18, height: 42),
      gilt(2.2),
    )
    ..drawLine(const Offset(29, 52), const Offset(71, 52), gilt(2.2))
    ..drawLine(const Offset(33, 41), const Offset(67, 41), gilt(1.6))
    ..drawLine(const Offset(33, 63), const Offset(67, 63), gilt(1.6));

  // One orbit, open where the plane is.
  canvas.drawArc(
    Rect.fromCircle(center: centre, radius: 34),
    -pi * .12,
    pi * 1.72,
    false,
    gilt(2),
  );
  canvas
    ..save()
    ..translate(
      centre.dx + 34 * cos(-pi * .29),
      centre.dy + 34 * sin(-pi * .29),
    )
    ..rotate(pi * .21)
    ..scale(.62)
    ..drawPath(
      Path()
        ..moveTo(18, 0)
        ..lineTo(3, -3)
        ..lineTo(-4, -17)
        ..lineTo(-9, -17)
        ..lineTo(-5, -3)
        ..lineTo(-13, -2)
        ..lineTo(-17, -8)
        ..lineTo(-20, -8)
        ..lineTo(-18, 0)
        ..lineTo(-20, 8)
        ..lineTo(-17, 8)
        ..lineTo(-13, 2)
        ..lineTo(-5, 3)
        ..lineTo(-9, 17)
        ..lineTo(-4, 17)
        ..lineTo(3, 3)
        ..close(),
      Paint()..color = chalk,
    )
    ..restore();
}
