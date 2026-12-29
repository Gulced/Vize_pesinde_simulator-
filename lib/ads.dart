/// Where rewarded videos come from. A boost only ever shortens a wait.
abstract class RewardedAds {
  /// False hides every offer to watch.
  bool get available;

  /// A premium player gets the same boost without a video.
  bool get premium;

  /// Completes true only if the video was watched to the reward.
  Future<bool> show();
}

/// Used until an ad service is wired in.
class NoAds implements RewardedAds {
  const NoAds();
  @override
  bool get available => false;
  @override
  bool get premium => false;
  @override
  Future<bool> show() async => false;
}
