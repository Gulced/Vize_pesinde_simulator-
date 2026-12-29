import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ads.dart';

/// Google's published test units, used by every debug and profile build.
const _testRewarded = 'ca-app-pub-3940256099942544/1712485313';
const _testBanner = 'ca-app-pub-3940256099942544/2934735716';

/// Real ids come from the build, never from the source:
/// `--dart-define-from-file=config/admob.local.json`.
const _releaseRewarded = String.fromEnvironment('ADMOB_REWARDED_IOS');
const _releaseBanner = String.fromEnvironment('ADMOB_BANNER_IOS');

/// A release build without real ids shows nothing rather than test ads.
Ads platformAds() {
  const rewarded = kReleaseMode ? _releaseRewarded : _testRewarded;
  const banner = kReleaseMode ? _releaseBanner : _testBanner;
  if (kIsWeb ||
      defaultTargetPlatform != TargetPlatform.iOS ||
      (rewarded == '' && banner == '')) {
    return const NoAds();
  }
  return AdMobAds(rewarded: rewarded, bannerUnit: banner);
}

const _request = AdRequest(nonPersonalizedAds: true);

/// Adverts asked for without personalisation. Nothing is started until an
/// advert is first wanted, so a premium player never reaches the ad service.
class AdMobAds implements Ads {
  AdMobAds({required this.rewarded, required this.bannerUnit});

  final String rewarded, bannerUnit;
  RewardedAd? _loaded;
  bool _loading = false;

  late final Future<bool> _ready = _start();

  /// Asks for consent where the law wants it, then starts the service.
  Future<bool> _start() async {
    final asked = Completer<void>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () async {
        await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
        asked.complete();
      },
      (_) => asked.complete(),
    );
    try {
      await asked.future;
      if (!await ConsentInformation.instance.canRequestAds()) return false;
      await MobileAds.instance.initialize();
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget? banner() =>
      bannerUnit == '' ? null : _Banner(unit: bannerUnit, ready: _ready);

  @override
  Future<bool> hasPrivacyChoices() async {
    await _ready;
    return await ConsentInformation.instance
            .getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
  }

  @override
  Future<void> showPrivacyChoices() =>
      ConsentForm.showPrivacyOptionsForm((_) {});

  /// True only while a video is ready, so the button never leads nowhere.
  @override
  bool get available {
    if (_loaded == null) _load();
    return _loaded != null;
  }

  Future<void> _load() async {
    if (rewarded == '' || _loading || _loaded != null) return;
    _loading = true;
    // Try again later, not on every tick of the countdown.
    void later() => Timer(const Duration(seconds: 30), () => _loading = false);
    if (!await _ready) return later();
    await RewardedAd.load(
      adUnitId: rewarded,
      request: _request,
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          _loaded = ad;
          _loading = false;
        },
        onAdFailedToLoad: (_) => later(),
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

class _Banner extends StatefulWidget {
  const _Banner({required this.unit, required this.ready});
  final String unit;
  final Future<bool> ready;

  @override
  State<_Banner> createState() => _BannerState();
}

class _BannerState extends State<_Banner> {
  BannerAd? ad;
  bool loaded = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!await widget.ready || !mounted) return;
    ad = BannerAd(
      adUnitId: widget.unit,
      size: AdSize.banner,
      request: _request,
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => loaded = true);
        },
        onAdFailedToLoad: (ad, _) => ad.dispose(),
      ),
    )..load();
  }

  @override
  void dispose() {
    if (loaded) ad?.dispose();
    super.dispose();
  }

  // The room is kept even while empty, so nothing jumps under a finger.
  @override
  Widget build(BuildContext context) => Center(
    // The advert's own width: left to itself it paints the sides black.
    child: SizedBox(
      width: AdSize.banner.width.toDouble(),
      child: loaded ? AdWidget(ad: ad!) : null,
    ),
  );
}
