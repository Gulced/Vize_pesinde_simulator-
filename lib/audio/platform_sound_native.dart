import 'package:flutter/services.dart';

import 'sound.dart';

SoundPlayer createSound() => NativeSound();

class NativeSound implements SoundPlayer {
  static const channel = MethodChannel('visa_quest/sound');
  @override
  void play(Cue cue) {
    // A missing or failing sound must never disturb play.
    channel.invokeMethod<void>('play', cue.name).catchError((Object _) {});
  }
}
