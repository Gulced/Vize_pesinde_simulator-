# Vize Peşinde / Visa Quest

Early, incomplete Flutter prototype of a fictional life and travel management game. It does not predict real visa outcomes. The full brief is in PROJECT_BRIEF.md; the current state and next steps are in HANDOFF.md.

## Run
Install a current stable Flutter SDK and its prerequisites from https://docs.flutter.dev/install. From this directory run `flutter pub get`, `flutter gen-l10n`, `flutter run -d chrome`. For iOS, install and configure full Xcode and a simulator first; then `flutter run -d <device-id>`. This prototype has not been run on iOS. Run `dart format lib test`, `flutter analyze`, and `flutter test` for checks. Build web with `flutter build web`.

Prototype gameplay: take one action per day, advance time, prepare documents and attend the appointment on its scheduled day. Use the language control for Turkish or English. World events interrupt time: pick a choice to continue; some have consequences days later. Edit events in `tool/build_events.py`, then run `python3 tool/build_events.py`. Three career slots are available via the folder icon. Choices, time advancement and application results autosave. New career asks before replacing a slot. On startup slot 1 opens; switch slots with the folder icon. Browser saves stay in that browser’s local storage; clearing site data removes them. iOS storage implementation exists but has not been built or tested on a device.
