import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/documents.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/save_codec.dart';

import 'support.dart';

GameEngine _rich() => GameEngine(GameState()..balance = 5000);

void _days(GameEngine g, int count) {
  for (var i = 0; i < count; i++) {
    g.advance();
  }
}

void _prepareAll(GameEngine g) {
  for (final paper in g.requiredPapers) {
    expect(g.prepare(paper.id, 'p${g.state.day}'), isTrue, reason: paper.id);
    g.advance();
  }
}

void main() {
  test('readiness counts only valid required documents', () {
    final g = _rich();
    expect(g.readiness, 0);
    expect(g.prepare('bank', 'a'), isTrue);
    expect(g.readiness, 17);
    expect(g.expiresOn('bank'), 31);
    _days(g, 30);
    expect(g.isValid('bank'), isFalse);
    expect(g.readiness, 0);
    expect(g.prepare('bank', 'b'), isTrue);
  });

  test('a full file is approved; a partial one gets a second chance', () {
    final full = _rich();
    _prepareAll(full);
    expect(full.readiness, 100);
    full.decide(ActionId.earlyAppointment, 'x');
    _days(full, 14);
    expect(attend(full), 'approved');
    expect(full.approvals, 1);

    final partial = _rich();
    for (final id in ['passport', 'photo', 'form', 'bank']) {
      partial.prepare(id, id);
      partial.advance();
    }
    partial.decide(ActionId.earlyAppointment, 'x');
    _days(partial, 14);
    expect(attend(partial), 'moreDocuments');
    expect(partial.state.applied, isFalse);
    expect(partial.state.appointmentDay, partial.state.day + 7);
  });

  test('a new journey keeps personal papers and drops trip papers', () {
    final g = _rich();
    _prepareAll(g);
    g.decide(ActionId.earlyAppointment, 'x');
    _days(g, 14);
    attend(g);
    expect(g.beginJourney(g.route), isTrue);
    expect(g.isValid('passport'), isTrue);
    expect(g.state.papers.containsKey('insurance'), isFalse);
  });

  test('sustained good work earns a raise; neglected ties fade', () {
    final g = _rich()..state.performance = 90;
    _days(g, 59);
    expect(g.state.monthlyIncome, 1080);
    expect(g.state.family, lessThan(60));
    expect(g.state.leave, 8);
  });

  test('time with people raises the tie and uses the day', () {
    final g = _rich();
    expect(g.decide(ActionId.family, 'f'), isTrue);
    expect(g.state.family, 70);
    expect(g.decide(ActionId.friends, 'g'), isFalse);
  });

  test('traits change what actions cost and give', () {
    final organised = _rich()
      ..state.traits['organisation'] = 4
      ..state.traits['stamina'] = 4;
    organised.prepare('itinerary', 'a');
    expect(organised.state.energy, 72);
    organised.advance();
    organised.state.energy = 10;
    organised.decide(ActionId.rest, 'r');
    expect(organised.state.energy, 42);
  });

  test('appearance never changes the simulation', () {
    final a = _rich();
    final b = _rich()..state.look['skin'] = 5;
    for (final g in [a, b]) {
      _prepareAll(g);
    }
    expect(a.readiness, b.readiness);
    expect(a.state.balance, b.state.balance);
  });

  test('new state survives a save; v4 readiness migrates to papers', () {
    final g = _rich()
      ..state.look['hair'] = 3
      ..state.family = 33;
    g.prepare('bank', 'a');
    final loaded = SaveCodec.decode(SaveCodec.encode(g.state));
    expect(loaded.papers, {'bank': 1});
    expect(loaded.look['hair'], 3);
    expect(loaded.family, 33);

    final old = SaveCodec.encode(GameState())
        .replaceFirst('"version":10', '"version":4,"documents":50')
        .replaceFirst(RegExp(r'"papers":\{\},'), '');
    final migrated = GameEngine(SaveCodec.decode(old));
    expect(migrated.readiness, 50);
    expect(DocumentDefinition.all.length, 9);
  });

  test('skip ahead stops at the next thing that matters', () {
    final g = _rich();
    expect(g.advanceToNext(), isTrue);
    expect(g.state.day, 30);
    g.prepare('bank', 'a');
    g.state.appointmentDay = 45;
    g.advanceToNext();
    expect(g.state.day, 45);
    expect(g.advanceToNext(), isFalse);
  });

  test('advice follows what the player should do next', () {
    final g = _rich();
    expect(g.advice, Advice.prepare);
    _prepareAll(g);
    expect(g.advice, Advice.book);
    g.decide(ActionId.earlyAppointment, 'x');
    expect(g.advice, Advice.wait);
    g.state.papers.remove('bank');
    expect(g.advice, Advice.prepare);
    g.state.papers['bank'] = g.state.day;
    _days(g, 14);
    expect(g.advice, Advice.attend);
    attend(g);
    g.state.energy = 5;
    expect(g.advice, Advice.plan);
  });
}
