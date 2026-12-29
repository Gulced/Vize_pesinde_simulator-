# Test report — 2026-12-29
`dart format lib test`: completed. `flutter analyze`: no issues. `flutter test`: 21 passed after allowing local test socket. Coverage: duplicate decision, seven-day causal effect, appointment stop and approval path, one action/day, TR/EN switching at 320x568 and 1024x768. Tests cover in-memory repository reconstruction, backup recovery, corrupted saves and UI retry, but do not prove native iOS persistence, physical device layout, all story paths or long-term balance. `flutter build web --release --no-pub`: successful, with a missing Cupertino icon font warning despite no intentional Cupertino icon usage. Browser manual check: taking a rest changed energy/stress and those values survived a page reload. Other browser flows remain untested. iOS simulator and release build not tested because full Xcode is absent.

Versioned JSON serialization and validation are implemented and tested in `lib/engine/save_codec.dart`, including pending effects and decision IDs. This codec is not connected to persistent storage or UI; it does not save progress yet.

Additional tests: five route records, route cost/wait effects, v1 migration, and UI destination selection/persistence. A v1 browser save was seen loading after the web rebuild.

Latest checks: `dart format lib test`, `flutter analyze --no-pub` clean, `flutter test --no-pub` 21 passed; `flutter build web --release --no-pub` succeeded with existing Cupertino font warning. Browser overview visually checked with scene and flags. iOS has not been built or tested.
