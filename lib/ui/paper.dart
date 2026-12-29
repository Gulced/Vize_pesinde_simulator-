import 'dart:math';
import 'dart:ui' show PointMode;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'event_card.dart';
import 'theme.dart';

/// Faint fibres over the whole screen, so flat fills read as paper.
class PaperGrain extends StatelessWidget {
  const PaperGrain({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      child,
      const Positioned.fill(
        child: IgnorePointer(
          child: ExcludeSemantics(
            child: RepaintBoundary(child: CustomPaint(painter: _Grain())),
          ),
        ),
      ),
    ],
  );
}

class _Grain extends CustomPainter {
  const _Grain();

  @override
  void paint(Canvas canvas, Size size) {
    final random = Random(7);
    for (final color in const [Color(0x14402a10), Color(0x22ffffff)]) {
      canvas.drawPoints(
        PointMode.points,
        [
          for (var i = 0; i < 5000; i++)
            Offset(
              random.nextDouble() * size.width,
              random.nextDouble() * size.height,
            ),
        ],
        Paint()
          ..color = color
          ..strokeWidth = 1.2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _Grain oldDelegate) => false;
}

/// An office rubber stamp, slightly askew. It repeats what the text beside it
/// already says, so screen readers skip it.
class InkStamp extends StatelessWidget {
  const InkStamp(this.text, {super.key, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Transform.rotate(
      angle: -.09,
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          border: Border.all(color: color.withValues(alpha: .85), width: 2),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: color.withValues(alpha: .6)),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: typeFont,
              fontWeight: FontWeight.w700,
              fontSize: 12,
              letterSpacing: 1.2,
              color: color,
            ),
          ),
        ),
      ),
    ),
  );
}

enum BannerArt { folder, calendar, passport, people }

/// The cover of a page: its name over a still life of the things on it.
class PageBanner extends StatelessWidget {
  const PageBanner({
    super.key,
    required this.title,
    required this.art,
    required this.color,
  });
  final String title;
  final BannerArt art;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      // A short screen keeps its room for the page itself.
      MediaQuery.sizeOf(context).height < 650
      ? const SizedBox()
      : Container(
          constraints: const BoxConstraints(minHeight: 108),
          margin: const EdgeInsets.only(bottom: 14),
          clipBehavior: Clip.antiAlias,
          decoration: card(color, radius: 16, by: 4),
          child: Stack(
            children: [
              Positioned(
                right: 6,
                top: 0,
                bottom: 0,
                width: 130,
                child: ExcludeSemantics(
                  child: CustomPaint(painter: _ArtPainter(art)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 140, 18),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: displayFont,
                    fontWeight: FontWeight.w700,
                    fontSize: 26,
                    height: 1.15,
                    color: panel,
                    shadows: [Shadow(color: Color(0x80000000), blurRadius: 4)],
                  ),
                ),
              ),
            ],
          ),
        );
}

