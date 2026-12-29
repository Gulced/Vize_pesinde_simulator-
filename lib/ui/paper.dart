import 'dart:math';

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'event_card.dart';
import 'theme.dart';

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

/// A page's name over a short accent rule.
class PageBanner extends StatelessWidget {
  const PageBanner({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) =>
      // A short screen keeps its room for the page itself.
      MediaQuery.sizeOf(context).height < 650
      ? const SizedBox()
      : Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: displayFont,
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  color: ink,
                ),
              ),
              const SizedBox(height: 6),
              Container(width: 32, height: 2, color: accent),
            ],
          ),
        );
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
        canvas.drawPath(snow, Paint()..color = chalk);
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
        canvas.drawCircle(Offset(cx + 9, h * .36), 9, Paint()..color = chalk);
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
