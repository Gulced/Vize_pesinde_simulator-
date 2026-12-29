# Vize Peşinde / Visa Quest

Early, incomplete Flutter prototype of a fictional life and travel management game. It does not predict real visa outcomes. The full brief is in PROJECT_BRIEF.md; the current state and next steps are in HANDOFF.md.

## Run
Install a current stable Flutter SDK and its prerequisites from https://docs.flutter.dev/install. From this directory run `flutter pub get`, `flutter gen-l10n`, `flutter run -d chrome`. For iOS, install and configure full Xcode and a simulator first; then `flutter run -d <device-id>`. This prototype has not been run on iOS. Run `dart format lib test`, `flutter analyze`, and `flutter test` for checks. Build web with `flutter build web`.

Prototype gameplay: take one action per day, advance time, prepare documents and attend the appointment on its scheduled day. Use the language control for Turkish or English. Restart resets the in-memory game immediately. **Progress is lost on restart or app closure: saving is not implemented.**