/// Draws a sheet, card or cover with its shadow.
void _object(
  Canvas canvas,
  Rect rect,
  Color color, {
  double radius = 4,
  double turn = 0,
}) {
  canvas
    ..save()
    ..translate(rect.center.dx, rect.center.dy)
    ..rotate(turn);
  final shape = RRect.fromRectAndRadius(
    Rect.fromCenter(
      center: Offset.zero,
      width: rect.width,
      height: rect.height,
    ),
    Radius.circular(radius),
  );
  canvas
    ..drawRRect(
      shape.shift(const Offset(2, 4)),
      Paint()
        ..color = const Color(0x55000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    )
    ..drawRRect(
      shape,
      Paint()..shader = sheen(color).createShader(shape.outerRect),
    )
    ..restore();
}

class _ArtPainter extends CustomPainter {
  _ArtPainter(this.art);
  final BannerArt art;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    canvas.translate(0, (h - 100) / 2);
    final line = Paint()
      ..color = const Color(0x66382a18)
      ..strokeWidth = 2;
    void lines(double x, double y, double w, int count) {
      for (var i = 0; i < count; i++) {
        canvas.drawLine(
          Offset(x, y + i * 7),
          Offset(x + (i == count - 1 ? w * .6 : w), y + i * 7),
          line,
        );
      }
    }

    switch (art) {
      case BannerArt.folder:
        _object(
          canvas,
          const Rect.fromLTWH(24, 16, 82, 74),
          manila,
          turn: -.08,
        );
        _object(canvas, const Rect.fromLTWH(38, 12, 60, 72), panel, turn: .06);
        lines(48, 30, 40, 5);
        _object(
          canvas,
          const Rect.fromLTWH(20, 48, 90, 46),
          manila,
          turn: -.03,
        );
        canvas.drawCircle(
          const Offset(88, 72),
          11,
          Paint()
            ..color = bad
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
      case BannerArt.calendar:
        _object(canvas, const Rect.fromLTWH(26, 16, 84, 74), panel, turn: .05);
        _object(canvas, const Rect.fromLTWH(26, 16, 84, 18), bad, turn: .05);
        for (var row = 0; row < 3; row++) {
          for (var col = 0; col < 5; col++) {
            _object(
              canvas,
              Rect.fromLTWH(34 + col * 14, 42 + row * 14 + col * .7, 10, 10),
              row == 1 && col == 2 ? coral : panelDark,
              radius: 2,
            );
          }
        }
        for (var x = 42.0; x < 105; x += 18) {
          _object(canvas, Rect.fromLTWH(x, 8, 5, 16), ink, radius: 3);
        }
      case BannerArt.passport:
        _object(
          canvas,
          const Rect.fromLTWH(36, 12, 62, 80),
          burgundy,
          turn: .1,
        );
        final gilt = Paint()
          ..color = butter
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6;
        const globe = Offset(67, 50);
        canvas
          ..drawCircle(globe, 15, gilt)
          ..drawOval(
            Rect.fromCenter(center: globe, width: 14, height: 30),
            gilt,
          )
          ..drawLine(const Offset(52, 50), const Offset(82, 50), gilt)
          ..drawLine(const Offset(52, 76), const Offset(80, 79), gilt);
      case BannerArt.people:
        for (final (at, color) in const [
          (Offset(48, 46), sky),
          (Offset(92, 40), butter),
          (Offset(72, 66), mint),
        ]) {
          _object(
            canvas,
            Rect.fromCircle(center: at, radius: 19),
            color,
            radius: 19,
          );
          final face = Paint()..color = const Color(0x99382a18);
          canvas
            ..drawCircle(at + const Offset(0, -4), 6, face)
            ..drawArc(
              Rect.fromCenter(
                center: at + const Offset(0, 13),
                width: 22,
                height: 18,
              ),
              pi,
              pi,
              true,
              face,
            );
        }
    }
  }

  @override
  bool shouldRepaint(covariant _ArtPainter old) => old.art != art;
}

/// An invented skyline for one destination, under an evening-to-day sky.
class CityView extends StatelessWidget {
  const CityView(this.routeId, {super.key});
  final String routeId;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      height: 170,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: lift(4),
      ),
      child: CustomPaint(size: Size.infinite, painter: _CityPainter(routeId)),
    ),
  );
}

