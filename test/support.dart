import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/storage/key_value_store.dart';

/// A store as a returning player has it: the tutorial is behind them.
MemoryStore playedStore() =>
    MemoryStore()..values['visa_quest.tutorial'] = 'done';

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
