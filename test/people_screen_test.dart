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

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('a person can be talked to and news is listed $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final store = MemoryStore();
      store.values['visa_quest.slot.1'] = SaveCodec.encode(GameState());
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Çevre'));
      await tester.pumpAndSettle();
      final list = find.byType(Scrollable).first;
      Future<void> show(String text) async {
        await tester.scrollUntilVisible(find.text(text), 100, scrollable: list);
        await tester.pumpAndSettle();
      }

      await show('Umut · Arkadaşın');
      await tester.tap(find.text('Umut · Arkadaşın'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Kahveye çık'));
      await tester.pumpAndSettle();
      final saved = SaveCodec.decode(store.values['visa_quest.slot.1']!);
      expect(saved.friend, 67);
      expect(find.text('10 gün sonra yeniden konuşabilirsin.'), findsOneWidget);
      await show('Sakin bir dönem');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('people say why they cannot talk during an event', (
    tester,
  ) async {
    final events = EventCatalog.fromJson(_read('events'));
    final store = MemoryStore();
    store.values['visa_quest.slot.1'] = SaveCodec.encode(
      GameState()..activeEvent = events.events.first.id,
    );
    await tester.pumpWidget(
      VisaQuest(
        store: store,
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
        events: events,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Çevre'));
    await tester.pumpAndSettle();
    expect(find.text('Konuşmak ister'), findsNothing);
    expect(find.text('Önce önündeki işi bitir.'), findsWidgets);
  });
}
