import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/difficulty.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/interview.dart';
import 'package:visa_quest/engine/save_codec.dart';

import 'support.dart';

/// At the counter on appointment day with every required paper.
GameEngine _ready([Difficulty difficulty = Difficulty.balanced]) {
  final g = GameEngine(
    GameState()
      ..difficulty = difficulty
      ..balance = 5000
      ..day = 20
      ..appointmentDay = 20,
  );
  for (final id in g.route.papers) {
    g.state.papers[id] = 20;
  }
  return g;
}

/// The first seed whose draw asks for more papers on a ten-point weakness.
int get seed => List.generate(100, (i) => i + 1).firstWhere(
  (seed) =>
      attend(
        _ready(Difficulty.realistic)
          ..state.fileNote = -10
          ..state.seed = seed,
      ) ==
      'moreDocuments',
);

void main() {
  test('harder levels ask more questions, starting with the purpose', () {
    expect(
      [
        for (final d in Difficulty.values)
          (_ready(d)..startInterview()).state.interview!.questions.length,
      ],
      [2, 3, 4],
    );
    final g = _ready()..startInterview();
    expect(g.question!.id, 'purpose');
  });

  test('consistent answers keep a full file approved', () {
    final g = _ready();
    expect(attend(g), 'approved');
    expect(g.state.history.last.amount, 100);
    expect(g.state.interview, isNull);
  });

  test('a claim the file contradicts costs chance and is logged', () {
    final g = _ready()..startInterview();
    final lie = g.question!.answers.firstWhere((a) => g.penaltyFor(a) == 20);
    final before = g.chance;
    expect(g.answer(lie.id), isNull);
    expect(g.chance, lessThan(before - 15));
    while (g.state.interview != null) {
      final best = g.question!.answers.firstWhere((a) => g.penaltyFor(a) == 0);
      g.answer(best.id);
    }
    expect(
      g.state.history.any(
        (e) => e.key == 'answer:purpose:${lie.id}' && e.amount == 20,
      ),
      isTrue,
    );
  });

  test('good answers never make up for a missing paper', () {
    final g = _ready()..state.papers.remove('bank');
    final ceiling = g.chance;
    attend(g);
    expect(g.state.history.last.amount, 83);
    expect(ceiling, lessThan(_ready().chance - 20));
  });

  test('a request for more documents clears the weakness that caused it', () {
    // This seed's draw goes against a ten-point weakness.
    final g = _ready(Difficulty.realistic)
      ..state.fileNote = -10
      ..state.seed = seed;
    expect(attend(g), 'moreDocuments');
    expect(g.state.fileNote, 0);
    g.state.day = g.state.appointmentDay!;
    expect(g.chance, greaterThanOrEqualTo(70));
  });

  test('questions follow past decisions', () {
    final g = _ready(Difficulty.realistic)
      ..state.history.addAll(const [
        HistoryEntry(3, 'rejected', 40),
        HistoryEntry(5, 'event:freelance_gig:take', 0),
      ])
      ..startInterview();
    expect(g.state.interview!.questions, containsAll(['refused', 'freelance']));
    final freelance = InterviewQuestion.find('freelance')!;
    expect(g.penaltyFor(freelance.answer('yes')!), 0);
    expect(g.penaltyFor(freelance.answer('salary')!), 20);
  });

  test('nothing else happens during the interview, and it survives a save', () {
    final g = _ready()..startInterview();
    expect(g.decide(ActionId.rest, 'x'), isFalse);
    g.state.papers.remove('insurance');
    expect(g.canPrepare('insurance'), isFalse);
    expect(g.advance(), isFalse);
    g.answer(g.question!.answers.first.id);
    final loaded = SaveCodec.decode(SaveCodec.encode(g.state));
    expect(loaded.interview!.questions, g.state.interview!.questions);
    expect(loaded.interview!.answers.length, 1);
    expect(g.startInterview(), isFalse);
  });
}
