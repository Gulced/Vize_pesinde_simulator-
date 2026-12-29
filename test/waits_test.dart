import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/ads.dart';
import 'package:visa_quest/engine/characters.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';
import 'package:visa_quest/main.dart';
import 'package:visa_quest/network.dart';
import 'package:visa_quest/purchases.dart';

import 'support.dart';

String _read(String name) => File('assets/data/$name.json').readAsStringSync();
final _routes = RouteCatalog.fromJson(_read('routes'));
final _start = DateTime(2030, 1, 1, 12);
const _ten = Duration(minutes: 10);

GameEngine _atCounter() {
  final g = GameEngine(
    GameState()
      ..day = 20
      ..appointmentDay = 20,
    _routes.find('italy'),
  );
  g.startInterview();
  return g;
}

GameEngine _underReview() {
  final g = _atCounter();
  while (g.state.interview != null) {
    g.answer(g.question!.answers.first.id, wait: _ten, now: _start);
  }
  return g;
}

class _Network implements Network {
  bool up = true;
  @override
  Future<bool> online() async => up;
}

class _Purchases implements Purchases {
  _Purchases({this.owned = false});
  bool owned;
  @override
  Future<PremiumOffer> offer() async =>
      PremiumOffer(owned: owned, price: '49,99 TL');
  @override
  Future<bool> buy() async => owned = true;
  @override
  Future<bool> restore() async => owned;
}

class _Ads implements Ads {
  int shown = 0;
  @override
  bool get available => true;
  @override
  Widget? banner() => const Text('BANNER');
  @override
  Future<bool> hasPrivacyChoices() async => false;
  @override
  Future<void> showPrivacyChoices() async {}
  @override
  Future<bool> show() async {
    shown++;
    return true;
  }
}

