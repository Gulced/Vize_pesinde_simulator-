# Handoff — 2026-12-29
Status: playable prototype, not finished or store-ready. Full request: PROJECT_BRIEF.md. Branch: `feature/event-engine` (not merged into the original branch). Last commit: `git log -1 --oneline`.

## Completed
UI-independent simulation. Route-specific document lists with validity periods; the game centres on a visible, fictional visa chance (file strength, country, money, work, record) and the decision is drawn from it (SIMULATION_RULES.md). Work performance, raises, leave accrual, family and friend ties with perks. Three difficulty levels. A counter interview (2/3/4 questions) tied to documents and past choices. After approval, an optional trip: departure, length, flight and bed, then three moments on the road. A People tab with four dialogue characters and a fictional news feed that changes waits, fees, paper costs and overtime. Drawn scene backdrops for the counter and trips; synthesised web sound cues and iOS system sounds (untested) with an off switch. A three-year career with yearly city targets (1, 3, 5) paced by annual leave. Seven routes, each with one condition. 45 bilingual events including route-specific and chained ones, with delayed, explained consequences. Four tabs (overview, documents, calendar, character), next-step hint, skip to next key day. Layered vector portraits, character creator with name, appearance and three skills. Milestones. Three autosave slots; save v10 (migrates v1–v9; older careers play as balanced and start their history charts empty). A page per country (fee, wait, papers, your results there, fee and wait over recent news periods) and history charts for balance, stress and file strength on the character tab. TR/EN.

## Not completed
Real dates, job changes, game modes, the other 15 countries.

## Known limits
Numbers have only been checked by simulation, not by human players. A simulated player who travels after each approval sees all five cities after about 395 days (relaxed), 528 (balanced) and 754 (realistic).

## Graphics and content
Printed paper-and-ink look (`lib/ui/theme.dart`): hand-inked portraits, own icon set (`lib/ui/doodle_icon.dart`), character choice cards, animated room, invented world map, result stamp, app icon drawn from code. Fonts are iOS system fonts (American Typewriter, Avenir Next); web and Android fall back to their own. Nothing downloaded. Animations stop when reduced motion is on. TR/EN parity for implemented content.

## Tests
194 pass, analyze clean, web build succeeds. See TEST_REPORT.md.

## iOS and App Store
Xcode 27.3 installed. Debug build runs on the iPhone 18 Pro simulator; save survives relaunch. Never run on a physical device; iOS sound not listened to. Bundle ID is a placeholder, no signing. See IOS_RELEASE.md. Never publish without explicit authorization.

## Blockers
None for simulator work. Signing and release need the user's Apple Developer account and approval.

## Next
Play it and tune difficulty from real feedback. Order: TASKS.md.

## Commands
`flutter pub get`, `flutter gen-l10n`, `python3 tool/build_events.py`, `dart format lib test`, `flutter analyze`, `flutter test`, `flutter run -d chrome`, `flutter build web`. Flutter is at `~/develop/flutter/bin`.

## Since the last checkpoint
Visa types, the refusal fork with appeals, passport stamps and the career path
(save format 11). Amounts are in euros (`lib/ui/money.dart`). Trip planner, event card, pickers,
slot dialog and rejection letter checked on the iPhone simulator. Not checked: iPad,
a physical device, a human playtest.
Real-time waits, local notifications (delivery not yet seen), What's new, save 12.
2026-12-29: ads are banners on three browsing tabs plus an optional rewarded boost; no interstitials; premium (StoreKit 2, `lib/purchases.dart`) is back at the owner's request and removes ads and the connection requirement. Real ids are only in git-ignored local files (IOS_RELEASE.md). A purchase has never been run against StoreKit: there is no product yet. The original brief's no-ads note was
changed by the owner on 2026-12-29. iPad overview and character page checked.

2026-12-29: travel-journal theme (see ART_DIRECTION, current look). Checked in the simulator: title page, overview, documents, calendar, character, people, event card, interview, trip planner, approval, overview during an appeal. Not looked at since the recolour: refusal letter, offline cover, country page, pickers for a new career. The interview screen shows the chance panel twice (older than this change).

- 2026-12-29: the help screen now has privacy, security and support, and a button that opens the public page (`lib/links.dart`). Store headers are drawn by `tool/render_header_test.dart` into `store/header/`. 202 tests passed.

- 2026-12-29: six store screenshots each for iPhone 6.9" and iPad 13" are in `store/screenshots/`, taken with `tool/screenshots_main.dart` (no adverts). Fixed the chance panel showing twice during the interview. 204 tests passed.

- 2026-12-29: version set to 1.0.0+1 to match App Store Connect. Release build (unsigned) checked: identifier, version, real AdMob ids, privacy manifest. No signing identity or team on this Mac yet, so nothing is signed or uploaded.

- 2026-12-29: signed store IPA at build/ios/ipa/visa_quest.ipa (1.0.0 build 1), made by archiving unsigned and exporting with `-exportArchive -allowProvisioningUpdates` (no registered device needed). Not uploaded. The team id in project.pbxproj is left uncommitted on purpose.
- 2026-12-29: that first IPA was rejected (error 90035): cloud-managed signing wrote the "Ç" of the certificate name wrongly into the designated requirement. Fixed by creating a local Apple Distribution certificate in Xcode and exporting again; check with `codesign --verify --strict -vv` (must say it satisfies its Designated Requirement). 1.0.0 (1) was then uploaded with Transporter at 22:59 and was still processing. Next: App Store Connect (build, premium in-app purchase, app information, privacy, pricing, agreements) and a TestFlight test on a real iPhone before submitting for review.
