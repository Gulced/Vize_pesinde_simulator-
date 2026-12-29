# Store package (2026-12)
Done: `PrivacyInfo.xcprivacy`, export-compliance key, TR/EN localizations,
opaque icons, display name, iPhone portrait only, listing draft in `store/`.
Blocking: own bundle identifier, developer account, hosted privacy policy,
screenshots, device test. Not submitted.

# iOS release
The scaffold has iOS files and a placeholder `com.example` organization; choose and verify a unique bundle identifier. Full Xcode is absent; only command-line tools are selected, and no simulator is available. Installation/configuration and first launch may need admin approval. Do not alter the user's developer setup without proper authorization. No signing, Apple Developer membership, App Store Connect upload, screenshots, app privacy submission, icon, release or review has been performed. Verify current Apple requirements when shipping: https://developer.apple.com/app-store/submitting/ . April 2027 requirements listed there include iOS 27 SDK or later and minimum target iOS 15 or later; requirements may change. Offline claim must be tested on devices, including dependencies and assets.

## Ads (not integrated)
`lib/ads.dart` has the interface; `NoAds` is shipped, so no offer is shown. To add
AdMob: `google_mobile_ads` package, AdMob account and ad unit IDs, `GADApplicationIdentifier`,
consent and tracking prompts, SKAdNetwork IDs, updated `PrivacyInfo.xcprivacy`,
`store/PRIVACY.md` and App Store privacy answers. Premium needs `in_app_purchase`
and a product in App Store Connect.