void main() {
  group('a decision takes real time', () {
    test('it stays sealed until the clock runs out', () {
      final g = _underReview();
      final review = g.state.review!;
      expect(g.state.applied, isFalse);
      expect(g.refused, isFalse);
      expect(g.canDo(ActionId.earlyAppointment), isFalse);
      expect(g.state.history.any((e) => e.key == review.result), isFalse);
      expect(g.collect(_start.add(const Duration(minutes: 9))), isNull);
      expect(g.collect(_start.add(_ten))!.result, review.result);
      expect(g.state.review, isNull);
      expect(g.state.history.last.key, review.result);
    });

    test('advice is to wait, not to book again', () {
      expect(_underReview().advice, Advice.review);
    });

    test('the game calendar runs on by itself meanwhile', () {
      final g = _underReview();
      final left = g.state.review!.remaining(_start);
      expect(g.advance(), isTrue);
      expect(g.state.review!.remaining(_start), left);
    });

    test('a boost halves what is left, twice, and never the result', () {
      final g = _underReview();
      final result = g.state.review!.result;
      expect(g.boost(_start), isTrue);
      expect(g.state.review!.remaining(_start), const Duration(minutes: 5));
      expect(g.boost(_start), isTrue);
      expect(g.boost(_start), isFalse);
      expect(g.state.review!.result, result);
    });

    test('turning the clock back adds no waiting', () {
      final g = _underReview();
      final early = _start.subtract(const Duration(days: 3));
      expect(g.state.review!.remaining(early), _ten);
    });

    test('it survives a save', () {
      final g = _underReview()..boost(_start);
      final copy = SaveCodec.decode(SaveCodec.encode(g.state)).review!;
      expect(copy.result, g.state.review!.result);
      expect(copy.boosts, 1);
      expect(copy.remaining(_start), const Duration(minutes: 5));
    });
  });

  testWidgets('the waiting screen counts down and ads are optional', (
    tester,
  ) async {
    var now = _start;
    final ads = _Ads();
    final store = playedStore()
      ..values['visa_quest.slot.1'] = SaveCodec.encode(_underReview().state);
    Widget app(Ads provider) => VisaQuest(
      store: store,
      catalog: _routes,
      characters: CharacterCatalog.fromJson(_read('characters')),
      clock: () => now,
      ads: provider,
    );
    await tester.pumpWidget(app(const NoAds()));
    await tester.pumpAndSettle();
    expect(find.text('10:00'), findsOneWidget);
    // With no ad service there is no button that pretends to be one.
    expect(find.textContaining('Video izle'), findsNothing);

    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(app(ads));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Video izle'));
    await tester.tap(find.textContaining('Video izle'));
    await tester.pumpAndSettle();
    expect(ads.shown, 1);
    expect(find.text('05:00'), findsOneWidget);

    now = _start.add(_ten);
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();
    // The card may have scrolled just above the screen.
    await tester.ensureVisible(find.text('Zarfı aç', skipOffstage: false));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Zarfı aç'));
    await tester.pumpAndSettle();
    // No advert stands between the player and the answer.
    expect(ads.shown, 1);
    expect(find.text('BANNER'), findsNothing);
    expect(find.textContaining('reklam gösterilir'), findsNothing);
  });

  testWidgets('a small banner sits only on the browsing tabs', (tester) async {
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore(),
        catalog: _routes,
        characters: CharacterCatalog.fromJson(_read('characters')),
        ads: _Ads(),
      ),
    );
    await tester.pumpAndSettle();
    for (final (tab, banners) in [
      ('Genel', 0),
      ('Belgeler', 0),
      ('Takvim', 1),
      ('Karakter', 1),
      ('Çevre', 1),
    ]) {
      await tester.tap(find.text(tab).last);
      await tester.pumpAndSettle();
      expect(find.text('BANNER'), findsNWidgets(banners), reason: tab);
    }
  });

  testWidgets('a premium player sees no advert and still gets the boost', (
    tester,
  ) async {
    final ads = _Ads();
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore()
          ..values['visa_quest.slot.1'] = SaveCodec.encode(
            _underReview().state,
          ),
        catalog: _routes,
        characters: CharacterCatalog.fromJson(_read('characters')),
        clock: () => _start,
        ads: ads,
        purchases: _Purchases(owned: true),
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.textContaining('Hızlandır'));
    await tester.tap(find.textContaining('Hızlandır'));
    await tester.pumpAndSettle();
    expect(find.text('05:00'), findsOneWidget);
    expect(ads.shown, 0);
    await tester.tap(find.text('Takvim'));
    await tester.pumpAndSettle();
    expect(find.text('BANNER'), findsNothing);
  });

  testWidgets('premium is bought from the help screen', (tester) async {
    final purchases = _Purchases();
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore()
          ..values['visa_quest.slot.1'] = SaveCodec.encode(
            _underReview().state,
          ),
        catalog: _routes,
        characters: CharacterCatalog.fromJson(_read('characters')),
        clock: () => _start,
        ads: _Ads(),
        purchases: purchases,
      ),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Reklamsız oyna'));
    await tester.tap(find.text('Reklamsız oyna'));
    await tester.pumpAndSettle();
    expect(find.text('Satın alımı geri yükle'), findsOneWidget);
    await tester.tap(find.text('Premium al · 49,99 TL'));
    await tester.pumpAndSettle();
    expect(find.text('Premium açık. Reklam yok.'), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Takvim'));
    await tester.pumpAndSettle();
    expect(find.text('BANNER'), findsNothing);
  });

  testWidgets('without a connection the game stops until it returns', (
    tester,
  ) async {
    final network = _Network()..up = false;
    await tester.pumpWidget(
      VisaQuest(
        store: playedStore(),
        catalog: _routes,
        characters: CharacterCatalog.fromJson(_read('characters')),
        network: network,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('İnternet bağlantısı gerekli'), findsOneWidget);
    // Nothing underneath can be pressed.
    expect(find.text('Belgeler').hitTestable(), findsNothing);

    network.up = true;
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('İnternet bağlantısı gerekli'), findsNothing);
    expect(find.text('Belgeler').hitTestable(), findsOneWidget);
  });
}
