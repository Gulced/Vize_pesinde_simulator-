import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads.dart';

/// Google's published test unit. Real ids come from the build, never from the
/// source: `--dart-define=ADMOB_REWARDED_IOS=...`.
const _testUnit = 'ca-app-pub-3940256099942544/1712485313';
const _releaseUnit = String.fromEnvironment('ADMOB_REWARDED_IOS');

/// Null where no video should be offered. A release build without a real id
/// shows nothing rather than a test ad.
RewardedAds platformAds() {
  const unit = kReleaseMode ? _releaseUnit : _testUnit;
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS || unit == '') {
    return const NoAds();
  }
  return AdMobAds(unit);
}

/// Rewarded videos, asked for without ad personalisation.
class AdMobAds implements RewardedAds {
  AdMobAds(this.unit) {
    MobileAds.instance.initialize().then((_) => _load(), onError: (_) {});
  }

  final String unit;
  RewardedAd? _loaded;
  bool _loading = false;

  /// True only while a video is ready, so the button never leads nowhere.
  @override
  bool get available {
    if (_loaded == null) _load();
    return _loaded != null;
  }

  @override
  bool get premium => false;

  void _load() {
    if (_loading || _loaded != null) return;
    _loading = true;
    RewardedAd.load(
      adUnitId: unit,
      request: const AdRequest(nonPersonalizedAds: true),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _loaded = ad;
          _loading = false;
        },
        // Try again later, not on every tick of the countdown.
        onAdFailedToLoad: (_) =>
            Timer(const Duration(seconds: 30), () => _loading = false),
      ),
    );
  }

  @override
  Future<bool> show() async {
    final ad = _loaded;
    if (ad == null) return false;
    _loaded = null;
    var earned = false;
    final closed = Completer<bool>();
    void finish(RewardedAd ad) {
      ad.dispose();
      if (!closed.isCompleted) closed.complete(earned);
      _load();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: finish,
      onAdFailedToShowFullScreenContent: (ad, _) => finish(ad),
    );
    await ad.show(onUserEarnedReward: (_, _) => earned = true);
    return closed.future;
  }
}
