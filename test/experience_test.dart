import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/ui/logo.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();
final _routes = RouteCatalog.fromJson(_read('routes'));

VisaQuest _app(dynamic store) => VisaQuest(
  store: store,
  catalog: _routes,
  characters: CharacterCatalog.fromJson(_read('characters')),
);

void main() {
  test('the game calls itself fiction, never made up', () {
    final turkish = File('lib/l10n/app_tr.arb').readAsStringSync();
    expect(turkish.toLowerCase(), isNot(contains('uydur')));
    expect(jsonDecode(turkish)['fictionNotice'], contains('kurgu'));
  });

  testWidgets('the header carries the logo and careers go by name', (
    tester,
  ) async {
    final store = playedStore()
      ..values['visa_quest.slot.2'] = SaveCodec.encode(
        GameState()
          ..characterName = 'Ece'
          ..routeId = 'japan'
          ..day = 42,
      );
    await tester.pumpWidget(_app(store));
    await tester.pumpAndSettle();
    expect(find.byType(BrandLogo), findsOneWidget);
    await tester.tap(find.byTooltip('Kariyer kayıtları'));
    await tester.pumpAndSettle();
    expect(find.text('Ece'), findsOneWidget);
    expect(find.text('Japonya · Tokyo · 42. gün'), findsOneWidget);
    // Slot 1 is the running career, slot 3 has nothing.
    expect(find.text('Boş kayıt'), findsOneWidget);
  });

  test('a weak application knows what to fix', () {
    final g = GameEngine(
      GameState()
        ..balance = 300
        ..performance = 20,
      _routes.find('italy'),
    );
    final found = g.weaknesses(penalty: 20);
    expect(found, contains(Weakness.papers));
    expect(found, contains(Weakness.contradiction));
    expect(found, contains(Weakness.savings));
    expect(found, contains(Weakness.condition));
    expect(found, contains(Weakness.work));

    final strong = GameEngine(GameState()..balance = 6000);
    for (final id in strong.route.papers) {
      strong.state.papers[id] = 1;
    }
    expect(strong.weaknesses(penalty: 0), isEmpty);
  });

  test('the store package declares what Apple asks for', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    expect(plist, contains('ITSAppUsesNonExemptEncryption'));
    expect(plist, contains('CFBundleLocalizations'));
    final privacy = File('ios/Runner/PrivacyInfo.xcprivacy').readAsStringSync();
    expect(privacy, contains('CA92.1'));
    expect(
      File('ios/Runner.xcodeproj/project.pbxproj').readAsStringSync(),
      contains('PrivacyInfo.xcprivacy in Resources'),
    );
  });
}
