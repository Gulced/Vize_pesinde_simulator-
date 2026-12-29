import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/ui/mascot.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();

void main() {
  testWidgets('counters explain themselves and the suitcase gives the hint', (
    tester,
  ) async {
    final state = GameState()
      ..energy = 10
      ..stress = 90
      ..balance = 100
      ..leave = 0;
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore()
          ..values['visa_quest.slot.1'] = SaveCodec.encode(state),
        catalog: RouteCatalog.fromJson(_read('routes')),
        characters: CharacterCatalog.fromJson(_read('characters')),
      ),
    );
    await tester.pumpAndSettle();
    for (final note in [
      'Cüzdan diyette.',
      'Pil bitmek üzere.',
      'Rüyanda evrak görüyorsun.',
      'Patron kapıda bekliyor.',
    ]) {
      expect(find.text(note), findsOneWidget);
    }
    await tester.scrollUntilVisible(find.byType(SuitcaseSays), 300);
    expect(find.byType(SuitcaseSays), findsOneWidget);
  });
}
