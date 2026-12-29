// Writes saves that stop on a given screen, for looking at it by hand:
// `OUT=/some/dir flutter test tool/make_saves_test.dart`.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/engine/trip.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  test('write screen saves', () {
    final out = Platform.environment['OUT'];
    if (out == null) return;
    final routes = RouteCatalog.fromJson(_read('routes'));
    final person = CharacterCatalog.fromJson(_read('characters')).find('priya');
    final events = EventCatalog.fromJson(_read('events'));
    final state = GameState()
      ..difficulty = Difficulty.relaxed
      ..seed = 7919
      ..characterName = person.name
      ..look.addAll(person.look)
      ..balance = 4000
      ..monthlyIncome = person.income
      ..monthlyExpenses = person.expenses;
    final g = GameEngine(state, routes.find('italy'), events);
    void keep(String name) =>
        File('$out/$name.json').writeAsStringSync(SaveCodec.encode(state));

    // Follows the hint until the wanted advice shows up.
    void until(bool Function() done) {
      for (var i = 0; i < 2000 && !done(); i++) {
        switch (g.advice) {
          case Advice.event:
            final event = g.events.find(state.activeEvent!);
            g.resolve(event.choices.firstWhere((c) => c.isFree).id);
          case Advice.prepare:
            g.decide(ActionId.prepare, 'd${state.day}');
            g.advance();
          case Advice.book:
            if (!g.decide(ActionId.earlyAppointment, 'd${state.day}')) {
              g.advance();
            }
          case Advice.rest:
            g.decide(ActionId.rest, 'd${state.day}');
            g.advance();
          case Advice.earn:
            g.decide(ActionId.overtime, 'd${state.day}');
            g.advance();
          default:
            g.advanceToNext();
        }
      }
      expect(done(), isTrue);
    }

    until(() => state.activeEvent != null);
    keep('event');
    until(() => g.advice == Advice.attend);
    keep('interview');
    expect(g.startInterview(), isTrue);
    while (state.interview != null) {
      g.answer(
        g.question!.answers
            .reduce((a, b) => g.penaltyFor(a) <= g.penaltyFor(b) ? a : b)
            .id,
      );
    }
    expect(g.canPlanTrip, isTrue);
    keep('planner');
    expect(
      g.bookTrip(
        const TripPlan(
          departure: Departure.soon,
          length: 3,
          flight: Flight.direct,
          stay: Stay.hotel,
        ),
      ),
      isTrue,
    );
    until(() => g.moment != null);
    keep('moment');
  });
}
