import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();
final _routes = RouteCatalog.fromJson(_read('routes'));
final _people = CharacterCatalog.fromJson(_read('characters'));

GameEngine _engine(void Function(GameState s) set, [String route = 'italy']) {
  final state = GameState()..balance = 900;
  set(state);
  return GameEngine(state, _routes.find(route));
}

int _points(GameEngine g, Factor factor) => g
    .factors(score: 100)
    .where((p) => p.$1 == factor)
    .fold(0, (sum, p) => sum + p.$2);

void main() {
  test('a salaried job proves more the longer it has lasted', () {
    int at(int months) => _points(
      _engine((s) {
        s.employment = Employment.salaried;
        s.startJob(months);
      }),
      Factor.seniority,
    );
    expect([at(3), at(18), at(48)], [-5, 0, 4]);
  });

  test('students and owners prove it another way', () {
    int of(Employment kind, void Function(GameState) set) => _points(
      _engine((s) {
        s.employment = kind;
        set(s);
      }),
      Factor.profession,
    );
    expect(of(Employment.student, (s) => s.family = 80), 4);
    expect(of(Employment.student, (s) => s.family = 30), -3);
    expect(of(Employment.owner, (s) => s.balance = 5000), 5);
    expect(of(Employment.owner, (s) => s.balance = 300), -2);
    expect(
      _points(
        _engine((s) => s.employment = Employment.student),
        Factor.seniority,
      ),
      0,
    );
  });

  test('every route has its own condition, met or not', () {
    expect(
      {for (final r in _routes.routes) r.condition}.length,
      _routes.routes.length,
    );
    void both(
      String route,
      void Function(GameState) good,
      void Function(GameState) bad,
    ) {
      final met = _engine(good, route), missed = _engine(bad, route);
      expect(met.conditionMet, isTrue, reason: route);
      expect(missed.conditionMet, isFalse, reason: route);
      expect(
        _points(met, Factor.condition),
        greaterThan(_points(missed, Factor.condition)),
        reason: route,
      );
    }

    both('italy', (s) => s.balance = 5000, (s) => s.balance = 300);
    both('germany', (s) => s.startJob(30), (s) => s.startJob(6));
    both('france', (s) => s.papers['bank'] = 1, (s) {});
    both(
      'japan',
      (s) {},
      (s) => s.history.add(const HistoryEntry(1, 'rejected', 20)),
    );
    both('uk', (s) => s.leave = 8, (s) => s.leave = 3);
    both(
      'usa',
      (s) => s.history.add(const HistoryEntry(1, 'approved', 90)),
      (s) {},
    );
    both('canada', (s) => s.family = 80, (s) => s.family = 20);
  });

  test('taking a new job starts the seniority again', () {
    final events = EventCatalog.fromJson(_read('events'));
    final g = GameEngine(
      GameState()
        ..day = 100
        ..activeEvent = 'job_offer',
      _routes.find('italy'),
      events,
    );
    g.state.startJob(40);
    expect(g.resolve('move'), isTrue);
    expect(g.tenureMonths, 0);
  });

  test('characters bring their job, and it is saved', () {
    expect({
      for (final c in _people.characters) c.employment,
    }, Employment.values.toSet());
    final state = GameState()
      ..day = 61
      ..employment = Employment.owner
      ..startJob(50);
    final copy = SaveCodec.decode(SaveCodec.encode(state));
    expect(
      (copy.employment, copy.jobStart),
      (Employment.owner, state.jobStart),
    );

    final old = SaveCodec.encode(GameState())
        .replaceFirst('"version":10', '"version":9')
        .replaceFirst(RegExp('"employment":"[a-z]+",'), '')
        .replaceFirst(RegExp('"jobStart":-?[0-9]+,'), '');
    final loaded = SaveCodec.decode(old);
    expect(loaded.employment, Employment.salaried);
    expect(GameEngine(loaded).tenureMonths, 24);
  });
}
