import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';

import 'support.dart';

const _one = '''[{"id":"offer","weight":1,"cooldown":10,"max":2,
"when":{"minDay":3},
"title":{"tr":"Teklif","en":"Offer"},"text":{"tr":"Metin","en":"Text"},
"choices":[
 {"id":"take","label":{"tr":"Al","en":"Take"},"effects":{"balance":100,"stress":5},
  "later":{"days":7,"effects":{"relationship":-10},"text":{"tr":"Sonra","en":"Later"}}},
 {"id":"skip","label":{"tr":"Geç","en":"Skip"},"effects":{}},
 {"id":"pay","label":{"tr":"Öde","en":"Pay"},"effects":{"balance":-5000}}
]}]''';

GameState _untilEvent(GameEngine g) {
  for (var i = 0; i < 400 && g.state.activeEvent == null; i++) {
    g.advance();
  }
  return g.state;
}

void main() {
  final routes = RouteCatalog.fromJson(
    File('assets/data/routes.json').readAsStringSync(),
  );
  final small = EventCatalog.fromJson(_one);
  final full = EventCatalog.fromJson(
    File('assets/data/events.json').readAsStringSync(),
  );

  test('an event pauses time until it is resolved exactly once', () {
    final g = GameEngine(GameState(), null, small);
    final s = _untilEvent(g);
    expect(s.activeEvent, 'offer');
    final day = s.day;
    expect(g.advance(), isFalse);
    expect(s.day, day);
    expect(g.resolve('take'), isTrue);
    expect(g.resolve('take'), isFalse);
    expect(s.balance, 1900);
    expect(s.stress, 25);
    expect(g.advance(), isTrue);
  });

  test('a delayed consequence names the day and choice that caused it', () {
    final g = GameEngine(GameState(), null, small);
    _untilEvent(g);
    final source = g.state.day;
    g.resolve('take');
    for (var i = 0; i < 6; i++) {
      g.advance();
    }
    expect(g.state.relationship, 70);
    g.advance();
    expect(g.state.relationship, 60);
    final entry = g.state.history.firstWhere(
      (e) => e.key == 'followup:offer:take',
    );
    expect(entry.amount, source);
    expect(entry.day, source + 7);
  });

  test('unaffordable choices are refused without changing state', () {
    final g = GameEngine(GameState(), null, small);
    _untilEvent(g);
    expect(g.canChoose('pay'), isFalse);
    expect(g.resolve('pay'), isFalse);
    expect(g.state.balance, 1800);
    expect(g.state.activeEvent, 'offer');
  });

  test('cooldown and maximum occurrences are respected', () {
    final g = GameEngine(GameState(), null, small);
    final days = <int>[];
    for (var i = 0; i < 600; i++) {
      if (g.state.activeEvent != null) {
        days.add(g.state.day);
        g.resolve('skip');
      }
      g.advance();
    }
    expect(days.length, 2);
    expect(days[1] - days[0], greaterThanOrEqualTo(10));
  });

  test('same seed replays identically; a save resumes the same timeline', () {
    List<String> run(int seed, {bool reload = false}) {
      var g = GameEngine(GameState()..seed = seed, null, full);
      for (var i = 0; i < 200; i++) {
        if (reload && i % 17 == 0) {
          g = GameEngine(
            SaveCodec.decode(SaveCodec.encode(g.state)),
            null,
            full,
          );
        }
        final active = g.state.activeEvent;
        if (active != null) {
          g.resolve(full.find(active).choices.firstWhere(g.affordable).id);
        }
        g.advance();
      }
      return [for (final e in g.state.history) '${e.day} ${e.key} ${e.amount}'];
    }

    expect(run(7), run(7));
    expect(run(7, reload: true), run(7));
    expect(run(8), isNot(run(7)));
  });

  test('catalog has at least 30 bilingual events that can never softlock', () {
    expect(full.events.length, greaterThanOrEqualTo(30));
    for (final e in full.events) {
      expect(e.choices.length, greaterThanOrEqualTo(2), reason: e.id);
      expect(e.choices.any((c) => c.isFree), isTrue, reason: e.id);
      expect(e.title.tr, isNot(e.title.en), reason: e.id);
    }
    expect(
      () => EventCatalog.fromJson(_one.replaceAll('"skip"', '"take"')),
      throwsFormatException,
    );
    expect(
      () => EventCatalog.fromJson(_one.replaceAll('"minDay"', '"mnDay"')),
      throwsFormatException,
    );
  });

  test('chains and route conditions point at things that exist', () {
    final ids = {for (final r in routes.routes) r.id};
    var chains = 0;
    for (final event in full.events) {
      final route = event.when['route'];
      if (route != null) expect(ids, contains(route), reason: event.id);
      final after = event.when['after'] as String?;
      if (after == null) continue;
      final [parent, choice] = after.split(':');
      expect(full.find(parent).choice(choice), isNotNull, reason: event.id);
      chains++;
    }
    expect(chains, greaterThanOrEqualTo(5));
    expect(
      full.events.where((e) => e.when.containsKey('route')).length,
      greaterThanOrEqualTo(5),
    );
  });

  test('four strategies over 100 seeds stay valid and see every event', () {
    final seen = <String>{};
    for (var seed = 1; seed <= 100; seed++) {
      for (var strategy = 0; strategy < 4; strategy++) {
        final route = routes.routes[seed % routes.routes.length];
        final g = GameEngine(
          GameState()
            ..seed = seed
            ..routeId = route.id,
          route,
          full,
        );
        final s = g.state;
        while (s.day < 360) {
          final active = s.activeEvent;
          if (active != null) {
            seen.add(active);
            final open = full.find(active).choices.where(g.affordable).toList();
            final pick = switch (strategy) {
              0 => open.first,
              1 => open.last,
              _ => open[(seed + s.day) % open.length],
            };
            expect(g.resolve(pick.id), isTrue);
          }
          // Planner books early, grinder works overtime, mixed prepares.
          g.decide(switch (strategy) {
            0 => ActionId.earlyAppointment,
            1 => ActionId.overtime,
            2 => s.day.isEven ? ActionId.overtime : ActionId.prepare,
            // A spender: low budget and neglected family.
            _ => ActionId.friends,
          }, 'd${s.day}');
          g.decide(ActionId.rest, 'r${s.day}');
          if (!g.advance()) {
            expect(attend(g), isNotNull, reason: 'stuck on day ${s.day}');
          }
          expect(s.balance, greaterThanOrEqualTo(0));
          expect(s.leave, greaterThanOrEqualTo(0));
          expect(s.energy, inInclusiveRange(0, 100));
          expect(s.stress, inInclusiveRange(0, 100));
          expect(s.relationship, inInclusiveRange(0, 100));
        }
      }
    }
    expect(seen, {for (final e in full.events) e.id});
  });

  test('events are paced: never crowded, never absent for long', () {
    var total = 0;
    for (var seed = 1; seed <= 100; seed++) {
      final g = GameEngine(GameState()..seed = seed * 99991, null, full);
      var last = -10;
      while (g.state.day < 360) {
        final active = g.state.activeEvent;
        if (active != null) {
          expect(g.state.day - last, greaterThanOrEqualTo(3));
          last = g.state.day;
          total++;
          g.resolve(full.find(active).choices.firstWhere(g.affordable).id);
        }
        g.advance();
      }
    }
    // Per 360-day career.
    expect(total / 100, inInclusiveRange(40, 70));
  });

  test('version 3 saves migrate; bad event state is rejected', () {
    final old = SaveCodec.encode(GameState())
        .replaceFirst('"version":10', '"version":3,"documents":0')
        .replaceFirst('"seed":1,', '')
        .replaceFirst('"activeEvent":null,', '');
    expect(SaveCodec.decode(old).seed, 1);
    expect(SaveCodec.decode(old).activeEvent, isNull);
    final bad = SaveCodec.encode(GameState())
        .replaceFirst('"seed":1', '"seed":0');
    expect(() => SaveCodec.decode(bad), throwsFormatException);
  });
}
