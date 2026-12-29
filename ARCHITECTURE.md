# Architecture
`lib/engine/game.dart` is a UI-independent, in-memory simulation. `GameEngine` validates actions, applies effects, advances days and resolves the appointment; `GameState` owns mutable state, history and scheduled effects. `lib/main.dart` renders state and invokes the engine. `lib/l10n/*.arb` supply gen_l10n translations. This is a small vertical prototype, not the final data-driven architecture. Before expanding, make state immutable or transactionally copyable, separate content definitions from the engine, and add versioned serialization and deterministic RNG.

`lib/engine/save_codec.dart` serializes version 1 state and validates incoming data, but is not wired to durable storage.
