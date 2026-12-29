# Asset inventory

All artwork is drawn in code; no third-party images, fonts or icon files.

- `lib/ui/portrait.dart`: inked character portraits. `lib/ui/doodle_icon.dart`: the game's icon set. `lib/ui/game/`, `lib/ui/scene.dart`: room, map, stamp, backdrops.
- `lib/ui/route_flag.dart`: procedural flags for the seven destinations; Canada uses a simplified leaf. Review for accuracy.
- `assets/icon/app_icon.png`: app icon, rendered by `flutter test tool/render_icon_test.dart`, resized with `sips` into the iOS and web icon slots.
- Fonts: American Typewriter and Avenir Next as installed on iOS, referenced by name, not bundled.
- `assets/art/travel_desk.png`: generated earlier with OpenAI imagegen; no longer bundled or shown.
- A few Material icons remain for plain controls (arrows, check).
- No audio files.
- Music: an original 20-second loop synthesised at run time by `lib/audio/music.dart`; `tool/render_theme_test.dart` writes it to a WAV for listening. Launch screen images are resized from the app icon.
