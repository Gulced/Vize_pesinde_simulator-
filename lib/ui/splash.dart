import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'passport_scene.dart';
import 'theme.dart';

/// The opening scene: the name, a passport that opens and gets stamped while a
/// plane circles it, and the fiction notice, which stays until accepted.
class Splash extends StatefulWidget {
  const Splash({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late final controller = AnimationController(
    vsync: this,
    // The passport opens in the first three seconds; the plane flies on
    // for a while and then rests, so nothing animates forever.
    duration: const Duration(seconds: 14),
  );
  bool started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (started) return;
    started = true;
    MediaQuery.disableAnimationsOf(context)
        ? controller.value = 1
        : controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    // Both languages: the switch is not reachable yet. The player's own first.
    final languages = l.localeName == 'en' ? ['en', 'tr'] : ['tr', 'en'];
    // Dart upper-cases i to I; Turkish wants İ.
    final title =
        (l.localeName == 'tr' ? l.title.replaceAll('i', 'İ') : l.title)
            .toUpperCase()
            .split(' ');
    // Lettering grows with a tablet's width.
    final scale = (MediaQuery.sizeOf(context).shortestSide / 390).clamp(
      1.0,
      1.8,
    );
    return Material(
      color: paper,
      child: Stack(
        children: [
          const Positioned.fill(
            child: ExcludeSemantics(child: CustomPaint(painter: SkyPainter())),
          ),
          Positioned.fill(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, box) => SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: box.maxHeight),
                    // No IntrinsicHeight: it measures the narrow notice at
                    // the full width and comes up short on a wide screen.
                    child: FadeTransition(
                      opacity: CurvedAnimation(
                        parent: controller,
                        curve: const Interval(0, .08),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 36, 24, 18),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Semantics(
                                  label: l.title,
                                  header: true,
                                  child: ExcludeSemantics(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Column(
                                        children: [
                                          for (final (i, word) in title.indexed)
                                            Text(
                                              word,
                                              style: TextStyle(
                                                fontFamily: displayFont,
                                                fontWeight: FontWeight.w800,
                                                fontSize:
                                                    (i < 2 ? 62 : 34) * scale,
                                                // Clear of the cedilla above it.
                                                height: i < 2 ? .98 : 1.6,
                                                letterSpacing: i < 2 ? 4 : 9,
                                                color: i == 0 ? ink : accent,
                                                shadows: const [
                                                  Shadow(
                                                    color: Color(0x2217656b),
                                                    blurRadius: 18,
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  l.splashTagline,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: ink,
                                    fontSize: 15 * scale,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                            ExcludeSemantics(
                              child: SizedBox(
                                key: const Key('passport-scene'),
                                width: double.infinity,
                                height: (box.maxHeight * .4).clamp(170, 560),
                                child: CustomPaint(
                                  painter: PassportPainter(
                                    controller,
                                    cover: l.splashPassport,
                                    stamp: l.splashStamp,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 420,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton(
                                        style: FilledButton.styleFrom(
                                          backgroundColor: accent,
                                          foregroundColor: Colors.white,
                                          minimumSize: const Size(48, 54),
                                        ),
                                        onPressed: widget.onDone,
                                        child: Text(l.fictionAccept),
                                      ),
                                    ),
                                    for (final language in languages)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 10),
                                        child: Text(
                                          lookupAppLocalizations(
                                            Locale(language),
                                          ).fictionNotice,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: language == languages.first
                                                ? ink
                                                : muted,
                                            fontSize:
                                                language == languages.first
                                                ? 12.5
                                                : 10.5,
                                            height: 1.35,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
