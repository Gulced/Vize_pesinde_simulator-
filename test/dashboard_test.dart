import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/storage/key_value_store.dart';

class FailingStore extends MemoryStore {
  bool fail = true;
  @override
  Future<void> write(String key, String value) async {
    if (fail) throw StateError('storage unavailable');
    await super.write(key, value);
  }
}

void main() {
  final routes = RouteCatalog.fromJson(
    File('assets/data/routes.json').readAsStringSync(),
  );
  final people = CharacterCatalog.fromJson(
    File('assets/data/characters.json').readAsStringSync(),
  );
  testWidgets('new career selects a route and persists it', (tester) async {
    final store = MemoryStore();
    await tester.pumpWidget(
      VisaQuest(store: store, catalog: routes, characters: people),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Yeni kariyer başlat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Değiştir'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Japonya · Tokyo'));
    await tester.tap(find.textContaining('Japonya · Tokyo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Priya'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Japonya · Tokyo'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Priya · Araştırmacı'), 250);
    expect(find.text('Priya · Araştırmacı'), findsOneWidget);
    expect(store.values['visa_quest.slot.1'], contains('"routeId":"japan"'));
    await tester.scrollUntilVisible(find.text('Erken randevu al'), 300);
    await tester.pumpAndSettle();
    expect(
      find.text('−330 bütçe · −1 izin · 21 gün sonra randevu'),
      findsOneWidget,
    );
  });
  testWidgets('failed save preserves state and retry succeeds', (tester) async {
    final store = FailingStore();
    await tester.pumpWidget(
      VisaQuest(store: store, catalog: routes, characters: people),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Belgeleri hazırla'), 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Belgeleri hazırla'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, 1000));
    await tester.pumpAndSettle();
    expect(find.text('Tekrar dene'), findsOneWidget);
    store.fail = false;
    await tester.tap(find.text('Tekrar dene'));
    await tester.pumpAndSettle();
    expect(store.values['visa_quest.slot.1'], contains('"documents":25'));
  });

  testWidgets('autosave reloads after a new app instance', (tester) async {
    final store = MemoryStore();
    await tester.pumpWidget(
      VisaQuest(
        key: const ValueKey('first'),
        store: store,
        catalog: routes,
        characters: people,
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Belgeleri hazırla'), 300);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Belgeleri hazırla'));
    await tester.pumpAndSettle();
    expect(store.values['visa_quest.slot.1'], contains('"documents":25'));
    await tester.pumpWidget(
      VisaQuest(
        key: const ValueKey('second'),
        store: store,
        catalog: routes,
        characters: people,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Belgeler · 25%'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('1700'), 200);
    expect(find.text('1700'), findsOneWidget);
  });

  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('dashboard and language switch at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        VisaQuest(store: MemoryStore(), catalog: routes, characters: people),
      );
      await tester.pumpAndSettle();
      expect(find.text('Vize Peşinde'), findsOneWidget);
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Visa Quest'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
