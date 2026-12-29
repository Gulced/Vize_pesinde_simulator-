import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';

import 'package:visa_quest/engine/trip.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

/// Does only what the on-screen hint says, taking the first free event choice.
void _followAdvice(GameEngine g) {
  final s = g.state;
  final id = 'd${s.day}';
  switch (g.advice) {
    case Advice.noLeave:
      g.advanceToNext();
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
    case Advice.review:
      g.advanceToNext();
  }
}

/// Follows the hint, takes a short cheap trip after each approval and then
/// applies somewhere new.
void _pursueCareer(GameEngine g, RouteCatalog routes) {
  if (g.advice != Advice.plan) return _followAdvice(g);
  const plan = TripPlan(
    departure: Departure.later,
    length: 3,
    flight: Flight.connecting,
    stay: Stay.hostel,
  );
  if (g.canPlanTrip && !g.cities.contains(g.state.routeId)) {
    if (g.bookTrip(plan)) return;
    g.decide(ActionId.overtime, 'trip${g.state.day}');
    g.advance();
    return;
  }
  if (g.state.trip != null) {
    g.advanceToNext();
    return;
  }
  final next = routes.routes.firstWhere(
    (r) => !g.cities.contains(r.id),
    orElse: () => routes.routes.first,
  );
  g.beginJourney(next);
}

double _mean(List<int> days) => days.fold(0, (a, b) => a + b) / days.length;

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
            ..leave = difficulty.startingLeave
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
        _mean(campaigns(difficulty, limit)),
    ];
    // ignore: avoid_print
    print('average days to three approvals: $average');
    expect(average[1], greaterThan(average[0] * 1.3));
    expect(average[2], greaterThan(average[1] * 1.05));
  });

  test('a whole career takes one to three years on every level', () {
    final length = <double>[];
    for (final difficulty in Difficulty.values) {
      final days = <int>[];
      var lost = 0;
      for (final person in people.characters) {
        for (var seed = 1; seed <= 20; seed++) {
          final state = GameState()
            ..difficulty = difficulty
            ..seed = seed * 7919
            ..leave = difficulty.startingLeave
            ..balance = difficulty.startingBalance(person.balance)
            ..monthlyIncome = person.income
            ..monthlyExpenses = person.expenses;
          final g = GameEngine(state, routes.find('italy'), events);
          var steps = 0;
          while (!g.careerOver && steps++ < 5000) {
            _pursueCareer(g, routes);
          }
          expect(g.careerOver, isTrue, reason: 'stuck on day ${state.day}');
          g.careerWon ? days.add(state.day) : lost++;
        }
      }
      final average = days.fold(0, (a, b) => a + b) / days.length;
      // ignore: avoid_print
      print('${difficulty.name}: won ${days.length}, lost $lost, day $average');
      length.add(average);
      expect(average, greaterThan(yearDays));
      expect(days.length, greaterThanOrEqualTo(difficulty.index < 2 ? 90 : 60));
    }
    // Relaxed and balanced have to feel like different games.
    expect(length[1], greaterThan(length[0] * 1.15));
    expect(length[2], greaterThan(length[1] * 1.1));
  });
}
