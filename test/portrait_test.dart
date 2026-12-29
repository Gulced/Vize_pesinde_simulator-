import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/storage/key_value_store.dart';
import 'package:visa_quest/ui/portrait.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

/// The pixels of one portrait, as a comparable string.
Future<String> _pixels(
  WidgetTester tester,
  Map<String, int> look, [
  Mood mood = Mood.calm,
]) async {
  final key = GlobalKey();
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: RepaintBoundary(
          key: key,
          child: Portrait(look, mood: mood, size: 100, bare: true),
        ),
      ),
    ),
  );
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return (await tester.runAsync(() async {
    final ui.Image image = await boundary.toImage();
    final data = await image.toByteData();
    return String.fromCharCodes(data!.buffer.asUint8List());
  }))!;
}

void main() {
  const base = {'skin': 2, 'hair': 1, 'hairColor': 1};

  testWidgets('every mood looks different', (tester) async {
    final seen = {
      for (final mood in Mood.values) await _pixels(tester, base, mood),
    };
    expect(Mood.values, containsAll([Mood.surprised, Mood.thinking]));
    expect(seen, hasLength(Mood.values.length));
  });

  testWidgets('every outfit and build looks different', (tester) async {
    expect(lookOptions['outfit'], 9);
    expect(lookOptions['build'], 3);
    for (final part in ['outfit', 'build']) {
      final seen = {
        for (var i = 0; i < lookOptions[part]!; i++)
          await _pixels(tester, {...base, part: i}),
      };
      expect(seen, hasLength(lookOptions[part]), reason: part);
    }
  });

  test('build is saved, and older saves get the middle one', () {
    final state = GameState()..look['build'] = 2;
    expect(SaveCodec.decode(SaveCodec.encode(state)).look['build'], 2);
    final old = SaveCodec.encode(GameState())
        .replaceFirst(RegExp(r'"build":\d,?'), '')
        .replaceFirst(',}', '}');
    expect(SaveCodec.decode(old).look['build'], 1);
  });

  testWidgets('a pending event shows on the face', (tester) async {
    final events = EventCatalog.fromJson(_read('events'));
    final store = MemoryStore();
    store.values['visa_quest.slot.1'] = SaveCodec.encode(
      GameState()..activeEvent = events.events.first.id,
    );
    await tester.pumpWidget(
      VisaQuest(
        store: store,
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
        events: events,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Karakter'));
    await tester.pumpAndSettle();
    expect(
      tester.widgetList<Portrait>(find.byType(Portrait)).first.mood,
      Mood.surprised,
    );
  });
}
