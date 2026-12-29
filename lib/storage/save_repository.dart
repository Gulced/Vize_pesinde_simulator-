import '../engine/game.dart';
import '../engine/save_codec.dart';
import 'key_value_store.dart';

class SaveLoad {
  const SaveLoad(this.state, {this.recovered = false});
  final GameState? state;
  final bool recovered;
}

/// Each slot retains the last valid previous snapshot as a recovery copy.
class SaveRepository {
  SaveRepository(this.store);
  final KeyValueStore store;
  String _key(int slot) {
    if (slot < 1 || slot > 3) throw RangeError.range(slot, 1, 3);
    return 'visa_quest.slot.$slot';
  }

  Future<SaveLoad> load(int slot) async {
    final key = _key(slot);
    final primary = await store.read(key);
    final backup = await store.read('$key.backup');
    if (primary == null && backup == null) return const SaveLoad(null);
    if (primary != null) {
      try {
        return SaveLoad(SaveCodec.decode(primary));
      } on FormatException {
        /* Try backup. */
      }
    }
    if (backup != null) {
      try {
        return SaveLoad(SaveCodec.decode(backup), recovered: true);
      } on FormatException {
        /* Both invalid. */
      }
    }
    throw const FormatException('No valid save or backup');
  }

  Future<void> save(int slot, GameState state) async {
    final key = _key(slot);
    final next = SaveCodec.encode(state);
    final old = await store.read(key);
    if (old != null) {
      try {
        SaveCodec.decode(old);
        await store.write('$key.backup', old);
      } on FormatException {
        /* Preserve any existing good backup. */
      }
    }
    await store.write(key, next);
  }
}
