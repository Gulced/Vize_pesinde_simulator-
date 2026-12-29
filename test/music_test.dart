import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/audio/music.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/main.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

class FakeMusic implements MusicPlayer {
  final calls = <String>[];
  @override
  void start() => calls.add('start');
  @override
  void stop() => calls.add('stop');
}

void main() {
  test('the theme is a well formed, seamless, unclipped wav', () {
    final wav = buildThemeWav();
    final data = ByteData.sublistView(wav);
    expect(String.fromCharCodes(wav.sublist(0, 4)), 'RIFF');
    expect(String.fromCharCodes(wav.sublist(8, 12)), 'WAVE');
    expect(data.getUint32(40, Endian.little), wav.length - 44);
    final samples = [
      for (var i = 44; i < wav.length; i += 2) data.getInt16(i, Endian.little),
    ];
    final seconds = samples.length / themeRate;
    expect(seconds, inInclusiveRange(15, 40));
    final peak = samples.map((s) => s.abs()).reduce((a, b) => a > b ? a : b);
    expect(peak, inInclusiveRange(8000, 30000));
    // The loop joins without a click.
    expect((samples.first - samples.last).abs(), lessThan(600));
    expect(buildThemeWav(), wav);
  });

  testWidgets('music plays until switched off, and stays off', (tester) async {
    final store = playedStore();
    var music = FakeMusic();
    Widget app() => VisaQuest(
      key: UniqueKey(),
      store: store,
      music: music,
      catalog: RouteCatalog.fromJson(_read('routes')),
      characters: CharacterCatalog.fromJson(_read('characters')),
    );
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(music.calls, ['start']);

    await tester.tap(find.text('Karakter'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Ayarlar, yardım ve gizlilik'),
      120,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ayarlar, yardım ve gizlilik'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Müzik'));
    await tester.pumpAndSettle();
    expect(music.calls.last, 'stop');

    music = FakeMusic();
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    expect(music.calls, isNot(contains('start')));
  });

  testWidgets('the game opens on the fiction notice until it is accepted', (
    tester,
  ) async {
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore(),
        music: FakeMusic(),
        intro: true,
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
      ),
    );
    await tester.pump();
    expect(find.textContaining('tamamen kurgu'), findsOneWidget);
    // It does not slip away unread.
    await tester.pump(const Duration(seconds: 30));
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('intro')), findsOneWidget);
    await tester.ensureVisible(find.text('Anladım, başla'));
    await tester.tap(find.text('Anladım, başla'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('intro')), findsNothing);
  });
}
