# Store package (2026-12)
Done: `PrivacyInfo.xcprivacy`, export-compliance key, TR/EN localizations,
opaque icons, display name, iPhone portrait only, listing draft in `store/`.
Blocking: own bundle identifier, developer account, hosted privacy policy,
screenshots, device test. Not submitted.

# iOS release
The scaffold has iOS files and a placeholder `com.example` organization; choose and verify a unique bundle identifier. Full Xcode is absent; only command-line tools are selected, and no simulator is available. Installation/configuration and first launch may need admin approval. Do not alter the user's developer setup without proper authorization. No signing, Apple Developer membership, App Store Connect upload, screenshots, app privacy submission, icon, release or review has been performed. Verify current Apple requirements when shipping: https://developer.apple.com/app-store/submitting/ . April 2027 requirements listed there include iOS 27 SDK or later and minimum target iOS 15 or later; requirements may change. Offline claim must be tested on devices, including dependencies and assets.

## Ads
`lib/admob_ads.dart` shows AdMob rewarded videos on iOS. Debug builds use
Google's test unit. A release build shows **no ads** unless built with
both `--dart-define=ADMOB_REWARDED_IOS=<rewarded unit>` and
`--dart-define=ADMOB_INTERSTITIAL_IOS=<interstitial unit>`.

Before release:
- **you:** AdMob account, app id and rewarded unit id
- replace the test `GADApplicationIdentifier` in `ios/Runner/Info.plist`
- add the consent message (Google UMP) for the EEA, UK and Switzerland
- add Google's `SKAdNetworkItems` to Info.plist
- host `store/PRIVACY.md`; answer App Privacy and age rating for advertising

The interstitial before a decision is the only unskippable advert; AdMob policy
forbids forcing rewarded ones. There is no premium. The game is online only
(`lib/network.dart`): say so in the store description and review notes.
