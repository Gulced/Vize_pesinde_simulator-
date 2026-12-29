import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/main.dart';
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
  testWidgets('failed save preserves state and retry succeeds', (tester) async {
    final store = FailingStore();
    await tester.pumpWidget(VisaQuest(store: store));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Belgeleri hazırla'));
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
      VisaQuest(key: const ValueKey('first'), store: store),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Belgeleri hazırla'));
    await tester.tap(find.text('Belgeleri hazırla'));
    await tester.pumpAndSettle();
    expect(store.values['visa_quest.slot.1'], contains('"documents":25'));
    await tester.pumpWidget(
      VisaQuest(key: const ValueKey('second'), store: store),
    );
    await tester.pumpAndSettle();
    expect(find.text('Belgeler · 25%'), findsOneWidget);
    expect(find.text('1700'), findsOneWidget);
  });

  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('dashboard and language switch at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(VisaQuest(store: MemoryStore()));
      await tester.pumpAndSettle();
      expect(find.text('Vize Peşinde'), findsOneWidget);
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Visa Quest'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
