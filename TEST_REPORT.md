# Test report — 2026-12-29
`flutter analyze`: no issues. `flutter test`: 194 passed. `flutter build ios --simulator --debug`: successful. `flutter build web`: successful (not viewed in the new look).

Redesign: checked by eye on the iPhone 18 Pro simulator (overview, documents, calendar, route and character choice, creator). Then, from prepared saves (`tool/make_saves_test.dart`): interview, approval stamp, trip planner, first trip moment, event card, people tab and one dialogue; fixed thin card borders, officer and player in round badges at the counter, confetti left over the text, a hard-to-read appointment line and no reason shown for unavailable people. Refusal and more-documents stamps, later trip moments and the career-end card were not viewed. No human playtest.

Covered: actions, documents and expiry, approval/second chance/refusal, new journey, raises and fading ties, traits, appearance not affecting results, events (conditions, chains, routes, pacing, determinism, save/reload), save migration v1–v4, slot recovery and write failure, every tab in TR/EN at 320x568 and 1024x768, character creator, and a player that follows the on-screen hint reaching 3 approvals on all 5 characters x 7 routes x 10 seeds.

Difficulty: rule differences, save/migration, every level winnable on all 5 characters x 7 routes x 10 seeds, average days to three approvals 54 / 86 / 95.
Visa chance: bounds, every paper raises it, factors add up, countries differ, looks never matter, the draw cannot be rerolled. Chance gauge, interview, event, planner and a trip moment viewed on the iPhone simulator.
History: weekly samples and their cap, save v9 and v8 migration, results filed by country, fee and wait trend, country page and charts at 320x568. Both pages viewed on the iPhone simulator.

Interview: scoring, contradictions, save mid-interview, UI at 320x568 and 1024x768; played once in the mobile web preview. Not checked by a human player or on iOS.

Trips: pricing, booking limits, departure day, save mid-trip, UI at 320x568 and 1024x768; one three-day trip in the mobile web preview. Not checked by a human player or on iOS.

People and news: headline effects, talk cooldown, UI at 320x568 and 1024x768; one dialogue in the mobile web preview. Not checked by a human player or on iOS.

Career: annual leave, chapter targets, ending conditions; 100 simulated careers per level all finish with five cities (average day 518 / 528 / 754).

Sound: cue on action and the stored off switch, by widget test only; audio not listened to. iOS sound code was syntax-checked only.

Checked by hand in a 375x812 web viewport: migrated old save, all four tabs, new career through the creator, preparing a document.

Tutorial: widget tests at 320x568 and 1024x768 (walk-through, skip, older career, replay); walked once on the iPhone simulator, without the replay button.

Music and opening page: the WAV is checked for format, clipping and a silent loop join; the setting by widget test; the opening page seen on the simulator. The music and iOS playback have not been listened to, nor has the web build been played.

iOS simulator: a prepared document survived relaunch. Not tested: a full campaign by hand, physical device, app lifecycle, iOS sound.

2026-12-29 (ads): 199+ widget and unit tests; release (no codesign) and simulator builds succeed; test banner seen on the iPad simulator. Not run: real ads, a StoreKit purchase, the consent form, the offline cover on a simulator, a physical device.
