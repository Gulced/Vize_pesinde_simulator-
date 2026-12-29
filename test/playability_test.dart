import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

/// Does only what the on-screen hint says, taking the first free event choice.
void _followAdvice(GameEngine g) {
  final s = g.state;
  final id = 'd${s.day}';
  switch (g.advice) {
    case Advice.event:
      final event = g.events.find(s.activeEvent!);
      g.resolve(event.choices.firstWhere((c) => c.isFree).id);
    case Advice.attend:
      g.submit();
    case Advice.plan:
      g.beginJourney(g.route);
    case Advice.rest:
      g.decide(ActionId.rest, id);
      g.advance();
    case Advice.earn:
      g.decide(ActionId.overtime, id);
      g.advance();
    case Advice.prepare:
      g.decide(ActionId.prepare, id);
      g.advance();
    case Advice.book:
      if (!g.decide(ActionId.earlyAppointment, id)) g.advance();
    case Advice.wait:
      g.advanceToNext();
  }
}

void main() {
  final routes = RouteCatalog.fromJson(_read('routes'));
  final people = CharacterCatalog.fromJson(_read('characters'));
  final events = EventCatalog.fromJson(_read('events'));

  test('following the hint wins on every character and route', () {
    final slow = <String>[];
    for (final person in people.characters) {
      for (final route in routes.routes) {
        for (var seed = 1; seed <= 10; seed++) {
          final state = GameState()
            ..seed = seed * 7919
            ..routeId = route.id
            ..balance = person.balance
            ..monthlyIncome = person.income
            ..monthlyExpenses = person.expenses;
          final g = GameEngine(state, route, events);
          var steps = 0;
          while (g.approvals < 3 && steps++ < 1500 && state.day < 540) {
            _followAdvice(g);
          }
          if (g.approvals < 3) {
            slow.add('${person.id}/${route.id}/$seed: ${g.approvals}');
          }
        }
      }
    }
    expect(slow, isEmpty);
  });
}
