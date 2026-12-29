import 'platform_sound_native.dart'
    if (dart.library.js_interop) 'platform_sound_web.dart'
    as platform;

/// Short feedback sounds; nothing in the game depends on hearing them.
enum Cue { tap, good, bad }

abstract interface class SoundPlayer {
  void play(Cue cue);
}

SoundPlayer createPlatformSound() => platform.createSound();
