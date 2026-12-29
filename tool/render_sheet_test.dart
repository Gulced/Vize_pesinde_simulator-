// A contact sheet of moods, outfits and builds, for judging the drawing:
// `OUT=/some/sheet.png flutter test tool/render_sheet_test.dart`.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/ui/portrait.dart';
import 'package:visa_quest/ui/theme.dart';

void main() {
  testWidgets('render the character sheet', (tester) async {
    final out = Platform.environment['OUT'];
    if (out == null) return;
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final key = GlobalKey();
    const base = {'skin': 2, 'hair': 1, 'hairColor': 1};
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: RepaintBoundary(
          key: key,
          child: ColoredBox(
            color: paper,
            child: Wrap(
              children: [
                for (final (i, mood) in Mood.values.indexed)
                  Portrait({
                    ...base,
                    'skin': i,
                    'hair': i,
                  }, mood: mood, size: 200),
                for (var i = 0; i < lookOptions['outfit']!; i++)
                  Portrait({...base, 'outfit': i, 'skin': i % 6}, size: 200),
                for (var i = 0; i < 3; i++)
                  Portrait({...base, 'build': i, 'outfit': 5}, size: 200),
              ],
            ),
          ),
        ),
      ),
    );
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage();
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File(out).writeAsBytesSync(png!.buffer.asUint8List());
    });
  });
}
