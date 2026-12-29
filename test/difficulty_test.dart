import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/save_codec.dart';

GameEngine _at(Difficulty d) => GameEngine(
  GameState()
    ..difficulty = d
    ..balance = 5000,
);

void main() {
  test('one missing paper costs far less chance on relaxed', () {
    final chances = [
      for (final d in Difficulty.values) _at(d).chanceFor(score: 83),
    ];
    expect(chances[0], greaterThanOrEqualTo(80));
    expect(chances[1], lessThan(70));
    expect(chances[2], lessThan(chances[1]));
  });

  test('relaxed starts with more leave and waits less', () {
    expect([for (final d in Difficulty.values) d.startingLeave], [16, 8, 8]);
    final waits = [for (final d in Difficulty.values) _at(d).waitDays];
    expect(waits, [8, 14, 14]);
  });

  test('money and validity tighten with difficulty', () {
    final levels = Difficulty.values.map(_at).toList();
    expect([for (final g in levels) g.fee], [200, 250, 312]);
    expect(
      [for (final d in Difficulty.values) d.startingBalance(1800)],
      [1800, 1170, 810],
    );
    expect([for (final g in levels) g.expenses], [585, 715, 910]);
    expect([for (final g in levels) g.rules.overtimePay], [200, 150, 130]);
    for (final g in levels) {
      g.prepare('bank', 'b');
    }
    expect([for (final g in levels) g.expiresOn('bank')], [46, 31, 25]);
  });

  test('a paper that lapses before the appointment can be renewed', () {
    final g = _at(Difficulty.balanced);
    g.prepare('bank', 'a');
    g.advance();
    expect(g.canPrepare('bank'), isFalse);
    g.state.appointmentDay = 40;
    expect(g.canPrepare('bank'), isTrue);
  });

  test('difficulty is saved; older saves play as balanced', () {
    final state = GameState()..difficulty = Difficulty.realistic;
    expect(
      SaveCodec.decode(SaveCodec.encode(state)).difficulty,
      Difficulty.realistic,
    );
    final old = SaveCodec.encode(state)
        .replaceFirst('"version":12', '"version":5')
        .replaceFirst('"difficulty":"realistic",', '');
    expect(SaveCodec.decode(old).difficulty, Difficulty.balanced);
  });
}
