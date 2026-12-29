import 'dart:math';
import 'dart:typed_data';

import 'platform_music_native.dart'
    if (dart.library.js_interop) 'platform_music_web.dart'
    as platform;

/// The background loop. Starting twice is harmless.
abstract interface class MusicPlayer {
  void start();
  void stop();
}

MusicPlayer createPlatformMusic() => platform.createMusic();

const themeRate = 22050;
const _beat = 0.625; // 96 beats a minute.

/// Am, F, C, G, twice: one bar each. Notes are semitones from A4.
const _chords = [
  [-12, -9, -5],
  [-16, -12, -9],
  [-9, -5, -2],
  [-14, -10, -7],
];

/// An original waiting-room tune, one entry per half beat; null is a rest.
const _melody = <int?>[
  0, null, 3, null, 7, 5, 3, null, //
  5, null, 3, null, 0, null, -4, null,
  3, null, 7, null, 10, 7, 3, null,
  2, null, -2, null, 2, 5, 2, null,
  12, null, 10, 7, null, 3, 7, null,
  8, null, 5, null, 3, 5, 0, null,
  7, 10, 7, null, 3, null, -2, null,
  2, null, 5, 2, -2, null, null, null,
];

/// The whole loop as a mono 16-bit WAV, made from sines, so the game ships no
/// recording.
Uint8List buildThemeWav() {
  final length = (_melody.length / 2 * _beat * themeRate).round();
  final mix = Float64List(length);

  // A plucked note; its tail wraps round so that the loop has no seam.
  void note(
    int semitone,
    double atBeat,
    double seconds,
    double volume, {
    double overtone = 0,
  }) {
    final hertz = 440 * pow(2, semitone / 12);
    final from = (atBeat * _beat * themeRate).round();
    final count = (seconds * themeRate).round();
    for (var i = 0; i < count; i++) {
      final t = i / themeRate;
      final attack = min(1.0, t / .012);
      final decay = exp(-3.2 * t / seconds) * (1 - i / count);
      final wave = sin(2 * pi * hertz * t) + overtone * sin(4 * pi * hertz * t);
      mix[(from + i) % length] += wave * attack * decay * volume;
    }
  }

  for (var bar = 0; bar < 8; bar++) {
    final chord = _chords[bar % 4];
    final start = bar * 4.0;
    note(chord[0] - 12, start, _beat * 2, .30);
    note(chord[2] - 12, start + 2, _beat * 2, .22);
    // Soft chords on the off beats.
    for (final off in [1.0, 3.0]) {
      for (final tone in chord) {
        note(tone, start + off, _beat * .8, .07);
      }
    }
  }
  for (final (i, semitone) in _melody.indexed) {
    if (semitone != null) {
      note(semitone, i / 2, _beat * 1.4, .24, overtone: .18);
    }
  }

  // Fade the very edges to the same value so the join is silent.
  const edge = 64;
  for (var i = 0; i < edge; i++) {
    mix[i] *= i / edge;
    mix[length - 1 - i] *= i / edge;
  }

  final peak = mix.fold(0.0, (m, v) => max(m, v.abs()));
  final wav = ByteData(44 + length * 2);
  void text(int at, String value) {
    for (var i = 0; i < value.length; i++) {
      wav.setUint8(at + i, value.codeUnitAt(i));
    }
  }

  text(0, 'RIFF');
  wav.setUint32(4, 36 + length * 2, Endian.little);
  text(8, 'WAVEfmt ');
  wav
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little)
    ..setUint16(22, 1, Endian.little)
    ..setUint32(24, themeRate, Endian.little)
    ..setUint32(28, themeRate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little);
  text(36, 'data');
  wav.setUint32(40, length * 2, Endian.little);
  for (var i = 0; i < length; i++) {
    wav.setInt16(44 + i * 2, (mix[i] / peak * 22000).round(), Endian.little);
  }
  return wav.buffer.asUint8List();
}
