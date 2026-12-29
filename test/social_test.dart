import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/news.dart';
import 'package:visa_quest/engine/people.dart';
import 'package:visa_quest/engine/save_codec.dart';

void main() {
  test('the first two weeks are quiet and the feed is deterministic', () {
    final g = GameEngine(GameState()..seed = 77);
    expect(g.news, NewsItem.quiet);
    g.state.day = 40;
    expect(
      g.news,
      GameEngine(
        GameState()
          ..seed = 77
          ..day = 40,
      ).news,
    );
    expect(g.newsFeed.first.$1, 29);
    expect(g.newsFeed.last.$1, 1);
  });

  test('every headline appears and its effect reaches the prices', () {
    final seen = <NewsItem>{};
    for (var seed = 1; seed <= 200; seed++) {
      final g = GameEngine(
        GameState()
          ..seed = seed * 7919
          ..day = 20,
      );
      final item = g.news;
      seen.add(item);
      expect(g.waitDays, g.route.waitDays + item.waitDelta);
      expect(g.fee, g.route.fee * item.feePercent ~/ 100);
      expect(g.overtimePay, g.rules.overtimePay * item.payPercent ~/ 100);
    }
    expect(seen, NewsItem.values.toSet());
  });

  test('a talk applies the reply, is remembered and then has to wait', () {
    final g = GameEngine();
    final line = g.lineFor(Person.friend);
    expect(g.canTalk(Person.friend), isTrue);
    final before = g.state.friend;
    final reply = line.replies.first;
    expect(g.talk(Person.friend, reply.id), isTrue);
    expect(g.state.friend, before + reply.effects['friend']!);
    expect(g.state.history.last.key, 'talk:friend:${line.id}:${reply.id}');
    expect(g.canTalk(Person.friend), isFalse);
    expect(g.canTalk(Person.family), isTrue);
    g.state.day += talkCooldown;
    expect(g.canTalk(Person.friend), isTrue);
    expect(SaveCodec.decode(SaveCodec.encode(g.state)).history.length, 1);
  });

  test('people react to what happened to you', () {
    final g = GameEngine();
    expect(g.lineFor(Person.family).id, 'hello');
    g.state.history.add(const HistoryEntry(1, 'rejected', 30));
    expect(g.lineFor(Person.family).id, 'refused');
    g.state.history.add(const HistoryEntry(1, 'trip:italy', 0));
    expect(g.lineFor(Person.family).id, 'back');
    g.state.stress = 80;
    expect(g.lineFor(Person.friend).id, 'worried');
  });

  test('no talking while the clock is held', () {
    final g = GameEngine(GameState()..appointmentDay = 1)..startInterview();
    expect(g.canTalk(Person.friend), isFalse);
  });

  test('every line has a reply that costs no money', () {
    for (final person in Person.values) {
      for (final line in person.lines) {
        expect(
          line.replies.any((r) => (r.effects['balance'] ?? 0) >= 0),
          isTrue,
        );
      }
    }
  });
}
