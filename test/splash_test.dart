import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/l10n/app_localizations.dart';
import 'package:visa_quest/ui/splash.dart';

void main() {
  for (final size in const [Size(320, 568), Size(390, 844), Size(1024, 1366)]) {
    testWidgets('the opening scene fits $size and waits to be accepted', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var done = false;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('tr'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Splash(onDone: () => done = true),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Her karar yeni bir yol açar.'), findsOneWidget);
      expect(find.textContaining('kurgu bir oyundur'), findsOneWidget);
      expect(find.textContaining('entirely fiction'), findsOneWidget);
      expect(tester.takeException(), isNull);
      // The passport has its own room between the name and the button.
      final scene = tester.getRect(find.byKey(const Key('passport-scene')));
      expect(scene.height, greaterThanOrEqualTo(170));
      expect(
        scene.top,
        greaterThanOrEqualTo(
          tester.getBottomLeft(find.text('Her karar yeni bir yol açar.')).dy,
        ),
      );
      expect(
        scene.bottom,
        lessThanOrEqualTo(tester.getTopLeft(find.byType(FilledButton)).dy),
      );
      await tester.ensureVisible(find.text('Anladım, başla'));
      await tester.tap(find.text('Anladım, başla'));
      expect(done, isTrue);
    });
  }
}
