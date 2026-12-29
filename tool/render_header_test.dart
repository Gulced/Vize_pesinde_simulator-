// Draws the App Store header from the app's own opening scene:
// `flutter test tool/render_header_test.dart`. Uses the fonts of this Mac.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/ui/passport_scene.dart';
import 'package:visa_quest/ui/theme.dart';

Future<void> _font(String family, String path) =>
    (FontLoader(family)..addFont(
          File(path).readAsBytes().then((b) => ByteData.sublistView(b)),
        ))
        .load();

void main() {
  testWidgets('render the store headers', (tester) async {
    await tester.runAsync(() async {
      const fonts = '/System/Library/Fonts';
      await _font(displayFont, '$fonts/Supplemental/Futura.ttc');
      await _font(bodyFont, '$fonts/Avenir Next.ttc');
      for (final (width, height) in const [(3840, 1646), (5244, 2950)]) {
        final recorder = ui.PictureRecorder();
        _draw(Canvas(recorder), width.toDouble(), height.toDouble());
        final image = await recorder.endRecording().toImage(width, height);
        final png = await image.toByteData(format: ui.ImageByteFormat.png);
        File('store/header/header_${width}x$height.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(png!.buffer.asUint8List());
      }
    });
  });
}

/// Name on the left, passport on the right, both well inside the edges, which
/// the store may crop.
void _draw(Canvas canvas, double width, double height) {
  const w = 1200.0;
  final scale = width / w, h = height / scale;
  canvas.scale(scale);
  const SkyPainter().paint(canvas, Size(w, h));

  var y = h / 2 - 152;
  for (final (text, size, color, spacing, gap) in const [
    ('VİZE', 104.0, ink, 6.0, 100.0),
    ('PEŞİNDE', 104.0, accent, 6.0, 146.0),
    ('SİMÜLATÖR', 46.0, accent, 14.0, 80.0),
    ('Her karar yeni bir yol açar.', 24.0, ink, 1.0, 0.0),
  ]) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: size > 30 ? displayFont : bodyFont,
          fontWeight: size > 30 ? FontWeight.w800 : FontWeight.w500,
          fontSize: size,
          letterSpacing: spacing,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, Offset(390 - painter.width / 2, y));
    painter.dispose();
    y += gap;
  }

  canvas
    ..save()
    ..translate(630, h / 2 - 190);
  PassportPainter(
    const AlwaysStoppedAnimation(.48),
    cover: 'PASAPORT',
    stamp: 'ONAY',
  ).paint(canvas, const Size(450, 380));
  canvas.restore();
}
