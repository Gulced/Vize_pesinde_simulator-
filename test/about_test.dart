import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/l10n/app_localizations.dart';
import 'package:visa_quest/links.dart';
import 'package:visa_quest/ui/about.dart';

void main() {
  for (final (code, titles) in [
    ('tr', ['Gizlilik', 'Güvenlik', 'Destek']),
    ('en', ['Privacy', 'Security', 'Support']),
  ]) {
    testWidgets('privacy, security and support are inside the app ($code)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(code),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AboutScreen(),
        ),
      );
      for (final title in titles) {
        await tester.scrollUntilVisible(
          find.text(title),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text(title), findsOneWidget);
      }
      await tester.scrollUntilVisible(
        find.textContaining('gulceduruko@gmail.com'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.textContaining('gulceduruko@gmail.com'), findsOneWidget);
    });
  }

  for (final (language, privacy) in [('tr', 'Gizlilik'), ('en', 'Privacy')]) {
    testWidgets('help, about and privacy read in $language', (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          locale: Locale(language),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const AboutScreen(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text(privacy),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the privacy page opens from the help screen', (tester) async {
    final opened = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('visa_quest/link'),
      (call) async {
        opened.add(call.arguments);
        return true;
      },
    );
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('tr'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const AboutScreen(),
      ),
    );
    final button = find.text('Gizlilik ve destek sayfasını aç');
    await tester.scrollUntilVisible(
      button,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    expect(opened, [privacyPage]);
  });
}
