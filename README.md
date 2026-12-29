# Vize Peşinde Simülatör / Visa Quest Simulator

Early, incomplete Flutter prototype of a fictional life and travel management game. It does not predict real visa outcomes. The full brief is in PROJECT_BRIEF.md; the current state and next steps are in HANDOFF.md.

## Run
Install a current stable Flutter SDK and its prerequisites from https://docs.flutter.dev/install. From this directory run `flutter pub get`, `flutter gen-l10n`, `flutter run -d chrome`. For iOS, install and configure full Xcode and a simulator first; then `flutter run -d <device-id>`. This prototype has not been run on iOS. Run `dart format lib test`, `flutter analyze`, and `flutter test` for checks. Build web with `flutter build web`.

Prototype gameplay: one action per day. Complete the documents your destination asks for before they expire, book an appointment and attend it. Keep an eye on energy, money, your job and your people. The hint card says what to do next; the bar at the bottom moves time. Events pause time until you choose. Edit events in `tool/build_events.py`, then run `python3 tool/build_events.py`.

Three career slots are available via the folder icon and everything autosaves. Browser saves stay in that browser's local storage. The iOS storage code has not been built or tested.
