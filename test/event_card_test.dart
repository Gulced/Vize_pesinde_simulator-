import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('open event blocks time, explains effects, resolves $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final store = playedStore();
      store.values['visa_quest.slot.1'] = SaveCodec.encode(
        GameState()
          ..day = 5
          ..activeEvent = 'extra_project',
      );
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Ek proje teklifi'), findsOneWidget);
      expect(find.text('Enerji −20'), findsOneWidget);
      expect(find.text('Stres +10'), findsOneWidget);

      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('An extra project'), findsOneWidget);

      await tester.scrollUntilVisible(find.text('Take it on'), 200);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Take it on'));
      await tester.pumpAndSettle();
      expect(find.text('An extra project'), findsNothing);
      final saved = SaveCodec.decode(store.values['visa_quest.slot.1']!);
      expect(saved.activeEvent, isNull);
      expect(saved.energy, 60);
      expect(saved.pending.single.eventId, 'extra_project');
      await tester.tap(find.text('Character'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.textContaining('An extra project: Take it on'),
        300,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('history explains which choice caused a follow-up', (
    tester,
  ) async {
    final store = playedStore();
    store.values['visa_quest.slot.1'] = SaveCodec.encode(
      GameState()
        ..day = 20
        ..history.add(
          const HistoryEntry(19, 'followup:extra_project:accept', 5),
        ),
    );
    await tester.pumpWidget(
      VisaQuest(
        store: store,
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
        events: EventCatalog.fromJson(_read('events')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.textContaining('5. günde “Projeyi al” seçimini yapmıştın.'),
      300,
    );
  });

  testWidgets('a new event scrolls into view after advancing time', (
    tester,
  ) async {
    final events = EventCatalog.fromJson(_read('events'));
    var day = 3;
    while ((GameEngine(
          GameState()..day = day,
          null,
          events,
        )..advance()).state.activeEvent ==
        null) {
      day++;
    }
    final store = playedStore();
    store.values['visa_quest.slot.1'] = SaveCodec.encode(
      GameState()..day = day,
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
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+1 hafta'));
    await tester.pumpAndSettle();
    final position = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    expect(position.pixels, 0);
    expect(find.text('YENİ GELİŞME').hitTestable(), findsOneWidget);
  });
}
