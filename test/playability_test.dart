import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

/// Does only what the on-screen hint says, taking the first free event choice.
void _followAdvice(GameEngine g) {
  final s = g.state;
  final id = 'd${s.day}';
  switch (g.advice) {
    case Advice.travel:
      g.take(g.moment!.choices.last.id);
    case Advice.event:
      final event = g.events.find(s.activeEvent!);
      g.resolve(event.choices.firstWhere((c) => c.isFree).id);
    case Advice.attend:
      attend(g);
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

  /// Days a hint-following player needs for three approvals.
  List<int> campaigns(Difficulty difficulty, int limit) {
    final days = <int>[];
    final slow = <String>[];
    for (final person in people.characters) {
      for (final route in routes.routes) {
        for (var seed = 1; seed <= 10; seed++) {
          final state = GameState()
            ..difficulty = difficulty
            ..seed = seed * 7919
            ..routeId = route.id
            ..balance = difficulty.startingBalance(person.balance)
            ..monthlyIncome = person.income
            ..monthlyExpenses = person.expenses;
          final g = GameEngine(state, route, events);
          var steps = 0;
          while (g.approvals < 3 && steps++ < 3000 && state.day < limit) {
            _followAdvice(g);
          }
          if (g.approvals < 3) {
            slow.add('${person.id}/${route.id}/$seed: ${g.approvals}');
          }
          days.add(state.day);
        }
      }
    }
    expect(slow, isEmpty, reason: difficulty.name);
    return days;
  }

  test('every level is winnable and each is slower than the last', () {
    final average = [
      for (final (difficulty, limit) in [
        (Difficulty.relaxed, 540),
        (Difficulty.balanced, 720),
        (Difficulty.realistic, 1080),
      ])
        campaigns(difficulty, limit).fold(0, (a, b) => a + b) / 250,
    ];
    // ignore: avoid_print
    print('average days to three approvals: $average');
    expect(average[1], greaterThan(average[0] * 1.1));
    expect(average[2], greaterThan(average[1] * 1.05));
  });
}
