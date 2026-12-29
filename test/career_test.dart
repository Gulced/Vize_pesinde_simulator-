import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/people.dart';

void _until(GameEngine g, int day) {
  while (g.state.day < day) {
    g.state.activeEvent = null;
    g.advance();
  }
}

void main() {
  test('leave comes once a year, carrying at most three days over', () {
    for (final (difficulty, grant) in [
      (Difficulty.relaxed, 12),
      (Difficulty.balanced, 10),
      (Difficulty.realistic, 8),
    ]) {
      final g = GameEngine(GameState()..difficulty = difficulty);
      _until(g, 360);
      expect(g.state.leave, 8, reason: 'no monthly accrual');
      _until(g, 361);
      expect(g.state.leave, grant + 3, reason: difficulty.name);
      expect(g.state.history.any((e) => e.key == 'newYear'), isTrue);
    }
  });

  test('chapters ask for more cities each year', () {
    final g = GameEngine();
    expect((g.year, g.cityTarget), (1, 1));
    g.state.day = 361;
    expect((g.year, g.cityTarget), (2, 3));
    g.state.day = 1500;
    expect((g.year, g.cityTarget), (3, 5));
  });

  test('a career ends with five cities after a year, or after three years', () {
    final g = GameEngine();
    for (final city in ['italy', 'italy', 'japan', 'france', 'germany']) {
      g.state.history.add(HistoryEntry(1, 'trip:$city', 0));
    }
    expect(g.cities.length, 4);
    g.state.history.add(const HistoryEntry(1, 'trip:canada', 0));
    expect(g.careerOver, isFalse, reason: 'at least twelve months');
    g.state.day = 361;
    expect(g.careerOver, isTrue);
    expect(g.careerWon, isTrue);

    final slow = GameEngine(GameState()..day = 1080);
    expect(slow.careerOver, isFalse);
    slow.state.day = 1081;
    expect((slow.careerOver, slow.careerWon), (true, false));
  });

  test('the manager grants an extra day only once a year', () {
    final g = GameEngine(GameState()..leave = 1);
    expect(g.lineFor(Person.manager).id, 'leave');
    expect(g.talk(Person.manager, 'trade'), isTrue);
    g.state.day += talkCooldown;
    g.state.leave = 1;
    expect(g.lineFor(Person.manager).id, 'hello');
    g.state.day = 400;
    expect(g.lineFor(Person.manager).id, 'leave');
  });

  test('without leave the hint says when it returns', () {
    final g = GameEngine(GameState()..leave = 0);
    for (final id in g.route.papers) {
      g.state.papers[id] = 1;
    }
    expect(g.advice, Advice.noLeave);
    expect(g.nextLeaveDay, 361);
  });
}
