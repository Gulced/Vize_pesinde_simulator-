import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/ui/history_timeline.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  testWidgets('recent events show eight at first and the rest on request', (
    tester,
  ) async {
    final state = GameState()
      ..day = 40
      ..history.addAll([
        for (var day = 1; day <= 12; day++) HistoryEntry(day, 'rejected', 0),
      ]);
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore()
          ..values['visa_quest.slot.1'] = SaveCodec.encode(state),
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Karakter').last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Tümünü göster (12)'), 300);
    expect(find.byType(TimelineRow, skipOffstage: false), findsNWidgets(8));
    // Built just off the screen is not yet tappable.
    await tester.ensureVisible(find.text('Tümünü göster (12)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tümünü göster (12)'));
    await tester.pumpAndSettle();
    expect(find.byType(TimelineRow, skipOffstage: false), findsNWidgets(12));
    expect(tester.takeException(), isNull);
  });
}