class _CityPainter extends CustomPainter {
  _CityPainter(this.id);
  final String id;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final bounds = Offset.zero & size;
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xff6f8fb0), Color(0xffd9c3a5), Color(0xfff0c48a)],
        ).createShader(bounds),
    );
    canvas.drawCircle(
      Offset(w * .8, h * .42),
      22,
      Paint()
        ..color = const Color(0xfffdeac2)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    // Two rows of roofs give depth.
    final random = Random(id.codeUnits.fold<int>(0, (a, b) => a + b));
    for (final (base, color, tall) in const [
      (.82, Color(0xff8b8593), .3),
      (.94, Color(0xff55505c), .2),
    ]) {
      for (var x = 0.0; x < w; x += 26) {
        final height = h * (.1 + random.nextDouble() * tall);
        canvas.drawRect(
          Rect.fromLTWH(x, h * base - height, 24, height + h),
          Paint()..color = color,
        );
        for (var i = 0; i < 3; i++) {
          if (random.nextBool()) {
            canvas.drawRect(
              Rect.fromLTWH(x + 4 + i * 6, h * base - height + 7, 3, 5),
              Paint()..color = const Color(0xaaf6d58e),
            );
          }
        }
      }
    }

    final dark = Paint()..color = const Color(0xff2f2a36);
    final edge = Paint()
      ..color = dark.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    final cx = w * .38, ground = h * .92;
    void box(double x, double y, double bw, double bh) =>
        canvas.drawRect(Rect.fromLTWH(x, y, bw, bh), dark);
    switch (id) {
      case 'france': // A lattice tower.
        final tower = Path()
          ..moveTo(cx - 34, ground)
          ..quadraticBezierTo(cx - 8, ground - 60, cx - 2, h * .1)
          ..lineTo(cx + 2, h * .1)
          ..quadraticBezierTo(cx + 8, ground - 60, cx + 34, ground)
          ..lineTo(cx + 20, ground)
          ..quadraticBezierTo(cx, ground - 38, cx - 20, ground)
          ..close();
        canvas.drawPath(tower, dark);
        box(cx - 20, ground - 46, 40, 5);
        box(cx - 11, ground - 80, 22, 4);
      case 'italy': // Tiers of arches.
        for (var tier = 0; tier < 3; tier++) {
          final top = ground - (tier + 1) * 25;
          final half = 62 - tier * 5;
          box(cx - half, top, half * 2, 26);
          for (var x = cx - half + 6; x < cx + half - 10; x += 17) {
            canvas.drawRRect(
              RRect.fromRectAndCorners(
                Rect.fromLTWH(x, top + 6, 11, 19),
                topLeft: const Radius.circular(6),
                topRight: const Radius.circular(6),
              ),
              Paint()..color = const Color(0xffd9a96f),
            );
          }
        }
      case 'germany': // A broadcasting tower and a gate.
        box(cx + 46, h * .2, 5, ground - h * .2);
        canvas.drawCircle(Offset(cx + 48.5, h * .32), 13, dark);
        box(cx + 47.5, h * .06, 2, h * .16);
        box(cx - 50, ground - 54, 76, 12);
        for (var x = cx - 48; x < cx + 26; x += 17) {
          box(x, ground - 44, 7, 44);
        }
      case 'japan': // A mountain and a gate.
        final mountain = Path()
          ..moveTo(w * .42, ground)
          ..lineTo(w * .68, h * .3)
          ..lineTo(w * .94, ground)
          ..close();
        canvas.drawPath(mountain, Paint()..color = const Color(0xff5d6788));
        final snow = Path()
          ..moveTo(w * .626, h * .42)
          ..lineTo(w * .68, h * .3)
          ..lineTo(w * .734, h * .42)
          ..lineTo(w * .70, h * .40)
          ..lineTo(w * .68, h * .45)
          ..lineTo(w * .655, h * .40)
          ..close();
        canvas.drawPath(snow, Paint()..color = panel);
        final red = Paint()..color = const Color(0xffb0392e);
        for (final rect in [
          Rect.fromLTWH(cx - 52, ground - 74, 104, 9),
          Rect.fromLTWH(cx - 42, ground - 56, 84, 7),
          Rect.fromLTWH(cx - 34, ground - 68, 9, 68),
          Rect.fromLTWH(cx + 25, ground - 68, 9, 68),
        ]) {
          canvas.drawRect(rect, red);
        }
      case 'uk': // A clock tower beside a long hall.
        box(cx - 66, ground - 34, 62, 34);
        for (var x = cx - 64; x < cx - 8; x += 12) {
          box(x, ground - 46, 4, 12);
        }
        box(cx - 4, h * .26, 26, ground - h * .26);
        final roof = Path()
          ..moveTo(cx - 6, h * .26)
          ..lineTo(cx + 9, h * .04)
          ..lineTo(cx + 24, h * .26)
          ..close();
        canvas.drawPath(roof, dark);
        canvas.drawCircle(Offset(cx + 9, h * .36), 9, Paint()..color = panel);
        canvas.drawLine(Offset(cx + 9, h * .36), Offset(cx + 9, h * .31), edge);
      case 'usa': // Stepped towers and a lady with a torch.
        for (final (dx, top) in const [
          (-70.0, .42),
          (-42.0, .24),
          (-12.0, .5),
        ]) {
          box(cx + dx, h * top, 24, ground - h * top);
          box(cx + dx + 6, h * top - 10, 12, 10);
        }
        canvas.drawLine(
          Offset(cx - 30, h * .02),
          Offset(cx - 30, h * .2),
          edge,
        );
        final robe = Path()
          ..moveTo(cx + 40, ground)
          ..lineTo(cx + 52, h * .42)
          ..lineTo(cx + 62, h * .42)
          ..lineTo(cx + 74, ground)
          ..close();
        canvas.drawPath(robe, dark);
        canvas.drawCircle(Offset(cx + 57, h * .36), 7, dark);
        canvas.drawLine(
          Offset(cx + 61, h * .45),
          Offset(cx + 74, h * .2),
          edge,
        );
        canvas.drawCircle(
          Offset(cx + 75, h * .16),
          5,
          Paint()..color = const Color(0xfff6d58e),
        );
      default: // A tall needle with a round deck, among pines.
        box(cx - 3, h * .14, 6, ground - h * .14);
        canvas.drawOval(
          Rect.fromCenter(center: Offset(cx, h * .34), width: 34, height: 15),
          dark,
        );
        canvas.drawLine(Offset(cx, h * .02), Offset(cx, h * .16), edge);
        for (final x in [cx - 70, cx - 48, cx + 42, cx + 66]) {
          final pine = Path()
            ..moveTo(x - 13, ground)
            ..lineTo(x, ground - 48)
            ..lineTo(x + 13, ground)
            ..close();
          canvas.drawPath(pine, Paint()..color = const Color(0xff24443a));
        }
    }
    box(0, ground, w, h - ground);
  }

  @override
  bool shouldRepaint(covariant _CityPainter old) => old.id != id;
}

