import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';

import 'support.dart';

final _routes = RouteCatalog.fromJson(
  File('assets/data/routes.json').readAsStringSync(),
);

GameEngine _engine([void Function(GameState s)? set, String route = 'italy']) {
  final state = GameState()..balance = 900;
  set?.call(state);
  return GameEngine(state, _routes.find(route));
}

void _fill(GameEngine g) {
  for (final paper in g.requiredPapers) {
    g.state.papers[paper.id] = g.state.day;
  }
}

void main() {
  test('an empty file has no chance; a full one is high but never certain', () {
    final g = _engine();
    expect(g.chance, 0);
    _fill(g);
    expect(g.chance, inInclusiveRange(75, 97));
  });

  test('every paper raises the chance', () {
    final g = _engine();
    var before = 0;
    for (final paper in g.requiredPapers) {
      g.state.papers[paper.id] = 1;
      expect(g.chance, greaterThan(before), reason: paper.id);
      before = g.chance;
    }
  });

  test('money, work and past results move it, and each is listed', () {
    int of(void Function(GameState) set) => _engine(set).chanceFor(score: 90);
    final plain = of((_) {});
    expect(of((s) => s.balance = 5000), greaterThan(plain));
    expect(of((s) => s.balance = 100), lessThan(plain));
    expect(of((s) => s.performance = 90), greaterThan(plain));
    expect(
      of((s) => s.history.add(const HistoryEntry(1, 'rejected', 10))),
      lessThan(plain),
    );
    expect(
      of((s) => s.history.add(const HistoryEntry(1, 'approved', 95))),
      greaterThan(plain),
    );
    final g = _engine((s) => s.balance = 5000);
    expect(g.factors(score: 90).map((f) => f.$1), contains(Factor.savings));
    expect(
      g.factors(score: 90).fold(0, (sum, f) => sum + f.$2),
      g.chanceFor(score: 90),
    );
  });

  test('countries differ, and looks never matter', () {
    final chances = {
      for (final route in _routes.routes)
        _engine(null, route.id).chanceFor(score: 90),
    };
    expect(chances.length, greaterThan(1));
    final changed = _engine((s) {
      s.look['skin'] = 5;
      s.look['hair'] = 6;
      s.characterName = 'Başka';
    });
    expect(changed.chanceFor(score: 90), _engine().chanceFor(score: 90));
  });

  test('countries stay apart even for a comfortable applicant', () {
    final chances = [
      for (final route in _routes.routes)
        _engine((s) {
          s.balance = 6000;
          s.performance = 90;
          s.monthlyIncome = 1600;
        }, route.id).chanceFor(score: 100),
    ]..sort();
    expect(chances.toSet().length, greaterThanOrEqualTo(4));
    expect(chances.last - chances.first, greaterThanOrEqualTo(10));
  });

  test('the verdict is drawn from the chance and cannot be rerolled', () {
    var approved = 0, other = 0;
    for (var seed = 1; seed <= 200; seed++) {
      String? sit() {
        final g = _engine((s) {
          s.seed = seed * 7919;
          s.appointmentDay = 1;
        });
        _fill(g);
        return attend(g);
      }

      final result = sit();
      expect(sit(), result);
      result == 'approved' ? approved++ : other++;
      expect(result, isNot('rejected'), reason: 'a full file is never refused');
    }
    expect(approved, inInclusiveRange(150, 195));
    expect(other, greaterThan(0));
  });
}
