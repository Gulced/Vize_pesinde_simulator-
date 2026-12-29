import 'dart:io';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/ui/doodle_icon.dart';
import 'package:visa_quest/ui/game/hud.dart';
import 'package:visa_quest/ui/game/stage.dart';
import 'package:visa_quest/ui/game/stamp.dart';
import 'package:visa_quest/ui/game/world_map.dart';

Widget _host(Widget child, {bool still = true}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Scaffold(body: Center(child: child)),
  ),
);

const _look = {'skin': 2, 'hair': 1, 'hairColor': 1};

void main() {
  test('every route has its own place on the map', () {
    final ids = [
      for (final r in jsonDecode(
        File('assets/data/routes.json').readAsStringSync(),
      ))
        r['id'] as String,
    ];
    expect(WorldMap.pins.keys.toSet(), ids.toSet());
    // Far enough apart on a phone-sized map to tell and tap.
    for (final a in ids) {
      for (final b in ids.where((b) => b != a)) {
        final d = WorldMap.pins[a]! - WorldMap.pins[b]!;
        expect(
          Offset(d.dx * 280, d.dy * 157).distance,
          greaterThan(30),
          reason: '$a-$b',
        );
      }
    }
  });

  for (final width in [288.0, 900.0]) {
    testWidgets('the stage draws every state at width $width', (tester) async {
      for (final busy in [false, true]) {
        await tester.pumpWidget(
          _host(
            SizedBox(
              width: width,
              child: GameStage(
                look: _look,
                citySeed: 3,
                evening: busy,
                papers: busy ? 8 : 0,
                passport: busy,
                appointmentIn: busy ? 4 : null,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  }

  testWidgets('the stage moves only when motion is welcome', (tester) async {
    const stage = SizedBox(
      width: 320,
      child: GameStage(look: _look, citySeed: 1),
    );
    await tester.pumpWidget(_host(stage, still: false));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpWidget(_host(stage));
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('a changed stat floats its difference for a moment', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures();
    Widget chip(int value) => _host(
      StatChip(label: 'Bütçe', value: value, icon: Doodle.coin),
      still: false,
    );
    await tester.pumpWidget(chip(100));
    expect(find.text('+40'), findsNothing);
    await tester.pumpWidget(chip(140));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('+40'), findsOneWidget);
    expect(find.text('140'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('+40'), findsNothing);
  });

  testWidgets('a map pin picks its route', (tester) async {
    String? picked;
    await tester.pumpWidget(
      _host(
        SizedBox(
          width: 320,
          child: WorldMap(
            routes: const ['italy', 'japan', 'canada'],
            visited: const {'italy'},
            label: (id) => 'pin $id',
            onPick: (id) => picked = id,
          ),
        ),
      ),
    );
    await tester.tap(find.bySemanticsLabel('pin japan'));
    expect(picked, 'japan');
  });

  testWidgets('every result gets its stamp', (tester) async {
    for (final (result, word) in [
      ('approved', 'ONAY'),
      ('moreDocuments', 'EKSİK'),
      ('rejected', 'RET'),
    ]) {
      await tester.pumpWidget(
        _host(ResultStamp(result, word: word, key: ValueKey(result))),
      );
      await tester.pumpAndSettle();
      expect(find.text(word), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
