# Architecture
Current layout: `lib/engine` (pure simulation: game, events, documents, routes, characters, save codec), `lib/ui` (one file per tab, creator, portrait, history text), `lib/main.dart` (app shell, persistence, navigation). Save version is 5. The paragraphs below describe earlier checkpoints.

`lib/engine/game.dart` is a UI-independent, in-memory simulation. `GameEngine` validates actions, applies effects, advances days and resolves the appointment; `GameState` owns mutable state, history and scheduled effects. `lib/main.dart` renders state and invokes the engine. `lib/l10n/*.arb` supply gen_l10n translations. This is a small vertical prototype, not the final data-driven architecture. Before expanding, make state immutable or transactionally copyable, separate content definitions from the engine, and add versioned serialization and deterministic RNG.

`lib/engine/save_codec.dart` serializes version 1 state and validates incoming data. `lib/storage/save_repository.dart` maintains three slots and a previous valid backup. The web adapter uses localStorage; the iOS adapter uses a MethodChannel backed by UserDefaults. UI serializes writes by disabling further actions during save. Failed writes leave in-memory state and expose retry. Slot 1 opens at launch. Android and desktop persistence are not implemented.

`assets/data/routes.json` and `RouteCatalog` provide validated fictional route data. Save version 2 includes route ID; version 1 defaults to Italy. Fee and wait affect the engine; remaining metrics are currently informational.

Character presets in `assets/data/characters.json` drive starting finances and monthly net. Save v3 adds character identity and finances with v1/v2 migration. A completed application can start a new journey without resetting the state.
