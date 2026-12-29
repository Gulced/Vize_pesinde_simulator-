import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/storage/key_value_store.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

Future<void> _open(WidgetTester tester, MemoryStore store, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    VisaQuest(
      key: UniqueKey(),
      store: store,
      catalog: RouteCatalog.fromJson(_read('routes')),
      characters: CharacterCatalog.fromJson(_read('characters')),
      events: EventCatalog.fromJson(_read('events')),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.tap(find.text(text).first);
  await tester.pumpAndSettle();
}

const _welcome = 'Hoş geldin!';
const _prepare = 'İlk adım: belge';
const _advance = 'Zaman sende';
const _files = 'Dosyanı gör';
const _book = 'Randevu ve görüşme';

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('a first game is walked through step by step $size', (
      tester,
    ) async {
      final store = MemoryStore();
      await _open(tester, store, size);
      expect(find.text(_welcome), findsOneWidget);
      await _tap(tester, 'Başlayalım');
      expect(find.text(_prepare), findsOneWidget);

      await _tap(tester, 'Belgeler');
      await _tap(tester, 'Hazırla');
      expect(find.text(_advance), findsOneWidget);

      await _tap(tester, '+1 gün');
      // The files tab was already opened, so that step is not repeated.
      expect(find.text(_book), findsOneWidget);
      expect(tester.takeException(), isNull);

      await _tap(tester, 'Anladım');
      expect(find.text(_book), findsNothing);
      expect(store.values['visa_quest.tutorial'], 'done');
    });
  }

  testWidgets('it can be skipped and stays gone', (tester) async {
    final store = MemoryStore();
    await _open(tester, store, const Size(390, 844));
    await _tap(tester, 'Atla');
    expect(find.text(_welcome), findsNothing);
    await _open(tester, store, const Size(390, 844));
    expect(find.text(_welcome), findsNothing);
  });

  testWidgets('a career already under way is left alone', (tester) async {
    final store = MemoryStore();
    store.values['visa_quest.slot.1'] = SaveCodec.encode(GameState()..day = 40);
    await _open(tester, store, const Size(390, 844));
    expect(find.text(_welcome), findsNothing);
    expect(find.text(_prepare), findsNothing);
  });

  testWidgets('help can start it again', (tester) async {
    final store = MemoryStore()..values['visa_quest.tutorial'] = 'done';
    await _open(tester, store, const Size(390, 844));
    expect(find.text(_welcome), findsNothing);
    await _tap(tester, 'Karakter');
    final help = find.text('Ayarlar, yardım ve gizlilik');
    await tester.scrollUntilVisible(
      help,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await _tap(tester, 'Ayarlar, yardım ve gizlilik');
    await _tap(tester, 'Öğreticiyi yeniden göster');
    expect(find.text(_welcome), findsOneWidget);
    expect(find.text(_files), findsNothing);
  });
}
