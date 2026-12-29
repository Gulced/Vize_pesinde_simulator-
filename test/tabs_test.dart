import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/storage/key_value_store.dart';
import 'package:visa_quest/ui/creator.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  for (final size in [const Size(320, 568), const Size(1024, 768)]) {
    testWidgets('every tab draws in both languages at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final store = MemoryStore();
      // A busy career so lists, warnings and pending results all render.
      final game = GameEngine(GameState()..balance = 3000);
      game.decide(ActionId.earlyAppointment, 'a');
      game.advance();
      game.prepare('bank', 'b');
      store.values['visa_quest.slot.1'] = SaveCodec.encode(game.state);
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: RouteCatalog.fromJson(_read('routes')),
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      for (final language in ['tr', 'en']) {
        final labels = language == 'tr'
            ? ['Belgeler', 'Takvim', 'Karakter', 'Çevre', 'Genel']
            : ['Documents', 'Calendar', 'Character', 'People', 'Overview'];
        for (final label in labels) {
          await tester.tap(find.text(label).last);
          await tester.pumpAndSettle();
          await tester.drag(find.byType(ListView), const Offset(0, -2000));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: '$language $label');
        }
        if (language == 'tr') {
          await tester.tap(find.text('English'));
          await tester.pumpAndSettle();
        }
      }
    });
  }

  testWidgets('creator limits trait points and returns the choices', (
    tester,
  ) async {
    final store = MemoryStore();
    await tester.pumpWidget(
      VisaQuest(
        store: store,
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
        events: EventCatalog.empty,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Yeni kariyer başlat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Değiştir'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('İtalya · Roma').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deniz'));
    await tester.pumpAndSettle();
    expect(find.byType(CharacterCreator), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Ada');
    await tester.scrollUntilVisible(
      find.text('Gerçekçi'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Gerçekçi'));
    await tester.pump();
    expect(find.textContaining('gerçek vize sonucunu'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byTooltip('Ten +'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byTooltip('Ten +'));
    await tester.scrollUntilVisible(
      find.byTooltip('Dayanıklılık +'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    // All six points are spent, so one must be freed before adding.
    await tester.tap(find.byTooltip('Organizasyon −'));
    await tester.pump();
    await tester.tap(find.byTooltip('Dayanıklılık +'));
    await tester.pump();
    await tester.tap(find.byTooltip('Dayanıklılık +'));
    await tester.pump();
    await tester.tap(find.text('Kariyere başla'));
    await tester.pumpAndSettle();
    final saved = SaveCodec.decode(store.values['visa_quest.slot.1']!);
    expect(saved.characterName, 'Ada');
    expect(saved.difficulty, Difficulty.realistic);
    expect(saved.look['skin'], 2);
    expect(saved.traits, {'organisation': 1, 'communication': 2, 'stamina': 3});
  });
}
