import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/routes.dart';
import 'package:visa_quest/engine/save_codec.dart';

import 'support.dart';

void main() {
  final source = File('assets/data/routes.json').readAsStringSync();
  final catalog = RouteCatalog.fromJson(source);
  test('seven valid distinct bilingual fictional routes', () {
    expect(catalog.routes.length, 7);
    expect(catalog.find('uk').cityEn, 'London');
    expect(catalog.find('usa').cityEn, 'New York');
    expect(catalog.routes.every((r) => r.metrics.length == 10), isTrue);
    expect(() => catalog.find('unknown'), throwsFormatException);
    expect(() => RouteCatalog.fromJson('[]'), throwsFormatException);
  });
  test('route changes appointment cost and wait, survives serialization', () {
    final route = catalog.find('japan');
    final state = GameState()..routeId = route.id;
    final game = GameEngine(state, route);
    expect(game.decide(ActionId.earlyAppointment, 'book'), isTrue);
    expect(state.balance, 1470);
    expect(state.appointmentDay, 22);
    final loaded = SaveCodec.decode(SaveCodec.encode(state));
    expect(loaded.routeId, 'japan');
    expect(catalog.find(loaded.routeId).waitDays, 21);
  });
  test(
    'career continues after an application with resources and history intact',
    () {
      final game = GameEngine(GameState(), catalog.find('italy'));
      expect(game.beginJourney(catalog.find('japan')), isFalse);
      expect(game.decide(ActionId.earlyAppointment, 'first'), isTrue);
      for (var i = 0; i < 14; i++) {
        game.advance();
      }
      expect(attend(game), 'rejected');
      final balance = game.state.balance;
      expect(game.beginJourney(catalog.find('japan')), isTrue);
      expect(game.state.balance, balance);
      expect(game.state.routeId, 'japan');
      expect(game.state.appointmentDay, isNull);
      expect(game.state.applied, isFalse);
      expect(game.state.history.any((e) => e.key == 'rejected'), isTrue);
      expect(game.state.history.last.key, 'journey:japan:italy');
      expect(game.decide(ActionId.earlyAppointment, 'second'), isTrue);
      expect(game.state.appointmentDay, game.state.day + game.waitDays);
      final restored = SaveCodec.decode(SaveCodec.encode(game.state));
      expect(restored.routeId, 'japan');
      expect(restored.history.any((e) => e.key == 'rejected'), isTrue);
    },
  );
  test('version 1 save migrates to Italy', () {
    final data =
        jsonDecode(SaveCodec.encode(GameState())) as Map<String, dynamic>;
    data['version'] = 1;
    data['documents'] = 0;
    data.remove('routeId');
    expect(SaveCodec.decode(jsonEncode(data)).routeId, 'italy');
  });
}
