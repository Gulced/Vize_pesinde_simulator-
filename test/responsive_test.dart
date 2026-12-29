import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/engine/waits.dart';
import 'package:visa_quest/main.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();
final _routes = RouteCatalog.fromJson(_read('routes'));

/// Points, with the top and bottom the system keeps for itself. iPhones are
/// portrait only; iPads turn and can share the screen.
const _screens = {
  'iPhone SE (1st)': (Size(320, 568), 20.0, 0.0),
  'iPhone SE': (Size(375, 667), 20.0, 0.0),
  'iPhone mini': (Size(375, 812), 50.0, 34.0),
  'iPhone': (Size(390, 844), 47.0, 34.0),
  'iPhone Pro': (Size(402, 874), 62.0, 34.0),
  'iPhone Pro Max': (Size(440, 956), 62.0, 34.0),
  'iPad mini': (Size(744, 1133), 24.0, 20.0),
  'iPad mini landscape': (Size(1133, 744), 24.0, 20.0),
  'iPad': (Size(820, 1180), 24.0, 20.0),
  'iPad landscape': (Size(1180, 820), 24.0, 20.0),
  'iPad 13': (Size(1032, 1376), 24.0, 20.0),
  'iPad 13 landscape': (Size(1376, 1032), 24.0, 20.0),
  'iPad split third': (Size(375, 1032), 24.0, 20.0),
  'iPad split half': (Size(678, 1032), 24.0, 20.0),
};

GameEngine _waiting() {
  final g = GameEngine(
    GameState()
      ..day = 20
      ..appointmentDay = 20,
    _routes.find('italy'),
  );
  g.startInterview();
  while (g.state.interview != null) {
    g.answer(
      g.question!.answers.first.id,
      wait: const Duration(minutes: 10),
      now: DateTime.now(),
    );
  }
  return g;
}

void main() {
  for (final MapEntry(key: name, value: (size, top, bottom))
      in _screens.entries) {
    // 1.3 is the largest step of the ordinary Dynamic Type slider and then one.
    for (final scale in [1.0, 1.3]) {
      testWidgets('every tab fits $name at ${scale}x text', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        tester.view.padding = FakeViewPadding(top: top, bottom: bottom);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);
        await tester.pumpWidget(
          VisaQuest(
            store: playedStore()
              ..values['visa_quest.slot.1'] = SaveCodec.encode(
                _waiting().state,
              ),
            catalog: _routes,
            characters: CharacterCatalog.fromJson(_read('characters')),
            events: EventCatalog.fromJson(_read('events')),
            waits: Waits.standard,
          ),
        );
        await tester.pumpAndSettle();
        for (final tab in [
          'Genel',
          'Belgeler',
          'Takvim',
          'Karakter',
          'Çevre',
        ]) {
          await tester.tap(find.text(tab).last);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: tab);
          // Walk to the end so that lazily built cards are laid out too.
          final list = find.byType(ListView).first;
          for (var i = 0; i < 12; i++) {
            await tester.drag(list, Offset(0, -size.height / 2));
            await tester.pump();
            expect(tester.takeException(), isNull, reason: tab);
          }
          await tester.pumpAndSettle();
        }
      });
    }
  }

  for (final MapEntry(key: name, value: (size, top, bottom))
      in _screens.entries) {
    testWidgets('the title page and an interview fit $name', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      tester.view.padding = FakeViewPadding(top: top, bottom: bottom);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final counter = GameEngine(
        GameState()
          ..day = 20
          ..appointmentDay = 20,
        _routes.find('italy'),
      )..startInterview();
      await tester.pumpWidget(
        VisaQuest(
          intro: true,
          store: playedStore()
            ..values['visa_quest.slot.1'] = SaveCodec.encode(counter.state),
          catalog: _routes,
          characters: CharacterCatalog.fromJson(_read('characters')),
          events: EventCatalog.fromJson(_read('events')),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'title page');
      await tester.tap(find.text('Anladım, başla'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'interview');
    });
  }
}
