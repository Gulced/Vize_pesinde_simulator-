# Progress — 2026-12-29
Playability pass: documents, career, ties, tabs, creator, 43 events. 49 tests pass; iOS still unbuilt.

Latest: data-driven event engine (32 bilingual events, delayed causes, seed, save v4). 34 tests pass, web build succeeds, iOS still unbuilt. Earlier notes below describe previous checkpoints.

Initial prototype: Flutter iOS/web scaffold; UI-independent basic simulation, four decisions, day advancement, delayed leave consequence, single appointment with two fictional outcomes, simple responsive dark dashboard, TR/EN gen_l10n, twenty-one tests. Web release build completed. Flutter analyze clean. No iOS build or interactive device test. Three autosaved slots, an earlier-snapshot backup and retry UI now exist. Detailed country simulation, long career, original graphics and audio remain absent. Network was unavailable to command-line tools; existing cached Flutter 3.47.7 stable and Dart 3.13.5 used rather than verified latest. Full doctor output: ENVIRONMENT_DOCTOR.txt.

Versioned JSON serialization and validation are implemented and tested in `lib/engine/save_codec.dart`, including pending effects and decision IDs. The codec is connected to web localStorage and an iOS UserDefaults channel; iOS has not been built or device-tested.

Five character presets, monthly income/expenses, sequential journeys, a generated desk scene and vector flags added. Save v3 migration tested. 21 tests pass; web build succeeded. App Store release is not ready.
