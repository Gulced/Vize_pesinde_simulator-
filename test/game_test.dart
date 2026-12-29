import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';

import 'support.dart';

void main() {
  test('decision is atomic and cannot repeat', () {
    final g = GameEngine();
    expect(g.decide(ActionId.prepare, 'a'), isTrue);
    expect(g.state.balance, 1710);
    expect(g.readiness, 17);
    g.advance();
    expect(g.decide(ActionId.prepare, 'a'), isFalse);
    expect(g.state.balance, 1710);
  });
  test('leave causes a traceable consequence exactly seven days later', () {
    final g = GameEngine();
    expect(g.decide(ActionId.earlyAppointment, 'leave'), isTrue);
    for (var i = 0; i < 6; i++) {
      g.advance();
    }
    expect(g.state.relationship, 70);
    g.advance();
    expect(g.state.relationship, 64);
    expect(g.state.history.last.amount, 1);
  });
  test('advance stops for appointment; outcome depends on preparation', () {
    final g = GameEngine();
    for (var i = 0; i < 6; i++) {
      g.decide(ActionId.prepare, 'p$i');
      g.advance();
    }
    g.decide(ActionId.earlyAppointment, 'a');
    for (var i = 0; i < 14; i++) {
      expect(g.advance(), isTrue);
    }
    expect(g.advance(), isFalse);
    expect(attend(g), 'approved');
    expect(attend(g), isNull);
    expect(g.advance(), isTrue);
  });
  test('one action per day prevents unlimited earnings', () {
    final g = GameEngine();
    expect(g.decide(ActionId.overtime, 'a'), isTrue);
    expect(g.decide(ActionId.overtime, 'b'), isFalse);
    expect(g.state.balance, 1950);
  });
}
