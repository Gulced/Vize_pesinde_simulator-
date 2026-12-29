import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/storage/key_value_store.dart';
import 'package:visa_quest/storage/save_repository.dart';

void main() {
  test(
    'slots are independent and state survives repository reconstruction',
    () async {
      final storage = MemoryStore();
      final repo = SaveRepository(storage);
      final first = GameEngine()..decide(ActionId.prepare, 'one');
      final second = GameEngine()..decide(ActionId.overtime, 'two');
      await repo.save(1, first.state);
      await repo.save(2, second.state);
      final restarted = SaveRepository(storage);
      expect((await restarted.load(1)).state!.papers.keys, ['passport']);
      expect((await restarted.load(2)).state!.balance, 1950);
      expect((await restarted.load(3)).state, isNull);
    },
  );
  test(
    'corrupt primary recovers previous version; backup survives rewrite',
    () async {
      final storage = MemoryStore();
      final repo = SaveRepository(storage);
      final game = GameEngine()..decide(ActionId.prepare, 'one');
      await repo.save(1, game.state);
      game.advance();
      await repo.save(1, game.state);
      storage.values['visa_quest.slot.1'] = 'broken';
      final loaded = await repo.load(1);
      expect(loaded.recovered, isTrue);
      expect(loaded.state!.day, 1);
      await repo.save(1, loaded.state!);
      storage.values['visa_quest.slot.1'] = 'broken again';
      expect((await repo.load(1)).state!.papers.keys, ['passport']);
    },
  );
  test('both corrupt snapshots fail without overwrite', () async {
    final store = MemoryStore();
    store.values['visa_quest.slot.1'] = 'broken';
    store.values['visa_quest.slot.1.backup'] = 'also broken';
    await expectLater(SaveRepository(store).load(1), throwsFormatException);
    expect(store.values['visa_quest.slot.1'], 'broken');
  });
}
