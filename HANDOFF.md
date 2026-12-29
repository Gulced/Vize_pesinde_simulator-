# Handoff — 2026-12-29
Status: playable prototype, not finished or store-ready. Full request: PROJECT_BRIEF.md. Branch: `feature/event-engine` (not merged into the original branch). Last commit: `git log -1 --oneline`.

## Completed
UI-independent simulation. Route-specific document lists with validity periods; file strength decides approval, a second appointment or refusal (thresholds depend on difficulty). Work performance, raises, leave accrual, family and friend ties with perks. Three difficulty levels. A counter interview (2/3/4 questions) tied to documents and past choices. After approval, an optional trip: departure, length, flight and bed, then three moments on the road. A People tab with four dialogue characters and a fictional news feed that changes waits, fees, paper costs and overtime. 43 bilingual events including route-specific and chained ones, with delayed, explained consequences. Four tabs (overview, documents, calendar, character), next-step hint, skip to next key day. Layered vector portraits, character creator with name, appearance and three skills. Milestones. Three autosave slots; save v8 (migrates v1–v7; older careers play as balanced). TR/EN.

## Not completed
Real dates, job changes, history charts, country detail screens, game modes, scenes per location, audio, animations, app icon and splash, settings, about and privacy screens, the other 15 countries.

## Known limits
Numbers have only been checked by simulation, not by human players. A player following the hint reaches 3 approvals in about 68 days (relaxed), 107 (balanced) and 117 (realistic), far short of the 12-36 month campaign goal, and balanced and realistic are close by that measure. Documents are defined in Dart, not in a data file. Slot 1 opens first. New career overwrites the active slot after confirmation. Web build warns about a Cupertino icon font.

## Graphics and content
One generated desk scene, vector flags, vector portraits. TR/EN parity for implemented content.

## Tests
78 pass, analyze clean, web build succeeds. See TEST_REPORT.md.

## iOS and App Store
No full Xcode or simulator: never built or run on iOS. Bundle ID is a placeholder, no signing. See IOS_RELEASE.md. Never publish without explicit authorization.

## Blockers
Full Xcode must be installed by the user before iOS work can be verified.

## Next
Play it and tune difficulty from real feedback. Then a longer campaign, iOS verification. Order: TASKS.md.

## Commands
`flutter pub get`, `flutter gen-l10n`, `python3 tool/build_events.py`, `dart format lib test`, `flutter analyze`, `flutter test`, `flutter run -d chrome`, `flutter build web`. Flutter is at `~/develop/flutter/bin`.
