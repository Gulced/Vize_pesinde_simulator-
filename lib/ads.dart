/// Where adverts come from. Neither kind ever touches a result.
abstract class Ads {
  /// True while a rewarded video is ready; false hides the offer.
  bool get available;

  /// An optional video. Completes true only if watched to the reward.
  Future<bool> show();

  /// The advert every player sees at a natural pause, before an envelope.
  /// Completes when it is closed, or at once if there is none to show.
  Future<void> showBreak();
}

/// Where no ad service exists.
class NoAds implements Ads {
  const NoAds();
  @override
  bool get available => false;
  @override
  Future<bool> show() async => false;
  @override
  Future<void> showBreak() async {}
}