/// What a choice costs or gives, one tag each, green or red by which way it
/// helps.
class EffectTags extends StatelessWidget {
  const EffectTags(this.effects, {super.key});
  final Map<String, int> effects;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    if (effects.isEmpty) return Text(l.noImmediateEffect);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          for (final entry in effects.entries)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                // A later appointment is neither a gain nor a loss.
                color:
                    (entry.key == 'appointment'
                            ? butter
                            : (entry.key == 'stress') == (entry.value < 0)
                            ? mint
                            : coral)
                        .withValues(alpha: .4),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                EventCard.describe(l, {entry.key: entry.value}),
                style: const TextStyle(fontSize: 12.5, color: ink),
              ),
            ),
        ],
      ),
    );
  }
}

/// A sheet pinned to the board: a red drawing pin over its top edge.
class Pinned extends StatelessWidget {
  const Pinned({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.topCenter,
    children: [
      child,
      const Positioned(top: -9, child: ExcludeSemantics(child: _Pin())),
    ],
  );
}

class _Pin extends StatelessWidget {
  const _Pin();

  @override
  Widget build(BuildContext context) => Container(
    width: 20,
    height: 20,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      gradient: const RadialGradient(
        center: Alignment(-.4, -.4),
        colors: [Color(0xffee8b7c), bad],
      ),
      boxShadow: lift(3),
    ),
  );
}
