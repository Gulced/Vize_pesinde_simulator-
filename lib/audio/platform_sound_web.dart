import 'package:web/web.dart' as web;

import 'sound.dart';

SoundPlayer createSound() => BrowserSound();

/// Tones are synthesised, so the game ships no audio files.
class BrowserSound implements SoundPlayer {
  web.AudioContext? _context;

  @override
  void play(Cue cue) {
    try {
      final context = _context ??= web.AudioContext();
      final notes = switch (cue) {
        Cue.tap => const [520],
        Cue.good => const [523, 659, 784],
        Cue.bad => const [300, 220],
      };
      for (final (i, hertz) in notes.indexed) {
        final start = context.currentTime + i * 0.09;
        final tone = context.createOscillator()..type = 'sine';
        tone.frequency.value = hertz;
        final volume = context.createGain();
        volume.gain.setValueAtTime(0.08, start);
        volume.gain.exponentialRampToValueAtTime(0.001, start + 0.12);
        tone.connect(volume);
        volume.connect(context.destination);
        tone.start(start);
        tone.stop(start + 0.13);
      }
    } catch (_) {
      // Browsers may refuse audio; play goes on silently.
    }
  }
}
