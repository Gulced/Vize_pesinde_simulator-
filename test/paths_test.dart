import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/engine/waits.dart';
import 'package:visa_quest/main.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();
final _routes = RouteCatalog.fromJson(_read('routes'));

GameEngine _refused() {
  final state = GameState()
    ..day = 30
    ..balance = 3000
    ..history.add(const HistoryEntry(30, 'rejected', 60));
  return GameEngine(state, _routes.find('italy'));
}

void main() {
  test('a decision that comes back refused leaves the three ways on', () {
    final state = GameState()
      ..day = 30
      ..balance = 3000
      ..review = Review(
        appeal: false,
        result: 'rejected',
        file: 40,
        lost: 0,
        chance: 29,
        weaknesses: const [],
        startedAt: 0,
        readyAt: 1,
      );
    final g = GameEngine(state, _routes.find('italy'));
    expect(g.collect(DateTime(2030)), isNotNull);
    expect(g.state.applied, isFalse);
    expect(g.refused, isTrue);
    expect(g.canAppeal, isTrue);
  });

  group('visa types', () {
    test('each asks for its own papers', () {
      final g = GameEngine(GameState(), _routes.find('germany'));
      expect(g.papers, g.route.papers);
      expect(g.chooseVisa(VisaType.business), isTrue);
      expect(g.papers, contains('invitation'));
      expect(g.chooseVisa(VisaType.family), isTrue);
      expect(g.papers, contains('invitation'));
      expect(g.papers, isNot(contains('reservation')));
      expect(g.requiredPapers.map((p) => p.id), g.papers);
    });

    test('the purpose counts toward the chance', () {
      int points(VisaType type, void Function(GameState) set) {
        final state = GameState()..visaType = type;
        set(state);
        return GameEngine(state, _routes.find('italy'))
            .factors(score: 100)
            .where((p) => p.$1 == Factor.purpose)
            .fold(0, (sum, p) => sum + p.$2);
      }

      expect(points(VisaType.tourist, (s) {}), 0);
      expect(points(VisaType.business, (s) => s.performance = 80), 4);
      expect(points(VisaType.business, (s) => s.performance = 30), -4);
      expect(points(VisaType.family, (s) => s.family = 80), 4);
      expect(
        points(VisaType.study, (s) => s.employment = Employment.student),
        4,
      );
      expect(points(VisaType.study, (s) {}), -6);
    });

    test('the type is fixed once an appointment is booked, and saved', () {
      final g = GameEngine(GameState()..appointmentDay = 9);
      expect(g.chooseVisa(VisaType.business), isFalse);
      final copy = SaveCodec.decode(
        SaveCodec.encode(GameState()..visaType = VisaType.study),
      );
      expect(copy.visaType, VisaType.study);
    });
  });

  group('after a refusal there are several ways on', () {
    test('an appeal costs money and is answered two weeks later', () {
      final g = _refused();
      expect(g.canAppeal, isTrue);
      final before = g.state.balance;
      expect(g.appeal(), isTrue);
      expect(g.state.balance, before - g.appealFee);
      expect(g.canAppeal, isFalse);
      expect(g.state.appealDay, 44);
      final saved = SaveCodec.decode(SaveCodec.encode(g.state));
      expect(saved.appealDay, 44);
      while (g.state.appealDay != null) {
        g.state.activeEvent = null;
        expect(g.advance(), isTrue);
      }
      expect(g.state.day, 44);
      final answer = g.state.history.lastWhere(
        (e) => e.key == 'approved' || e.key == 'appealLost',
      );
      expect(g.state.applied, answer.key == 'approved');
    });

    test('or another country, keeping the story', () {
      final g = _refused();
      expect(g.beginJourney(_routes.find('france')), isTrue);
      expect(g.state.routeId, 'france');
      expect(g.canAppeal, isFalse);
    });

    testWidgets('the overview shows the fork', (tester) async {
      final store = playedStore()
        ..values['visa_quest.slot.1'] = SaveCodec.encode(_refused().state);
      await tester.pumpWidget(
        VisaQuest(
          store: store,
          catalog: _routes,
          characters: CharacterCatalog.fromJson(_read('characters')),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Yol ayrımı'), findsOneWidget);
      expect(find.text('İtiraz et'), findsOneWidget);
      expect(find.text('Başka ülke dene'), findsOneWidget);
    });
  });

  testWidgets('the answer to an appeal arrives in an envelope', (tester) async {
    final state = _refused().state
      ..appealDay = 31
      ..appealScore = 60;
    final store = playedStore()
      ..values['visa_quest.slot.1'] = SaveCodec.encode(state);
    await tester.pumpWidget(
      VisaQuest(
        store: store,
        catalog: _routes,
        characters: CharacterCatalog.fromJson(_read('characters')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('+1 gün'));
    await tester.pumpAndSettle();
    expect(find.text('Zarfı aç'), findsOneWidget);
    await tester.tap(find.text('Zarfı aç'));
    await tester.pumpAndSettle();
    // There was no interview, so no interview arithmetic.
    expect(find.textContaining('görüşme −'), findsNothing);
  });

  test('the passport collects a stamp for each visa and each entry', () {
    final g = GameEngine(GameState(), _routes.find('italy'));
    expect(g.stamps, isEmpty);
    g.state.history.addAll(const [
      HistoryEntry(20, 'approved', 90),
      HistoryEntry(40, 'trip:italy', 0),
    ]);
    expect(g.stamps, [('italy', 20, false), ('italy', 40, true)]);
  });
}
