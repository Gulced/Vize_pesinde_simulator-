# Decision system
`decide` covers the four daily actions: eligibility and a unique ID are checked before effects, one action per day.

## World events
`assets/data/events.json` (authored in `tool/build_events.py`) holds 32 bilingual fictional events. `lib/engine/events.dart` validates the catalog: unique ids, known effect and condition keys, at least one choice per event that costs no money or leave.

Each event has conditions (`when`), a weight, a cooldown in days and a maximum count. Choices carry immediate effects and optionally one delayed outcome. An open event pauses time until `resolve(choiceId)` is applied, which can only happen once. History stores `event:<id>:<choice>` and later `followup:<id>:<choice>` with the source day, so the UI can say which choice caused a result.

Pacing: from day 3, 28% daily chance, at least 3 days between events, never on appointment day. Draws depend only on the saved seed and the day, so a reloaded save follows the same timeline.

Not yet done: conditions on combinations of past choices, events that open other events, character- or country-specific events (the `route` of a journey is not a condition yet).
