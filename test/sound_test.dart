import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/audio/sound.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/events.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/storage/key_value_store.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

class _Recorder implements SoundPlayer {
  final cues = <Cue>[];
  @override
  void play(Cue cue) => cues.add(cue);
}

void main() {
  testWidgets('actions make a sound until it is switched off', (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final store = MemoryStore();
    final sound = _Recorder();
    Widget app() => VisaQuest(
      store: store,
      sound: sound,
      catalog: RouteCatalog.fromJson(_read('routes')),
      characters: CharacterCatalog.fromJson(_read('characters')),
      events: EventCatalog.empty,
    );
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    Future<void> prepare() async {
      await tester.scrollUntilVisible(
        find.text('Belgeleri hazırla'),
        120,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Belgeleri hazırla'));
      await tester.pumpAndSettle();
    }

    await prepare();
    expect(sound.cues, [Cue.tap]);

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
    await tester.tap(find.text('Ses efektleri'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    // A fresh start reads the stored choice.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app());
    await tester.pumpAndSettle();
    sound.cues.clear();
    await tester.tap(find.text('+1 gün'));
    await tester.pumpAndSettle();
    await prepare();
    expect(sound.cues, isEmpty);
  });
}
