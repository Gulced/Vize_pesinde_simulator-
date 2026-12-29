# Asset inventory

All artwork is drawn in code; no third-party images, fonts or icon files.

- `lib/ui/portrait.dart`: inked character portraits. `lib/ui/doodle_icon.dart`: the game's icon set. `lib/ui/game/`, `lib/ui/scene.dart`: room, map, stamp, backdrops.
- `lib/ui/route_flag.dart`: procedural flags for the five destinations; Canada uses a simplified leaf. Review for accuracy.
- `assets/icon/app_icon.png`: app icon, rendered by `flutter test tool/render_icon_test.dart`, resized with `sips` into the iOS and web icon slots.
- Fonts: American Typewriter and Avenir Next as installed on iOS, referenced by name, not bundled.
- `assets/art/travel_desk.png`: generated earlier with OpenAI imagegen; no longer bundled or shown.
- A few Material icons remain for plain controls (arrows, check).
- Launch screen is still the Flutter placeholder. No audio files.
