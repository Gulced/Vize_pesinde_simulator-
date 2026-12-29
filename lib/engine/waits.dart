/// How long each process takes in the real world, set apart from the game
/// calendar. All balance numbers for waiting live here.
class Waits {
  const Waits({this.decision, this.appeal});

  /// Null settles at once.
  final Duration? decision, appeal;

  static const standard = Waits(
    decision: Duration(minutes: 10),
    appeal: Duration(minutes: 20),
  );
  static const none = Waits();

  /// What the same wait is called in the story.
  static const decisionDays = 12, appealDays = 14;

  /// A boost takes this share of what is left, at most [maxBoosts] times.
  static const boostShare = .5;
  static const maxBoosts = 2;
}

/// A sealed decision waiting out its real time.
class Review {
  Review({
    required this.appeal,
    required this.result,
    required this.file,
    required this.lost,
    required this.chance,
    required this.weaknesses,
    required this.startedAt,
    required this.readyAt,
    this.boosts = 0,
    this.remind = false,
  });
  final bool appeal;
  final String result;
  final int file, lost, chance;
  final List<String> weaknesses;

  /// Milliseconds since the epoch.
  final int startedAt;
  int readyAt, boosts;

  /// Whether a notification was asked for.
  bool remind;

  Duration remaining(DateTime now) {
    // Clamped, so a clock set backwards adds no waiting.
    final left = (readyAt - now.millisecondsSinceEpoch).clamp(
      0,
      readyAt - startedAt,
    );
    return Duration(milliseconds: left);
  }

  bool ready(DateTime now) => remaining(now) == Duration.zero;
  bool canBoost(DateTime now) => !ready(now) && boosts < Waits.maxBoosts;
  Duration saving(DateTime now) => remaining(now) * Waits.boostShare;
}
