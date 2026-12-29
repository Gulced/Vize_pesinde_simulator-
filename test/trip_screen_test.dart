import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/ads.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

class _Ads extends NoAds {
  int breaks = 0;
  @override
  Future<void> showBreak() async => breaks++;
}

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('a trip is planned, waited for and lived $size', (
      tester,
    ) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final state = GameState()
        ..balance = 3000
        ..day = 1
        ..appointmentDay = 1
        ..applied = true
        ..history.add(const HistoryEntry(1, 'approved', 100));
      final store = playedStore();
      store.values['visa_quest.slot.1'] = SaveCodec.encode(state);
      GameState saved() => SaveCodec.decode(store.values['visa_quest.slot.1']!);
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      Future<void> tap(String text, [double delta = 120]) async {
        await tester.scrollUntilVisible(
          find.text(text),
          delta,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      // The title sits on a dark panel, so it has to be light.
      final title = tester.widget<Text>(
        find.textContaining('Yolculuğunu planla'),
      );
      expect(title.style!.color!.computeLuminance(), greaterThan(.7));

      await tap('Aktarmalı');
      await tap('Bileti ve odayı ayırt');
      expect(saved().trip!.plan.flight.name, 'connecting');

      // Events drawn on the way only pause the clock.
      for (var i = 0; i < 12 && saved().day < saved().trip!.departDay; i++) {
        final s = saved();
        if (s.activeEvent != null) {
          s.activeEvent = null;
          s.day = s.trip!.departDay;
          store.values['visa_quest.slot.1'] = SaveCodec.encode(s);
          break;
        }
        await tester.tap(find.text('Sonraki önemli gün'));
        await tester.pumpAndSettle();
      }
      await tester.pumpWidget(const SizedBox());
      final ads = _Ads();
      await tester.pumpWidget(
        VisaQuest(
          ads: ads,
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      for (var i = 0; i < 3; i++) {
        final engine = GameEngine(saved());
        final choice = engine.moment!.choices.last;
        // No advert in the middle of the trip.
        expect(ads.breaks, 0);
        await tap(choice.text.tr);
      }
      // One on the way home.
      expect(ads.breaks, 1);
      expect(saved().trip, isNull);
      expect(find.text('Yolculuk tamamlandı'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
