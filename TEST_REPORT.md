# Test report — 2026-12-29 (event engine)
`dart format lib test`: completed. `flutter analyze`: no issues. `flutter test`: 34 passed. `flutter build web`: successful (existing Cupertino icon font warning).

New coverage: event pauses time and resolves once; delayed consequence on the exact day with its source; unaffordable choice refused; cooldown and maximum; identical replay with and without save/reload; catalog validation; 100 seeds x 3 strategies over 360 days (stats stay in range, never stuck, all 32 events fire); pacing (>=3 days apart, 40–70 per 360 days); v3 migration; event card at 320x568 and 1024x768 in TR/EN; cause shown in history; new event scrolls into view.

Browser check on the web build: week advance stops at an event, card shows effects, choice applies and autosaves, state survives reload, a delayed refund appeared with its source day. The save's day was edited in localStorage to reach the due date faster.

Found and fixed while playing: events clustered on consecutive days; a new event card could open partly off screen.

Not tested: iOS (no full Xcode or simulator), native storage, app lifecycle.
