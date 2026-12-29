import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/main.dart';

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('dashboard and language switch at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const VisaQuest());
      expect(find.text('Vize Peşinde'), findsOneWidget);
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Visa Quest'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
