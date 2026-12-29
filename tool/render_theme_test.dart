// Writes the background music to a file, for listening to it:
// `OUT=/some/theme.wav flutter test tool/render_theme_test.dart`.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:visa_quest/audio/music.dart';

void main() {
  test('write the theme', () {
    final out = Platform.environment['OUT'];
    if (out != null) File(out).writeAsBytesSync(buildThemeWav());
  });
}
