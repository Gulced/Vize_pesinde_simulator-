import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/save_codec.dart';

void main() {
  final people = CharacterCatalog.fromJson(
    File('assets/data/characters.json').readAsStringSync(),
  );
  test('five valid presets with different economic conditions', () {
    expect(people.characters.length, 5);
    expect(people.find('priya').income, 950);
    expect(() => people.find('missing'), throwsFormatException);
  });
  test('monthly net income reflects character and persists', () {
    final c = people.find('priya');
    final s = GameState()
      ..characterId = c.id
      ..characterName = c.name
      ..balance = c.balance
      ..monthlyIncome = c.income
      ..monthlyExpenses = c.expenses;
    final game = GameEngine(s);
    for (var i = 0; i < 29; i++) {
      game.advance();
    }
    expect(s.balance, c.balance + c.income - game.expenses);
    final restored = SaveCodec.decode(SaveCodec.encode(s));
    expect(restored.characterName, 'Priya');
    expect(restored.monthlyIncome, 950);
    expect(restored.monthlyExpenses, 610);
  });
  test('version 2 records migrate with default character economics', () {
    final d = jsonDecode(SaveCodec.encode(GameState())) as Map<String, dynamic>;
    d['version'] = 2;
    d['documents'] = 0;
    for (final k in [
      'characterId',
      'characterName',
      'monthlyIncome',
      'monthlyExpenses',
    ]) {
      d.remove(k);
    }
    final restored = SaveCodec.decode(jsonEncode(d));
    expect(restored.characterId, 'deniz');
    expect(restored.monthlyIncome - restored.monthlyExpenses, 350);
  });
}
