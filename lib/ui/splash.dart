import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'theme.dart';

/// The opening scene: a traveller watching a plane leave at dusk, the name,
/// and the fiction notice, which stays until the player accepts it.
class Splash extends StatefulWidget {
  const Splash({super.key, required this.onDone});
  final VoidCallback onDone;

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late final controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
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
          Positioned.fill(
            child: ExcludeSemantics(
              child: CustomPaint(
                painter: _DuskPainter(
                  CurvedAnimation(
                    parent: controller,
                    curve: Curves.easeOutCubic,
                  ),
                ),
              ),
            ),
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
                        curve: const Interval(0, .5),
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
                                                fontSize: 62 * scale,
                                                height: .98,
                                                letterSpacing: 4,
                                                color: i == 0 ? chalk : gold,
                                                shadows: const [
                                                  Shadow(
                                                    color: Color(0x99000000),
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
                                    color: chalk,
                                    fontSize: 15 * scale,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 24),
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
                                          backgroundColor: gold,
                                          foregroundColor: paper,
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
                                                ? const Color(0xffd5dbea)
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

/// Dusk over an invented city, a departing plane and someone with a suitcase.
class _DuskPainter extends CustomPainter {
  _DuskPainter(this.progress) : super(repaint: progress);
  final Animation<double> progress;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height, t = progress.value;
    final horizon = h * .66;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xff060a18),
            Color(0xff18224a),
            Color(0xff6b3f63),
            Color(0xffe0875a),
            Color(0xff0d121c),
          ],
          stops: [0, .3, .5, .66, .78],
        ).createShader(Offset.zero & size),
    );
    final random = Random(7);
    for (var i = 0; i < 70; i++) {
      canvas.drawCircle(
        Offset(random.nextDouble() * w, random.nextDouble() * h * .36),
        random.nextDouble() * 1.1 + .2,
        Paint()..color = const Color(0x88ffffff),
      );
    }
    // The last of the sun.
    final sun = Offset(w * .68, horizon - h * .035);
    canvas.drawCircle(
      sun,
      h * .2,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xccffd08a), Color(0x00ff9a5a)],
        ).createShader(Rect.fromCircle(center: sun, radius: h * .2)),
    );
    canvas.drawCircle(sun, h * .032, Paint()..color = const Color(0xffffe2ae));
    // Two rows of towers, the nearer one darker, with lit windows.
    for (final (tall, color, seed, lit) in const [
      (.16, Color(0xff2b2548), 3, 0x55ffd08a),
      (.11, Color(0xff141526), 11, 0x99ffd08a),
    ]) {
      final r = Random(seed);
      var x = -8.0;
      while (x < w) {
        final width = 22 + r.nextDouble() * 34;
        final height = h * tall * (.35 + r.nextDouble() * .65);
        final base = horizon + h * .03;
        canvas.drawRect(
          Rect.fromLTRB(x, base - height, x + width, h),
          Paint()..color = color,
        );
        for (var wy = base - height + 8; wy < base - 6; wy += 11) {
          for (var wx = x + 5; wx < x + width - 6; wx += 9) {
            if (r.nextDouble() < .16) {
              canvas.drawRect(
                Rect.fromLTWH(wx, wy, 3, 4),
                Paint()..color = Color(lit),
              );
            }
          }
        }
        x += width + 3;
      }
    }
    // The ground falls into the page colour.
    canvas.drawRect(
      Rect.fromLTRB(0, horizon + h * .03, w, h),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff141526), Color(0xff0d121c)],
        ).createShader(Rect.fromLTRB(0, horizon, w, h)),
    );
    // The flight path and the plane climbing along it.
    final path = Path()
      ..moveTo(w * .06, horizon - h * .03)
      ..quadraticBezierTo(w * .34, h * .34, w * .9, h * .29);
    final metric = path.computeMetrics().first;
    final end = metric.length * t;
    for (var d = 0.0; d < end - 18; d += 12) {
      canvas.drawPath(
        metric.extractPath(d, d + 6),
        Paint()
          ..color = gold.withValues(alpha: .25 + .6 * d / metric.length)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      );
    }
    final at = metric.getTangentForOffset(end)!;
    canvas
      ..save()
      ..translate(at.position.dx, at.position.dy)
      ..rotate(-at.angle)
      ..drawPath(
        Path()
          ..moveTo(18, 0)
          ..lineTo(3, -3)
          ..lineTo(-4, -17)
          ..lineTo(-9, -17)
          ..lineTo(-5, -3)
          ..lineTo(-13, -2)
          ..lineTo(-17, -8)
          ..lineTo(-20, -8)
          ..lineTo(-18, 0)
          ..lineTo(-20, 8)
          ..lineTo(-17, 8)
          ..lineTo(-13, 2)
          ..lineTo(-5, 3)
          ..lineTo(-9, 17)
          ..lineTo(-4, 17)
          ..lineTo(3, 3)
          ..close(),
        Paint()..color = chalk,
      )
      ..restore();
    _traveller(canvas, Offset(w * .3, horizon + h * .045), h * .17);
  }

  /// A back view in silhouette, rim-lit by the sunset on the right.
  void _traveller(Canvas canvas, Offset feet, double tall) {
    final u = tall / 100;
    canvas
      ..save()
      ..translate(feet.dx, feet.dy)
      ..scale(u);
    final head = Path()
      ..addOval(Rect.fromCircle(center: const Offset(0, -90), radius: 9));
    final coat = Path()
      ..moveTo(-8, -80)
      ..cubicTo(-18, -78, -19, -68, -18, -52)
      ..lineTo(-17, -34)
      ..lineTo(-12, -34)
      ..lineTo(-11, 0)
      ..lineTo(-3, 0)
      ..lineTo(0, -30)
      ..lineTo(3, 0)
      ..lineTo(11, 0)
      ..lineTo(12, -34)
      ..lineTo(21, -42)
      ..lineTo(18, -52)
      ..cubicTo(19, -68, 18, -78, 8, -80)
      ..close();
    final suitcase = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(22, -32, 40, -4),
          const Radius.circular(3),
        ),
      );
    final dark = Paint()..color = const Color(0xff07080f);
    final rim = Paint()
      ..color = const Color(0xffffb877)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    for (final shape in [head, coat, suitcase]) {
      // The rim shows only where the shifted light peeks out on the right.
      canvas
        ..drawPath(shape.shift(const Offset(1.3, -.4)), rim)
        ..drawPath(shape, dark);
    }
    final handle = Paint()
      ..color = const Color(0xff07080f)
      ..strokeWidth = 2.4;
    canvas
      ..drawLine(const Offset(27, -32), const Offset(19, -46), handle)
      ..drawCircle(const Offset(25, -2), 2.6, dark)
      ..drawCircle(const Offset(37, -2), 2.6, dark)
      ..restore();
  }

  @override
  bool shouldRepaint(_DuskPainter old) => old.progress != progress;
}
