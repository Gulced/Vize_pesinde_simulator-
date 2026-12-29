import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'music.dart';

MusicPlayer createMusic() => BrowserMusic();

class BrowserMusic implements MusicPlayer {
  web.HTMLAudioElement? _audio;

  @override
  void start() {
    try {
      final audio = _audio ??= web.HTMLAudioElement()
        ..src = web.URL.createObjectURL(
          web.Blob(
            [buildThemeWav().toJS].toJS,
            web.BlobPropertyBag(type: 'audio/wav'),
          ),
        )
        ..loop = true
        ..volume = .35;
      // Browsers refuse until the page has been touched; a later call works.
      if (audio.paused) audio.play().toDart.catchError((Object _) => null);
    } catch (_) {
      // No audio, no harm.
    }
  }

  @override
  void stop() => _audio?.pause();
}
