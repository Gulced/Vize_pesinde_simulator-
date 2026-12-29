import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/l10n/app_localizations.dart';
import 'package:visa_quest/ui/about.dart';

void main() {
  for (final (language, privacy) in [('tr', 'Gizlilik'), ('en', 'Privacy')]) {
    testWidgets('help, about and privacy read in $language', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(language),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AboutScreen(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text(privacy), 200);
      expect(tester.takeException(), isNull);
    });
  }
}
