import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/engine/waits.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/ui/chance.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('the interview shows the chance only once $size', (
      tester,
    ) async {
      // Tall enough for the whole list to be built.
      tester.view.physicalSize = Size(size.width, 4000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final state = GameState()
        ..difficulty = Difficulty.relaxed
        ..day = 20
        ..appointmentDay = 20;
      for (final id in ['passport', 'photo', 'form', 'work', 'bank']) {
        state.papers[id] = 20;
      }
      final store = playedStore();
      store.values['visa_quest.slot.1'] = SaveCodec.encode(state);
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ChancePanel), findsOneWidget);
      await tester.tap(find.text('Görüşmeye gir'));
      await tester.pumpAndSettle();
      expect(find.text('Soru 1/2'), findsOneWidget);
      expect(find.byType(ChancePanel), findsOneWidget);
    });

    testWidgets('interview runs from counter to result $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final state = GameState()
        ..difficulty = Difficulty.relaxed
        ..day = 20
        ..appointmentDay = 20;
      for (final id in ['passport', 'photo', 'form', 'work', 'bank']) {
        state.papers[id] = 20;
      }
      final store = playedStore();
      store.values['visa_quest.slot.1'] = SaveCodec.encode(state);
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
          waits: Waits.none,
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Görüşmeye gir'));
      await tester.pumpAndSettle();
      expect(find.text('Soru 1/2'), findsOneWidget);
      expect(find.text('Bu yolculuğun amacı nedir?'), findsOneWidget);

      // Relaxed marks claims that the file contradicts.
      await tester.scrollUntilVisible(
        find.text('İş arayacağım, belki kalırım.'),
        100,
      );
      expect(find.text('Dosyanla çelişiyor'), findsWidgets);

      for (var i = 0; i < 2; i++) {
        final engineState = SaveCodec.decode(
          store.values['visa_quest.slot.1']!,
        );
        final engine = GameEngine(engineState);
        final best = engine.question!.answers.firstWhere(
          (a) => engine.penaltyFor(a) == 0,
        );
        final button = find.text(best.text.tr);
        await tester.scrollUntilVisible(button, i == 0 ? -100 : 100);
        await tester.pumpAndSettle();
        await tester.tap(button);
        await tester.pumpAndSettle();
      }
      expect(find.text('Pasaportun geri geldi.'), findsOneWidget);
      await tester.ensureVisible(find.text('Zarfı aç'));
      await tester.tap(find.text('Zarfı aç'));
      await tester.pumpAndSettle();
      expect(find.text('Vizen onaylandı!'), findsOneWidget);
      expect(find.textContaining('Dosya 83 · görüşme −0'), findsOneWidget);
      // The verdict shows the odds it was drawn from and a letter.
      expect(find.textContaining('Karar anındaki şansın'), findsOneWidget);
      expect(find.textContaining('Sayın Deniz'), findsOneWidget);
      await tester.ensureVisible(find.text('Devam'));
      await tester.tap(find.text('Devam'));
      await tester.pumpAndSettle();
      final saved = SaveCodec.decode(store.values['visa_quest.slot.1']!);
      expect(saved.applied, isTrue);
      expect(saved.interview, isNull);
      expect(tester.takeException(), isNull);
    });
  }
}
