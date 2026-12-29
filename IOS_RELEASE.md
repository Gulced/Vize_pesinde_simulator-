# Store package (2026-12)
Done: `PrivacyInfo.xcprivacy`, export-compliance key, TR/EN localizations,
opaque icons, display name, iPhone portrait only, listing draft in `store/`.
Blocking: own bundle identifier, developer account, hosted privacy policy,
screenshots, device test. Not submitted.

# iOS release
The scaffold has iOS files and the bundle identifier `com.gulcedurukoc.vizepesinde`, still to be registered. Full Xcode is absent; only command-line tools are selected, and no simulator is available. Installation/configuration and first launch may need admin approval. Do not alter the user's developer setup without proper authorization. No signing, Apple Developer membership, App Store Connect upload, screenshots, app privacy submission, icon, release or review has been performed. Verify current Apple requirements when shipping: https://developer.apple.com/app-store/submitting/ . April 2027 requirements listed there include iOS 27 SDK or later and minimum target iOS 15 or later; requirements may change. Offline claim must be tested on devices, including dependencies and assets.

## Ads and premium
No advert takes over the screen unless the player asks. A small banner sits on the Calendar, Character and Circle tabs; a rewarded video can halve a wait, at most twice. Premium (one purchase) removes both and gives the boost without a video, and lets the game be played offline; free players need a connection.

Real AdMob ids live only on the build machine, in two files git ignores:
- `ios/Flutter/AdMob.local.xcconfig` (app id; copy the `.example`), read by release builds only
- `config/admob.local.json` (banner and rewarded units; copy `config/admob.example.json`)

Release build:

    flutter build ipa --dart-define-from-file=config/admob.local.json

Debug, profile and simulator builds use Google's test ids. A release built without the file shows no ads. Never tap your own live ads.

Still to do, with the owner's accounts:
- register the bundle id `com.gulcedurukoc.vizepesinde` (set in the project; not yet registered with Apple, fixed after the first upload); the premium product id is `com.gulcedurukoc.vizepesinde.premium`
- App Store Connect: a non-consumable in-app purchase with product id `<bundle id>.premium`, price, TR and EN names, review screenshot; sign the Paid Apps agreement, banking and tax forms
- AdMob: payments profile; a consent (GDPR) message under Privacy & messaging, which the app already asks for; an app-ads.txt on the developer website named in the listing
- host `store/PRIVACY.md`; answer App Privacy and the age rating for advertising and purchases
- on a real device: one sandbox purchase, restore, and check banner and rewarded ads with the device registered as a test device
