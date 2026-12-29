import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/interview.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/engine/trip.dart';

GameEngine _approved() => GameEngine(
  GameState()
    ..balance = 3000
    ..day = 20
    ..appointmentDay = 20
    ..applied = true
    ..history.add(const HistoryEntry(20, 'approved', 100)),
);

const _plan = TripPlan(
  departure: Departure.soon,
  length: 3,
  flight: Flight.direct,
  stay: Stay.hotel,
);

/// Lives the trip, always taking the free choice.
void _travel(GameEngine g) {
  while (g.travelling) {
    final free = g.moment!.choices.lastWhere((c) => g.canTake(c.id));
    expect(g.take(free.id), isTrue);
  }
}

void main() {
  test('only an unused approval can be planned', () {
    expect(GameEngine().canPlanTrip, isFalse);
    final g = _approved();
    expect(g.canPlanTrip, isTrue);
    expect(g.bookTrip(_plan), isTrue);
    expect(g.canPlanTrip, isFalse);
    expect(g.bookTrip(_plan), isFalse);
    expect(g.beginJourney(g.route), isFalse);
  });

  test('price follows the choices and is paid on booking', () {
    final g = _approved();
    int price(Departure d, int length, Flight f, Stay s) =>
        g.tripPrice(TripPlan(departure: d, length: length, flight: f, stay: s));
    final base = price(Departure.soon, 3, Flight.direct, Stay.hotel);
    expect(
      price(Departure.later, 3, Flight.direct, Stay.hotel),
      lessThan(base),
    );
    expect(
      price(Departure.soon, 3, Flight.connecting, Stay.hostel),
      lessThan(base),
    );
    expect(
      price(Departure.soon, 5, Flight.direct, Stay.hotel),
      greaterThan(base),
    );
    g.bookTrip(_plan);
    expect(g.state.balance, 3000 - base);
  });

  test('booking needs money, leave, and a close friend for a free bed', () {
    final g = _approved()..state.balance = 10;
    expect(g.canBook(_plan), isFalse);
    g.state
      ..balance = 3000
      ..leave = 2;
    expect(g.canBook(_plan), isFalse);
    g.state.leave = 8;
    const couch = TripPlan(
      departure: Departure.soon,
      length: 3,
      flight: Flight.direct,
      stay: Stay.friend,
    );
    expect(g.canBook(couch), isFalse);
    g.state.friend = 80;
    expect(g.canBook(couch), isTrue);
  });

  test('departure day holds the clock until the trip is lived', () {
    final g = _approved()..bookTrip(_plan);
    while (g.advanceToNext() && !g.travelling) {
      if (g.state.activeEvent != null) break;
    }
    g.state.activeEvent = null;
    expect(g.state.day, g.state.trip!.departDay);
    expect(g.advance(), isFalse);
    expect(g.decide(ActionId.rest, 'x'), isFalse);
    _travel(g);
    expect(g.state.trip, isNull);
    expect(g.state.day, 25 + 3);
    expect(g.state.leave, 5);
    expect(g.trips, 1);
    expect(g.canPlanTrip, isFalse);
    expect(g.beginJourney(g.route), isTrue);
  });

  test('a trip survives a save half way', () {
    final g = _approved()..bookTrip(_plan);
    g.state.day = g.state.trip!.departDay;
    g.take(g.moment!.choices.last.id);
    final loaded = SaveCodec.decode(SaveCodec.encode(g.state));
    expect(loaded.trip!.moment, 1);
    expect(loaded.trip!.plan.stay, Stay.hotel);
    final again = GameEngine(loaded);
    expect(again.moment!.id, g.moment!.id);
    _travel(again);
    expect(again.trips, 1);
  });

  test('the interview knows whether you really travelled', () {
    final question = InterviewQuestion.find('history')!;
    final g = _approved();
    expect(g.penaltyFor(question.answer('returned')!), 20);
    expect(g.penaltyFor(question.answer('first')!), 0);
    g.bookTrip(_plan);
    g.state.day = g.state.trip!.departDay;
    _travel(g);
    expect(g.penaltyFor(question.answer('returned')!), 0);
    expect(g.penaltyFor(question.answer('first')!), 20);
  });
}
