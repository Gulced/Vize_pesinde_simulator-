import '../engine/difficulty.dart';
import '../l10n/app_localizations.dart';

String difficultyName(AppLocalizations l, Difficulty d) => switch (d) {
  Difficulty.relaxed => l.relaxed,
  Difficulty.balanced => l.balanced,
  Difficulty.realistic => l.realistic,
};

String difficultyHint(AppLocalizations l, Difficulty d) => switch (d) {
  Difficulty.relaxed => l.relaxedHint,
  Difficulty.balanced => l.balancedHint,
  Difficulty.realistic => l.realisticHint,
};
