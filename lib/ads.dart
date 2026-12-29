import 'package:flutter/widgets.dart';

/// Where adverts come from. None of them ever touches a result, and none
/// takes over the screen unless the player asks for it.
abstract class Ads {
  /// True while a rewarded video is ready; false hides the offer.
  bool get available;

  /// An optional video. Completes true only if watched to the reward.
  Future<bool> show();

  /// A small banner for a browsing screen, or null where there is none.
  Widget? banner();

  /// Whether the player's region asks for a way back to the consent choices.
  Future<bool> hasPrivacyChoices();
  Future<void> showPrivacyChoices();
}

/// Where no ad service exists.
class NoAds implements Ads {
  const NoAds();
  @override
  bool get available => false;
  @override
  Future<bool> show() async => false;
  @override
  Widget? banner() => null;
  @override
  Future<bool> hasPrivacyChoices() async => false;
  @override
  Future<void> showPrivacyChoices() async {}
}

/// What a premium player has: no adverts, and the boost without a video.
class PremiumAds extends NoAds {
  const PremiumAds();
  @override
  bool get available => true;
  @override
  Future<bool> show() async => true;
}
