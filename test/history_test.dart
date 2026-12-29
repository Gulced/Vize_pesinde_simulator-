import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  final routes = RouteCatalog.fromJson(_read('routes'));

  test('a sample is kept for the start and for every week', () {
    final g = GameEngine(GameState()..balance = 500);
    for (var i = 0; i < 15; i++) {
      g.advance();
    }
    expect([for (final s in g.state.samples) s.day], [1, 8, 15]);
    expect(g.state.samples.first.balance, 500);
  });

  test('a long career keeps only the latest samples', () {
    final g = GameEngine();
    for (var i = 0; i < 7 * (maxSamples + 20); i++) {
      g.advance();
    }
    expect(g.state.samples.length, maxSamples);
    expect(g.state.samples.last.day, greaterThan(7 * maxSamples));
  });

  test('samples are saved; older saves start without any', () {
    final state = GameState()
      ..day = 9
      ..samples.add(const Sample(1, 700, 20, 35));
    final copy = SaveCodec.decode(SaveCodec.encode(state)).samples.single;
    expect(
      [copy.day, copy.balance, copy.stress, copy.readiness],
      [1, 700, 20, 35],
    );

    final old = SaveCodec.encode(GameState())
        .replaceFirst('"version":12', '"version":8')
        .replaceFirst('"samples":[],', '');
    expect(SaveCodec.decode(old).samples, isEmpty);
    expect(
      () => SaveCodec.decode(
        SaveCodec.encode(state).replaceFirst('[1,700,20,35]', '[50,700,20,35]'),
      ),
      throwsFormatException,
    );
  });

  test('applications are filed under the country they were made for', () {
    final g = GameEngine(
      GameState()
        ..balance = 5000
        ..day = 40,
      routes.find('italy'),
    );
    g.state.history.add(const HistoryEntry(10, 'rejected', 30));
    g.state.applied = true;
    g.state.appointmentDay = 20;
    expect(g.beginJourney(routes.find('japan')), isTrue);
    g.state.history.add(const HistoryEntry(40, 'approved', 95));

    expect([for (final e in g.applicationsTo('italy')) e.amount], [30]);
    expect([for (final e in g.applicationsTo('japan')) e.amount], [95]);
    expect(g.applicationsTo('canada'), isEmpty);
  });

  test('fee and wait are traced over the news periods so far', () {
    final g = GameEngine(GameState()..day = 200, routes.find('italy'));
    final trend = g.quoteTrend(routes.find('japan'));
    expect(trend.length, 8);
    expect(trend.last.$1, 197);
    final there = GameEngine(g.state, routes.find('japan'));
    expect((trend.last.$2, trend.last.$3), (there.fee, there.waitDays));
  });

  testWidgets('a country page and the history charts open from the game', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore(),
        catalog: routes,
        characters: CharacterCatalog.fromJson(_read('characters')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byTooltip('Rota ayrıntıları'),
      80,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.byTooltip('Rota ayrıntıları'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Rota ayrıntıları'));
    await tester.pumpAndSettle();
    final page = find.byType(Scrollable).last;
    for (final text in [
      'Gerekli belgeler',
      'Senin geçmişin',
      'Randevu yoğunluğu',
    ]) {
      await tester.scrollUntilVisible(find.text(text), 80, scrollable: page);
    }
    expect(tester.takeException(), isNull);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Karakter'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Geçmiş grafikleri'),
      80,
      scrollable: find.byType(Scrollable).first,
    );
    expect(tester.takeException(), isNull);
  });
}
