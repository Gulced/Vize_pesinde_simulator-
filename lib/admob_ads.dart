import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads.dart';

/// Google's published test units. Real ids come from the build, never from the
/// source: `--dart-define=ADMOB_REWARDED_IOS=...`.
const _testUnit = 'ca-app-pub-3940256099942544/1712485313';
const _testBreakUnit = 'ca-app-pub-3940256099942544/4411468910';
const _releaseUnit = String.fromEnvironment('ADMOB_REWARDED_IOS');
const _releaseBreakUnit = String.fromEnvironment('ADMOB_INTERSTITIAL_IOS');

/// A release build without real ids shows nothing rather than test ads.
Ads platformAds() {
  const unit = kReleaseMode ? _releaseUnit : _testUnit;
  const breakUnit = kReleaseMode ? _releaseBreakUnit : _testBreakUnit;
  if (kIsWeb ||
      defaultTargetPlatform != TargetPlatform.iOS ||
      unit == '' ||
      breakUnit == '') {
    return const NoAds();
  }
  return AdMobAds(unit, breakUnit);
}

/// Adverts asked for without personalisation.
class AdMobAds implements Ads {
  AdMobAds(this.unit, this.breakUnit) {
    MobileAds.instance.initialize().then((_) {
      _load();
      _loadBreak();
    }, onError: (_) {});
  }

  final String unit, breakUnit;
  RewardedAd? _loaded;
  InterstitialAd? _break;
  bool _loading = false, _loadingBreak = false;

  void _loadBreak() {
    if (_loadingBreak || _break != null) return;
    _loadingBreak = true;
    InterstitialAd.load(
      adUnitId: breakUnit,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _break = ad;
          _loadingBreak = false;
        },
        onAdFailedToLoad: (_) => _loadingBreak = false,
      ),
    );
  }

  @override
  Future<void> showBreak() async {
    final ad = _break;
    // Nothing to show must never keep a player from their decision.
    if (ad == null) return _loadBreak();
    _break = null;
    final closed = Completer<void>();
    void finish(InterstitialAd ad) {
      ad.dispose();
      if (!closed.isCompleted) closed.complete();
      _loadBreak();
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: finish,
      onAdFailedToShowFullScreenContent: (ad, _) => finish(ad),
    );
    await ad.show();
    return closed.future;
  }

  /// True only while a video is ready, so the button never leads nowhere.
  @override
  bool get available {
    if (_loaded == null) _load();
    return _loaded != null;
  }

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
