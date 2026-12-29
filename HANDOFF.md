# Handoff — 2026-12-29
Status: early prototype, not finished or store-ready. Full request: PROJECT_BRIEF.md. Branch: `feature/event-engine` (not merged into the original branch). Last commit: `git log -1 --oneline`.

## Completed
UI-independent simulation; four daily actions; five fictional routes and five character presets; appointment and two fictional outcomes; sequential journeys; 32 bilingual world events with delayed, explained consequences and a saved seed; three autosave slots with backup recovery; save v4 (migrates v1–v3); TR/EN dashboard.

## Not completed
Character creator, real calendar, documents, travel planning, career, NPCs, interviews, news, charts, achievements, game modes, dynamic country statistics, audio, app icon/splash, portraits and scenes, tutorial, settings, about/privacy screens.

## Known limits
Events are not yet character- or route-specific and do not chain. History shows only the last 8 entries. Slot 1 always opens first. New career overwrites the active slot after confirmation. Web build warns about a Cupertino icon font.

## Graphics and content
One generated desk scene and vector flags exist; everything else is placeholder. TR/EN parity holds for implemented content only.

## Tests
34 pass, analyze clean, web build succeeds. See TEST_REPORT.md.

## iOS and App Store
No full Xcode or simulator (only Command Line Tools): never built or run on iOS. No signing, bundle ID is a placeholder. See IOS_RELEASE.md. Never publish without explicit authorization.

## Blockers
Full Xcode must be installed by the user before any iOS work can be verified.

## Next
Most important: a real calendar with documents that have validity dates and feed the application result. Then character creator, career/relationship system, route-specific and chained events. Order: TASKS.md.

## Commands
`flutter pub get`, `flutter gen-l10n`, `python3 tool/build_events.py`, `dart format lib test`, `flutter analyze`, `flutter test`, `flutter run -d chrome`, `flutter build web`. Flutter is at `~/develop/flutter/bin`.
