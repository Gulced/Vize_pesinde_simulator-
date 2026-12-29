import 'package:visa_quest/engine/game.dart';

/// Sits the whole interview, always answering as the file supports.
String? attend(GameEngine g) {
  if (!g.startInterview()) return null;
  String? result;
  while (g.state.interview != null) {
    final question = g.question!;
    final best = question.answers.reduce(
      (a, b) => g.penaltyFor(a) <= g.penaltyFor(b) ? a : b,
    );
    result = g.answer(best.id);
  }
  return result;
}
