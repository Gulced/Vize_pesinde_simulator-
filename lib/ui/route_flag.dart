import 'package:flutter/material.dart';

/// Small vector flags so browsers without emoji fonts still render destinations.
class RouteFlag extends StatelessWidget {
  const RouteFlag(this.id, {super.key});
  final String id;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(2),
    child: CustomPaint(size: const Size(30, 20), painter: _FlagPainter(id)),
  );
}

class _FlagPainter extends CustomPainter {
  _FlagPainter(this.id);
  final String id;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    void rect(Color c, double x, double y, double w, double h) {
      canvas.drawRect(
        Rect.fromLTWH(
          x * size.width,
          y * size.height,
          w * size.width,
          h * size.height,
        ),
        paint..color = c,
      );
    }

    if (id == 'germany') {
      rect(const Color(0xff111111), 0, 0, 1, 1 / 3);
      rect(const Color(0xffd12c32), 0, 1 / 3, 1, 1 / 3);
      rect(const Color(0xffffce42), 0, 2 / 3, 1, 1 / 3);
    } else if (id == 'uk') {
      rect(const Color(0xff21356e), 0, 0, 1, 1);
      final line = Paint()..style = PaintingStyle.stroke;
      final corners = [
        (Offset.zero, Offset(size.width, size.height)),
        (Offset(size.width, 0), Offset(0, size.height)),
      ];
      for (final (color, width) in [
        (Colors.white, .24),
        (const Color(0xffc8202f), .1),
      ]) {
        for (final (a, b) in corners) {
          canvas.drawLine(
            a,
            b,
            line
              ..color = color
              ..strokeWidth = size.height * width,
          );
        }
      }
      rect(Colors.white, .39, 0, .22, 1);
      rect(Colors.white, 0, .33, 1, .34);
      rect(const Color(0xffc8202f), .44, 0, .12, 1);
      rect(const Color(0xffc8202f), 0, .4, 1, .2);
    } else if (id == 'usa') {
      rect(Colors.white, 0, 0, 1, 1);
      for (var i = 0; i < 7; i += 2) {
        rect(const Color(0xffbf2b3a), 0, i / 7, 1, 1 / 7);
      }
      rect(const Color(0xff24386f), 0, 0, .46, 4 / 7);
      for (var row = 0; row < 3; row++) {
        for (var col = 0; col < 4; col++) {
          canvas.drawCircle(
            Offset(
              (.06 + col * .11) * size.width,
              (.09 + row * .19) * size.height,
            ),
            size.height * .035,
            paint..color = Colors.white,
          );
        }
      }
    } else if (id == 'japan') {
      rect(Colors.white, 0, 0, 1, 1);
      canvas.drawCircle(
        Offset(size.width / 2, size.height / 2),
        size.height * .3,
        paint..color = const Color(0xffbc2341),
      );
    } else if (id == 'canada') {
      rect(Colors.white, 0, 0, 1, 1);
      rect(const Color(0xffd42c34), 0, 0, .25, 1);
      rect(const Color(0xffd42c34), .75, 0, .25, 1);
      final path = Path()
        ..moveTo(.5 * size.width, .15 * size.height)
        ..lineTo(.56 * size.width, .38 * size.height)
        ..lineTo(.67 * size.width, .31 * size.height)
        ..lineTo(.62 * size.width, .52 * size.height)
        ..lineTo(.68 * size.width, .57 * size.height)
        ..lineTo(.53 * size.width, .72 * size.height)
        ..lineTo(.53 * size.width, .86 * size.height)
        ..lineTo(.47 * size.width, .86 * size.height)
        ..lineTo(.47 * size.width, .72 * size.height)
        ..lineTo(.32 * size.width, .57 * size.height)
        ..lineTo(.38 * size.width, .52 * size.height)
        ..lineTo(.33 * size.width, .31 * size.height)
        ..lineTo(.44 * size.width, .38 * size.height)
        ..close();
      canvas.drawPath(path, paint..color = const Color(0xffd42c34));
    } else {
      final left = id == 'france'
          ? const Color(0xff244a9a)
          : const Color(0xff159259);
      rect(left, 0, 0, 1 / 3, 1);
      rect(Colors.white, 1 / 3, 0, 1 / 3, 1);
      rect(const Color(0xffe63a49), 2 / 3, 0, 1 / 3, 1);
    }
  }

  @override
  bool shouldRepaint(covariant _FlagPainter oldDelegate) =>
      oldDelegate.id != id;
}
