import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/engine/game.dart';
import 'package:visa_quest/engine/save_codec.dart';

void main() {
  test('round trip preserves scheduled consequence and duplicate IDs', () {
    final original = GameEngine();
    original.decide(ActionId.earlyAppointment, 'leave');
    for (var i = 0; i < 3; i++) {
      original.advance();
    }
    final loaded = GameEngine(
      SaveCodec.decode(SaveCodec.encode(original.state)),
    );
    expect(loaded.decide(ActionId.rest, 'leave'), isFalse);
    for (var i = 0; i < 4; i++) {
      loaded.advance();
    }
    expect(loaded.state.relationship, 64);
    expect(loaded.state.history.last.amount, 1);
    expect(loaded.state.appointmentDay, 15);
  });
  test('rejects corrupt and unsupported saves', () {
    expect(() => SaveCodec.decode('{'), throwsFormatException);
    expect(() => SaveCodec.decode('{"version":8}'), throwsFormatException);
    expect(
      () => SaveCodec.decode('{"version":1,"day":0}'),
      throwsFormatException,
    );
  });
}
