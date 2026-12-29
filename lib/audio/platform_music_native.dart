import 'package:flutter/services.dart';

import 'music.dart';

MusicPlayer createMusic() => NativeMusic();

class NativeMusic implements MusicPlayer {
  static const channel = MethodChannel('visa_quest/music');
  static final _theme = buildThemeWav();
  bool _playing = false;

  @override
  void start() {
    if (_playing) return;
    _playing = true;
    // Silence is fine; a failure must never disturb play.
    channel.invokeMethod<void>('play', _theme).catchError((Object _) {
      _playing = false;
    });
  }

  @override
  void stop() {
    _playing = false;
    channel.invokeMethod<void>('stop').catchError((Object _) {});
  }
}
